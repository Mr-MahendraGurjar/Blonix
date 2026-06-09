import 'dart:io';
import 'package:blonix/constant/verification_id_types.dart';
import 'package:blonix/data/repository/verification_repository.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VerificationState {
  final int currentStep;
  final String? firstName;
  final String? lastName;
  final String? dob; // Simplified for now
  final String? nationality;
  final String? idType;
  final String? idNumber;
  final File? idFrontImage;
  final File? idBackImage;
  final bool isLoading;
  final String? livenessUrl;
  final String? verificationStatus;
  final String? kycStatusName;
  final String? idExpiryDate;
  final bool idHasNoExpiryDate;

  VerificationState({
    this.currentStep = 0,
    this.firstName,
    this.lastName,
    this.dob,
    this.nationality,
    this.idType,
    this.idNumber,
    this.idFrontImage,
    this.idBackImage,
    this.isLoading = false,
    this.livenessUrl,
    this.verificationStatus,
    this.kycStatusName,
    this.idExpiryDate,
    this.idHasNoExpiryDate = false,
  });

  VerificationState copyWith({
    int? currentStep,
    String? firstName,
    String? lastName,
    String? dob,
    String? nationality,
    String? idType,
    String? idNumber,
    File? idFrontImage,
    File? idBackImage,
    bool? isLoading,
    String? livenessUrl,
    String? verificationStatus,
    bool clearVerificationStatus = false,
    String? kycStatusName,
    bool clearKycStatusName = false,
    String? idExpiryDate,
    bool? idHasNoExpiryDate,
  }) {
    return VerificationState(
      currentStep: currentStep ?? this.currentStep,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      nationality: nationality ?? this.nationality,
      idType: idType ?? this.idType,
      idNumber: idNumber ?? this.idNumber,
      idFrontImage: idFrontImage ?? this.idFrontImage,
      idBackImage: idBackImage ?? this.idBackImage,
      isLoading: isLoading ?? this.isLoading,
      livenessUrl: livenessUrl ?? this.livenessUrl,
      verificationStatus: clearVerificationStatus
          ? null
          : verificationStatus ?? this.verificationStatus,
      kycStatusName: clearKycStatusName
          ? null
          : kycStatusName ?? this.kycStatusName,
      idExpiryDate: idExpiryDate ?? this.idExpiryDate,
      idHasNoExpiryDate: idHasNoExpiryDate ?? this.idHasNoExpiryDate,
    );
  }
}

class _KycStatusSnapshot {
  final String kycStatus;
  final String kycStatusName;
  final String level2Status;
  final bool level2Completed;

  const _KycStatusSnapshot({
    required this.kycStatus,
    required this.kycStatusName,
    required this.level2Status,
    required this.level2Completed,
  });

  factory _KycStatusSnapshot.fromResponse(dynamic response) {
    final responseMap = _asMap(response);
    final data = _asMap(responseMap?['data']) ?? responseMap ?? {};
    final legacyLivenessData = _asMap(data['liveness']);

    return _KycStatusSnapshot(
      kycStatus: _stringValue(data['kycStatus'] ?? data['kyc']),
      kycStatusName: _stringValue(data['kycStatusName']),
      level2Status: _stringValue(
        data['level2Status'] ?? legacyLivenessData?['status'],
      ),
      level2Completed: _boolValue(
        data['level2Completed'] ?? legacyLivenessData?['completed'],
      ),
    );
  }

  String get normalizedKycStatus => _normalizeStatus(kycStatus);

  String get normalizedLevel2Status => _normalizeStatus(level2Status);

  bool get isApproved =>
      normalizedKycStatus == 'APPROVED' || normalizedKycStatus == 'SUCCESS';

  bool get isRejected =>
      normalizedKycStatus == 'REJECTED' ||
      normalizedKycStatus == 'FAILED' ||
      normalizedKycStatus == 'FAILURE' ||
      normalizedKycStatus == 'DECLINED';

