import 'package:blonix/data/network/api_service.dart';
import 'package:blonix/data/repository/three_ds_repository.dart';
import 'package:blonix/models/three_ds_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Repository provider
final threeDSRepositoryProvider = Provider<ThreeDSRepository>((ref) {
  return ThreeDSRepository(ApiService());
});

// 3DS State
class ThreeDSState {
  final ThreeDSModel? currentVerification;
  final bool isLoading;
  final String? error;
  final bool isProcessing;

  ThreeDSState({
    this.currentVerification,
    this.isLoading = false,
    this.error,
    this.isProcessing = false,
  });

  ThreeDSState copyWith({
    ThreeDSModel? currentVerification,
    bool? isLoading,
    String? error,
    bool? isProcessing,
    bool clearVerification = false,
    bool clearError = false,
  }) {
    return ThreeDSState(
      currentVerification: clearVerification ? null : currentVerification ?? this.currentVerification,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
      isProcessing: isProcessing ?? this.isProcessing,
    );
  }
}

// 3DS Notifier
class ThreeDSNotifier extends Notifier<ThreeDSState> {
  @override
  ThreeDSState build() {
    return ThreeDSState();
  }

  ThreeDSRepository get _repository => ref.read(threeDSRepositoryProvider);

  /// Set current 3DS verification request
  void setVerification(ThreeDSModel verification) {
    debugPrint('🔐 [3DS Provider] Setting verification: ${verification.authId}');
    state = state.copyWith(
      currentVerification: verification,
      clearError: true,
    );
  }

  /// Clear current verification
  void clearVerification() {
    debugPrint('🔐 [3DS Provider] Clearing verification');
    state = state.copyWith(
      clearVerification: true,
      clearError: true,
      isProcessing: false,
    );
  }

  /// Submit 3DS verification (approve or reject)
  /// Returns a map with 'success' and 'message' keys
  Future<Map<String, dynamic>> submitVerification({
    required String authId,
    required bool approve,
  }) async {
    if (state.isProcessing) {
      debugPrint('⚠️ [3DS Provider] Already processing a verification');
      return {'success': false, 'message': 'Already processing'};
    }

    try {
      state = state.copyWith(
        isProcessing: true,
        clearError: true,
      );

      debugPrint('🔐 [3DS Provider] Submitting verification - authId: $authId, approve: $approve');

      // Get token from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null || token.isEmpty) {
        throw Exception('Authentication token not found');
      }

      // Submit verification
      final response = await _repository.submit3DSVerification(
        authId: authId,
        approve: approve,
        token: token,
      );

      debugPrint('✅ [3DS Provider] Verification submitted successfully');
      debugPrint('   Response: $response');

      // Extract message from response
      final message = response['message'] ?? 'Verification submitted successfully';

      // Clear the current verification after successful submission
      state = state.copyWith(
        clearVerification: true,
        isProcessing: false,
      );

      return {'success': true, 'message': message};
    } catch (e) {
      debugPrint('❌ [3DS Provider] Verification error: $e');
      
      final errorMessage = e.toString().replaceAll('Exception: ', '');
      
      state = state.copyWith(
        error: errorMessage,
        isProcessing: false,
      );

      return {'success': false, 'message': errorMessage};
    }
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

// Provider instance
final threeDSProvider = NotifierProvider<ThreeDSNotifier, ThreeDSState>(() {
  return ThreeDSNotifier();
});
