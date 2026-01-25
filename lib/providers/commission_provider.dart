import 'package:blonix/data/repository/commission_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CommissionState {
  final double? commissionBalance;
  final double? mainBalance;
  final double? totalCommissionEarned;
  final double? totalCommissionClaimed;
  final double? minimumWithdrawal;
  final bool? canClaim;
  final bool? hasPendingClaim;
  final double? pendingAmount;
  final bool isLoading;
  final String? error;
  final String? successMessage;

  CommissionState({
    this.commissionBalance,
    this.mainBalance,
    this.totalCommissionEarned,
    this.totalCommissionClaimed,
    this.minimumWithdrawal,
    this.canClaim,
    this.hasPendingClaim,
    this.pendingAmount,
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  CommissionState copyWith({
    double? commissionBalance,
    double? mainBalance,
    double? totalCommissionEarned,
    double? totalCommissionClaimed,
    double? minimumWithdrawal,
    bool? canClaim,
    bool? hasPendingClaim,
    double? pendingAmount,
    bool? isLoading,
    String? error,
    String? successMessage,
  }) {
    return CommissionState(
      commissionBalance: commissionBalance ?? this.commissionBalance,
      mainBalance: mainBalance ?? this.mainBalance,
      totalCommissionEarned: totalCommissionEarned ?? this.totalCommissionEarned,
      totalCommissionClaimed: totalCommissionClaimed ?? this.totalCommissionClaimed,
      minimumWithdrawal: minimumWithdrawal ?? this.minimumWithdrawal,
      canClaim: canClaim ?? this.canClaim,
      hasPendingClaim: hasPendingClaim ?? this.hasPendingClaim,
      pendingAmount: pendingAmount ?? this.pendingAmount,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      successMessage: successMessage ?? this.successMessage,
    );
  }
}

class CommissionNotifier extends Notifier<CommissionState> {
  final CommissionRepository _commissionRepository = CommissionRepository();

  @override
  CommissionState build() {
    return CommissionState();
  }

  Future<void> fetchCommissionBalance() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      
      if (token == null || token.isEmpty) {
        state = state.copyWith(
          isLoading: false,
          error: 'User not authenticated',
        );
        return;
      }

      state = state.copyWith(isLoading: true, error: null);

      final response = await _commissionRepository.getCommissionBalance(token);

      if (response['status'] == 'success') {
        final data = response['data'] as Map<String, dynamic>;
        state = state.copyWith(
          commissionBalance: (data['commissionBalance'] ?? 0).toDouble(),
          mainBalance: (data['mainBalance'] ?? 0).toDouble(),
          totalCommissionEarned: (data['totalCommissionEarned'] ?? 0).toDouble(),
          totalCommissionClaimed: (data['totalCommissionClaimed'] ?? 0).toDouble(),
          minimumWithdrawal: (data['minimumWithdrawal'] ?? 0).toDouble(),
          canClaim: data['canClaim'] ?? false,
          hasPendingClaim: data['hasPendingClaim'] ?? false,
          pendingAmount: (data['pendingAmount'] ?? 0).toDouble(),
          isLoading: false,
          error: null,
        );
      } else {
        throw Exception(response['message'] ?? 'Failed to fetch commission balance');
      }
    } catch (e) {
      String errorMessage = 'Failed to fetch commission balance';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );
    }
  }

  Future<bool> claimCommission(double amount) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      
      if (token == null || token.isEmpty) {
        state = state.copyWith(error: 'User not authenticated');
        return false;
      }

      // Check if there's a pending claim first
      if (state.hasPendingClaim == true) {
        state = state.copyWith(error: 'You have a pending withdrawal request. Please wait for it to be processed before making a new claim.');
        return false;
      }

      // Check if canClaim is true
      if (state.canClaim != true) {
        state = state.copyWith(error: 'Commission cannot be claimed at this time');
        return false;
      }

      state = state.copyWith(isLoading: true, error: null, successMessage: null);

      final response = await _commissionRepository.claimCommission(
        token: token,
        amount: amount,
      );

      if (response['status'] == 'success') {
        // Extract the message from data.message if available, otherwise use the main message
        final data = response['data'] as Map<String, dynamic>?;
        final successMessage = data?['message'] ?? response['message'] ?? 'Commission claimed successfully';
        
        // Refresh commission balance after successful claim
        await fetchCommissionBalance();
        
        // Store the success message in state
        state = state.copyWith(
          isLoading: false,
          successMessage: successMessage,
          error: null,
        );
        
        return true;
      } else {
        throw Exception(response['message'] ?? 'Failed to claim commission');
      }
    } catch (e) {
      String errorMessage = 'Failed to claim commission';
      if (e is DioException && e.response?.data != null) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
      } else if (e is Exception) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );
      return false;
    }
  }

  void refresh() {
    fetchCommissionBalance();
  }
}

final commissionProvider = NotifierProvider<CommissionNotifier, CommissionState>(() {
  return CommissionNotifier();
});