  bool get isNotSubmitted => normalizedKycStatus == 'NOT_SUBMITTED';

  bool get isSubmitted => normalizedKycStatus == 'SUBMITTED';

  bool get requiresLiveness => isSubmitted && !level2Completed;

  bool get isLevel2Rejected =>
      normalizedLevel2Status == 'REJECTED' ||
      normalizedLevel2Status == 'FAILED' ||
      normalizedLevel2Status == 'FAILURE' ||
      normalizedLevel2Status == 'DECLINED';

  bool get isLevel2UnderReview =>
      normalizedLevel2Status == 'UNDER_REVIEW' ||
      normalizedLevel2Status == 'PENDING';

  bool get canApplyForCard =>
      isApproved || (isSubmitted && level2Completed && !isLevel2UnderReview);

  String? get verificationStatus {
    if (isApproved) return 'SUCCESS';
    if (isRejected) return 'REJECTED';
    if (isNotSubmitted) return 'not_submitted';
    if (!isSubmitted) return null;
    if (isLevel2Rejected) return 'REJECTED';
    if (normalizedLevel2Status.isNotEmpty) return normalizedLevel2Status;
    return 'PENDING';
  }

  static Map<String, dynamic>? _asMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) {
      return value.map((key, mapValue) => MapEntry(key.toString(), mapValue));
    }
    return null;
  }

  static String _stringValue(dynamic value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? '' : text;
  }

  static bool _boolValue(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final normalized = value.trim().toLowerCase();
      return normalized == 'true' || normalized == '1' || normalized == 'yes';
    }
    return false;
  }

  static String _normalizeStatus(String value) {
    return value.trim().toUpperCase().replaceAll('-', '_').replaceAll(' ', '_');
  }
}

class VerificationNotifier extends Notifier<VerificationState> {
  static const _livenessCompletedAtKey = 'kyc_liveness_completed_at';
  static const _livenessCompletionGracePeriod = Duration(minutes: 30);

  final VerificationRepository _verificationRepository =
      VerificationRepository();

  @override
  VerificationState build() {
    return VerificationState();
  }

