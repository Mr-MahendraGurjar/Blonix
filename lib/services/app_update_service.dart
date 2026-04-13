import 'dart:io';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:upgrader/upgrader.dart';

/// Manages app update & maintenance state using Firebase Remote Config.
///
/// Remote Config keys used:
///   force_update_version_ios      (String)  e.g. "1.0.4"
///   force_update_version_android  (String)  e.g. "1.0.4"
///   maintenance_mode              (bool)    kill-switch
///   maintenance_message           (String)  optional custom message
///   force_update_message          (String)  optional custom message
///   store_url_ios                 (String)  optional – falls back to package name
///   store_url_android             (String)  optional – falls back to package name
class AppUpdateService {
  AppUpdateService._();
  static final AppUpdateService _instance = AppUpdateService._();
  factory AppUpdateService() => _instance;

  FirebaseRemoteConfig? _remoteConfig;
  bool _initialized = false;

  bool get isInitialized => _initialized;

  // ---------------------------------------------------------------------------
  // Remote Config accessors (fail-safe defaults when not initialized)
  // ---------------------------------------------------------------------------

  String get forceUpdateVersion {
    if (!_initialized || _remoteConfig == null) return '0.0.0';
    final key = Platform.isIOS
        ? 'force_update_version_ios'
        : 'force_update_version_android';
    final v = _remoteConfig!.getString(key);
    return v.isEmpty ? '0.0.0' : v;
  }

  bool get isMaintenanceMode {
    if (!_initialized || _remoteConfig == null) return false;
    return _remoteConfig!.getBool('maintenance_mode');
  }

  String get maintenanceMessage {
    if (!_initialized || _remoteConfig == null) return '';
    return _remoteConfig!.getString('maintenance_message');
  }

  String get forceUpdateMessage {
    if (!_initialized || _remoteConfig == null) return '';
    return _remoteConfig!.getString('force_update_message');
  }

  bool get showReleaseNotes {
    if (!_initialized || _remoteConfig == null) return false;
    return _remoteConfig!.getBool('show_release_notes');
  }

  // ---------------------------------------------------------------------------
  // Initialization
  // ---------------------------------------------------------------------------

  Future<void> initialize() async {
    if (_initialized) return;
    try {
      _remoteConfig = FirebaseRemoteConfig.instance;

      await _remoteConfig!.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval:
            kDebugMode ? Duration.zero : const Duration(minutes: 5),
      ));

      await _remoteConfig!.setDefaults(const {
        'force_update_version_ios': '0.0.0',
        'force_update_version_android': '0.0.0',
        'maintenance_mode': false,
        'maintenance_message': '',
        'force_update_message': '',
        'show_release_notes': false,
        'store_url_ios': '',
        'store_url_android': '',
      });

      await _remoteConfig!.fetchAndActivate();
      _initialized = true;

      debugPrint('[AppUpdate] Remote Config initialized');
      debugPrint('[AppUpdate] Force update version: $forceUpdateVersion');
      debugPrint('[AppUpdate] Maintenance mode: $isMaintenanceMode');
    } catch (e) {
      debugPrint('[AppUpdate] Remote Config init failed: $e');
    }
  }

  /// Force-fetches latest values (bypasses the minimum-fetch-interval cache).
  Future<void> fetchLatest() async {
    if (_remoteConfig == null) return;
    try {
      await _remoteConfig!.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: Duration.zero,
      ));
      await _remoteConfig!.fetchAndActivate();
      // Restore normal interval
      await _remoteConfig!.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval:
            kDebugMode ? Duration.zero : const Duration(minutes: 5),
      ));
    } catch (e) {
      debugPrint('[AppUpdate] fetchLatest failed: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Version helpers
  // ---------------------------------------------------------------------------

  /// Returns `true` when the installed version is below [forceUpdateVersion]
  /// AND the force version actually exists in the store (safeguard against
  /// accidental misconfiguration that would lock all users out).
  Future<bool> requiresForceUpdate() async {
    if (!_initialized) return false;
    try {
      final info = await PackageInfo.fromPlatform();

      if (!isVersionBelow(info.version, forceUpdateVersion)) {
        return false;
      }

      // Safeguard: verify the force version is <= the actual store version.
      // If the admin accidentally set force_update_version to 2.0.0 but the
      // store only has 1.0.0, we skip the force update to avoid locking users.
      final storeVersion = await _getStoreAppVersion(info.packageName);
      if (storeVersion != null &&
          isVersionBelow(storeVersion, forceUpdateVersion)) {
        debugPrint(
          '[AppUpdate] SAFEGUARD: force version ($forceUpdateVersion) > '
          'store version ($storeVersion). Skipping force update.',
        );
        return false;
      }

      return true;
    } catch (e) {
      debugPrint('[AppUpdate] Force-update check failed: $e');
      return false;
    }
  }

  /// Fetches the latest version available in the App Store / Play Store.
  /// Returns null if the store cannot be reached (network error, app not found).
  Future<String?> _getStoreAppVersion(String packageName) async {
    try {
      if (Platform.isIOS) {
        final api = ITunesSearchAPI();
        final results = await api.lookupByBundleId(packageName);
        if (results != null) return api.version(results);
      } else {
        final api = PlayStoreSearchAPI();
        final doc = await api.lookupById(packageName);
        if (doc != null) return api.version(doc);
      }
    } catch (e) {
      debugPrint('[AppUpdate] Store version lookup failed: $e');
    }
    return null;
  }

  /// Semantic-version comparison: `true` when [current] < [minimum].
  static bool isVersionBelow(String current, String minimum) {
    try {
      final cur = current.split('.').map(int.parse).toList();
      final min = minimum.split('.').map(int.parse).toList();
      while (cur.length < 3) {
        cur.add(0);
      }
      while (min.length < 3) {
        min.add(0);
      }
      for (var i = 0; i < 3; i++) {
        if (cur[i] < min[i]) return true;
        if (cur[i] > min[i]) return false;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // Store URL
  // ---------------------------------------------------------------------------

  static const _iosStoreUrl =
      'https://apps.apple.com/app/blonix-crypto-card/id6759264820';

  /// Returns the store listing URL for the current platform.
  Future<String> getStoreUrl() async {
    final key = Platform.isIOS ? 'store_url_ios' : 'store_url_android';
    final url = _remoteConfig?.getString(key) ?? '';
    if (url.isNotEmpty) return url;

    if (Platform.isIOS) return _iosStoreUrl;

    final info = await PackageInfo.fromPlatform();
    return 'https://play.google.com/store/apps/details?id=${info.packageName}';
  }
}
