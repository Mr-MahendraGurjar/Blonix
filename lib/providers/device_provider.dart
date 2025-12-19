// lib/providers/device_provider.dart

import 'package:blonix/models/device_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeviceNotifier extends Notifier<DeviceState> {
  @override
  DeviceState build() {
    // Initialize with static data
    return DeviceState(
      devices: [
        Device(
          id: '1',
          name: 'iPhone 15',
          time: '2025-11-08 22:44:55',
          location: 'India, Uttarakhand',
          ipAddress: '23.23.342.43',
          isCurrent: true,
        ),
        Device(
          id: '2',
          name: 'iPhone 15',
          time: '2025-11-08 22:44:55',
          location: 'India, Uttarakhand',
          ipAddress: '23.23.342.43',
          isCurrent: false,
        ),
        Device(
          id: '3',
          name: 'Samsung Galaxy S24',
          time: '2025-11-05 15:30:22',
          location: 'India, Delhi',
          ipAddress: '192.168.1.100',
          isCurrent: false,
        ),
      ],
    );
  }

  /// Removes a device from the list
  Future<void> removeDevice(String deviceId) async {
    // Don't allow removing if already loading
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Replace with your actual API call
      // await yourApiService.removeDevice(deviceId);

      // Remove device from list
      final updatedDevices = state.devices
          .where((device) => device.id != deviceId)
          .toList();

      state = state.copyWith(
        devices: updatedDevices,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to remove device: ${e.toString()}',
      );
    }
  }

  /// Fetches all devices from the server
  Future<void> fetchDevices() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Replace with your actual API call
      // final response = await yourApiService.getDevices();
      // final devices = (response.data as List)
      //     .map((json) => Device.fromJson(json))
      //     .toList();

      // Mock data for testing - Replace with actual API response
      final devices = [
        Device(
          id: '1',
          name: 'iPhone 15',
          time: '2025-11-08 22:44:55',
          location: 'India, Uttarakhand',
          ipAddress: '23.23.342.43',
          isCurrent: true,
        ),
        Device(
          id: '2',
          name: 'iPhone 15',
          time: '2025-11-08 22:44:55',
          location: 'India, Uttarakhand',
          ipAddress: '23.23.342.43',
          isCurrent: false,
        ),
        Device(
          id: '3',
          name: 'Samsung Galaxy S24',
          time: '2025-11-05 15:30:22',
          location: 'India, Delhi',
          ipAddress: '192.168.1.100',
          isCurrent: false,
        ),
      ];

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

  /// Logs out from all devices except current
  Future<void> logoutAllDevices() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      // TODO: Add your API call here
      // await yourApiService.logoutAllDevices();

      // Keep only the current device
      final currentDevice = state.devices
          .where((device) => device.isCurrent)
          .toList();

      state = state.copyWith(
        devices: currentDevice,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to logout from all devices: ${e.toString()}',
      );
    }
  }
}

/// Provider for device management
final deviceProvider = NotifierProvider<DeviceNotifier, DeviceState>(() {
  return DeviceNotifier();
});