  void nextStep() {
    state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void updateFormData({
    String? firstName,
    String? lastName,
    String? dob,
    String? nationality,
    String? idType,
    String? idNumber,
    String? idExpiryDate,
    bool? idHasNoExpiryDate,
  }) {
    final hasNoExpiryDate = idHasNoExpiryDate ?? state.idHasNoExpiryDate;
    state = state.copyWith(
      firstName: firstName ?? state.firstName,
      lastName: lastName ?? state.lastName,
      dob: dob ?? state.dob,
      nationality: nationality ?? state.nationality,
      idType: idType ?? state.idType,
      idNumber: idNumber ?? state.idNumber,
      idExpiryDate: hasNoExpiryDate ? '' : (idExpiryDate ?? state.idExpiryDate),
      idHasNoExpiryDate: hasNoExpiryDate,
    );
  }

  void captureIdFront(File image) {
    state = state.copyWith(idFrontImage: image);
  }

  void captureIdBack(File image) {
    state = state.copyWith(idBackImage: image);
  }

  void reset() {
    state = VerificationState();
  }

  /// API/repository errors are thrown as [Exception]; show the message to the user.
  String _userFacingErrorMessage(Object e) {
    final raw = e.toString();
    if (raw.startsWith('Exception: ')) {
      final msg = raw.substring('Exception: '.length).trim();
      if (msg.isNotEmpty) return msg;
    } else if (raw.trim().isNotEmpty) {
      return raw.trim();
    }
    return t.apply_card.something_went_wrong;
  }

  Future<bool> submitKyc(BuildContext context) async {
    // Check validation based on ID Type
    final isPassport = VerificationIdTypes.isPassport(state.idType);

    if (state.idFrontImage == null) {
      CustomSnackBar.showError(
        context,
        message: t.verification.scan.upload_id_front,
      );
      return false;
    }

    if (!isPassport && state.idBackImage == null) {
      CustomSnackBar.showError(
        context,
        message: t.verification.scan.upload_id_back,
      );
      return false;
    }

    state = state.copyWith(isLoading: true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception('Authentication token not found');
      }

      // Nationality is stored as country code (same list as apply card) or legacy name
      final countryArea =
          (state.nationality != null && state.nationality!.length == 2)
          ? state.nationality!
          : _mapCountryToCode(state.nationality ?? '');
      final cardHasNoExpiry =
          VerificationIdTypes.allowsNoExpiry(state.idType) &&
          state.idHasNoExpiryDate;

      await _verificationRepository.submitKyc(
        token: token,
        countryArea: countryArea,
        firstNameEn: state.firstName ?? '',
        lastNameEn: state.lastName ?? '',
        birthday: state.dob ?? '',
        identityCardType: VerificationIdTypes.toTevauCode(state.idType),
        identityCard: state.idNumber ?? '',
        cardHasNoExpiry: cardHasNoExpiry,
        identityCardValidityTime: cardHasNoExpiry ? null : state.idExpiryDate,
        frontImage: state.idFrontImage!,
        // Reverted debug hack: backImage is nullable for Passport
        backImage: state.idBackImage,
      );

      if (context.mounted) {
        CustomSnackBar.showSuccess(
          context,
          message: t.verification.steps.kyc_submitted_successfully,
        );
        // Step 4: Fetch Liveness URL
        await fetchLivenessUrl(context);
        return true;
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      if (context.mounted) {
        CustomSnackBar.showError(context, message: _userFacingErrorMessage(e));
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
    return false;
  }

  Future<void> fetchLivenessUrl(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) throw Exception('Authentication token not found');

      final response = await _verificationRepository.getLivenessUrl(token);

      final url =
          response['data']?['url'] ?? response['url'] ?? response.toString();

      state = state.copyWith(livenessUrl: url);

      state = state.copyWith(currentStep: 4);
    } catch (e) {
      state = state.copyWith(isLoading: false);
      if (context.mounted) {
        CustomSnackBar.showError(context, message: _userFacingErrorMessage(e));
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> jumpToLiveness(BuildContext context) async {
    state = state.copyWith(currentStep: 4);
    await fetchLivenessUrl(context);
  }

  void _setVerificationStatus(
    String? verificationStatus, {
    String? kycStatusName,
  }) {
    state = state.copyWith(
      verificationStatus: verificationStatus,
      clearVerificationStatus: verificationStatus == null,
      kycStatusName: kycStatusName,
      clearKycStatusName: kycStatusName == null,
    );
  }

  /// Cached raw response from the last KYC status fetch.
  /// Used to pass to the verification bottomsheet so it doesn't re-fetch.
  Map<String, dynamic>? _lastKycRawResponse;

  /// Returns the raw KYC response from the most recent fetch.
  /// Useful for passing as initialStatus to VerificationBottomSheet.
  Map<String, dynamic>? get lastKycRawResponse => _lastKycRawResponse;

  Future<_KycStatusSnapshot?> _fetchKycStatusSnapshot() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) return null;

    final response = await _verificationRepository.getKycStatus(token);
    // Cache the raw response for reuse
    if (response is Map<String, dynamic>) {
      _lastKycRawResponse = response;
    } else if (response is Map) {
      _lastKycRawResponse = response.map(
        (key, value) => MapEntry(key.toString(), value),
      );
    }
    return _KycStatusSnapshot.fromResponse(response);
  }

  Future<void> _markLivenessCompletedLocally() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _livenessCompletedAtKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  Future<void> _clearLocalLivenessCompletion() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_livenessCompletedAtKey);
  }

