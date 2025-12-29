// lib/providers/device_provider.dart

import 'package:blonix/data/repository/device_repository.dart';
import 'package:blonix/models/device_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeviceNotifier extends Notifier<DeviceState> {
  final DeviceRepository _deviceRepository = DeviceRepository();

  @override
  DeviceState build() {
    // Initialize with empty state
    return DeviceState(devices: []);
  }

  /// Removes a device from the list
  Future<void> removeDevice(String deviceId) async {
    // Don't allow removing if already loading
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null, successMessage: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) {
        throw Exception('User not authenticated');
      }

      await _deviceRepository.removeDevice(token, deviceId);

      // Remove device from list
      final updatedDevices = state.devices
          .where((device) => device.id != deviceId)
          .toList();

      state = state.copyWith(
        devices: updatedDevices,
        isLoading: false,
        error: null,
        successMessage: 'Device removed successfully',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to remove device: ${e.toString()}',
        successMessage: null,
      );
    }
  }

  /// Fetches all devices from the server
  Future<void> fetchDevices() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) {
        throw Exception('User not authenticated');
      }

      final response = await _deviceRepository.getDevices(token);
      
      // Parse the response
      final devicesData = response['data']['devices'] as List;
      final devices = devicesData
          .map((json) => Device.fromJson(json as Map<String, dynamic>))
          .toList();

      state = state.copyWith(devices: devices, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to fetch devices: ${e.toString()}',
      );
    }
  }

  /// Clears any error messages
  void clearError() {
    state = state.copyWith(error: null);
  }

  /// Clears any success messages
  void clearSuccess() {
    state = state.copyWith(successMessage: null);
  }

  /// Logs out from all devices except current
  Future<void> logoutAllDevices() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null, successMessage: null);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null) {
        throw Exception('User not authenticated');
      }

      await _deviceRepository.logoutAllDevices(token);

      // Refresh the device list
      await fetchDevices();
      
      // Set success message
      state = state.copyWith(
        successMessage: 'Successfully logged out from all devices',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to logout from all devices: ${e.toString()}',
        successMessage: null,
      );
    }
  }
}

/// Provider for device management
final deviceProvider = NotifierProvider<DeviceNotifier, DeviceState>(() {
  return DeviceNotifier();
});