  Future<bool> _hasRecentLocalLivenessCompletion() async {
    final prefs = await SharedPreferences.getInstance();
    final completedAtMillis = prefs.getInt(_livenessCompletedAtKey);
    if (completedAtMillis == null) return false;

    final completedAt = DateTime.fromMillisecondsSinceEpoch(completedAtMillis);
    final isRecent =
        DateTime.now().difference(completedAt) <=
        _livenessCompletionGracePeriod;

    if (!isRecent) {
      await prefs.remove(_livenessCompletedAtKey);
    }

    return isRecent;
  }

  Future<void> fetchVerificationStatusForProfile() async {
    // Check status silently without navigation
    state = state.copyWith(isLoading: true);
    try {
      final snapshot = await _fetchKycStatusSnapshot();
      if (snapshot != null && !snapshot.requiresLiveness) {
        await _clearLocalLivenessCompletion();
      }
      _setVerificationStatus(
        snapshot?.verificationStatus,
        kycStatusName: snapshot?.kycStatusName,
      );
    } catch (e) {
      state = state.copyWith(
        verificationStatus: 'ERROR',
        clearKycStatusName: true,
      );
      // debugPrint("Error fetching profile status: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// Returns true if KYC is completed (approved, or submitted with liveness done).
  /// Use before allowing card application.
  Future<bool> isKycCompletedForCardApplication() async {
    try {
      final snapshot = await _fetchKycStatusSnapshot();
      return snapshot?.canApplyForCard ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> checkExistingStatus(
    BuildContext context, {
    Map<String, dynamic>? initialData,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final snapshot = initialData != null
          ? _KycStatusSnapshot.fromResponse(initialData)
          : await _fetchKycStatusSnapshot();

      if (snapshot == null) return;

      state = state.copyWith(kycStatusName: snapshot.kycStatusName);

      if (snapshot.isRejected) {
        await _clearLocalLivenessCompletion();
        state = state.copyWith(verificationStatus: 'REJECTED', currentStep: 5);
      } else if (snapshot.isApproved) {
        await _clearLocalLivenessCompletion();
        state = state.copyWith(verificationStatus: 'SUCCESS', currentStep: 5);
      } else if (snapshot.isSubmitted) {
        if (snapshot.requiresLiveness) {
          final hasRecentCompletion = await _hasRecentLocalLivenessCompletion();

          if (hasRecentCompletion) {
            state = state.copyWith(
              verificationStatus: snapshot.verificationStatus ?? 'PENDING',
              currentStep: 5,
            );
          } else if (context.mounted) {
            await jumpToLiveness(context);
          }
        } else {
          await _clearLocalLivenessCompletion();
          state = state.copyWith(
            verificationStatus: snapshot.verificationStatus ?? 'PENDING',
            currentStep: 5,
          );
        }
      }
      // If 'not_submitted', do nothing (stay on form step 0/1)
    } catch (e) {
      state = state.copyWith(isLoading: false);
      if (context.mounted) {
        CustomSnackBar.showError(context, message: _userFacingErrorMessage(e));
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> completeLivenessFlow(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      await _markLivenessCompletedLocally();
      state = state.copyWith(verificationStatus: 'PENDING', currentStep: 5);
    } catch (e) {
      state = state.copyWith(isLoading: false);
      if (context.mounted) {
        CustomSnackBar.showError(context, message: _userFacingErrorMessage(e));
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  String _mapCountryToCode(String country) {
    // Basic mapping based on user request. Expand as needed.
    switch (country) {
      case 'India':
        return 'IN';
      case 'Nigeria':
        return 'NG';
      case 'Ghana':
        return 'GH';
      case 'Kenya':
        return 'KE';
      case 'Uganda':
        return 'UG';
      case 'South Africa':
        return 'ZA';
      case 'Tanzania':
        return 'TZ';
      case 'Rwanda':
        return 'RW';
      case 'United States':
        return 'US';
      case 'United Arab Emirates':
        return 'AE';
      case 'United Kingdom':
        return 'UK';
      default:
        return 'IN'; // Default or handle error
    }
  }
}

final verificationProvider =
    NotifierProvider<VerificationNotifier, VerificationState>(
      VerificationNotifier.new,
    );
