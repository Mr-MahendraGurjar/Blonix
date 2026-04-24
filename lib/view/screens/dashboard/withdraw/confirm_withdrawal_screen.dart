import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../widgets/custom_appbar.dart';
import 'withdrawal_in_progress_screen.dart';
import 'withdrawal_history_screen.dart';
import '../../../../providers/wallet_provider.dart';
import '../../../../providers/mpin_provider.dart';
import '../../../../data/repository/wallet_repository.dart';
import '../../../screens/auth/enter_mpin_screen.dart';
import '../../../screens/auth/mpin_screen.dart';
import '../../../widgets/custom_snackbar.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfirmWithdrawalScreen extends ConsumerStatefulWidget {
  final String currencyCode;
  final String toAddress;
  final String amount;
  final String network;
  final String networkShortName;
  final String networkIcon;

  const ConfirmWithdrawalScreen({
    super.key,
    required this.currencyCode,
    required this.toAddress,
    required this.amount,
    required this.network,
    required this.networkShortName,
    required this.networkIcon,
  });

  @override
  ConsumerState<ConfirmWithdrawalScreen> createState() =>
      _ConfirmWithdrawalScreenState();
}

class _ConfirmWithdrawalScreenState
    extends ConsumerState<ConfirmWithdrawalScreen> {
  bool isLoading = false;
  bool isLoadingFee = false;
  final WalletRepository _walletRepository = WalletRepository();
  String? networkFee;
  String? networkFeeCurrency;

  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}......${address.substring(address.length - 6)}';
  }

  /// API body `network`: `BSC` vs `TRON` (from [networkShortName] on withdraw flow).
  String get _withdrawApiNetwork {
    if (widget.networkShortName == 'Tron') return 'TRON';
    return 'BSC';
  }

  @override
  void initState() {
    super.initState();
    _fetchWithdrawalFee();
  }

  Future<void> _fetchWithdrawalFee() async {
    setState(() => isLoadingFee = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null || token.isEmpty) {
        setState(() {
          networkFee = '0';
          networkFeeCurrency = 'USD';
          isLoadingFee = false;
        });
        return;
      }

      final response = await _walletRepository.getWithdrawalFee(
        token: token,
        amount: widget.amount,
        network: widget.networkShortName,
      );
      
      if (mounted) {
        // Handle different possible response formats
        if (response is Map<String, dynamic>) {
          // Check for common response formats
          final fee = response['fee'] ?? 
                     response['networkFee'] ?? 
                     response['amount'] ?? 
                     response['data']?['fee'] ??
                     response['data']?['networkFee'] ??
                     response['data']?['amount'] ??
                     '0';
          
          final currency = response['currency'] ?? 
                          response['currencyCode'] ??
                          response['data']?['currency'] ??
                          response['data']?['currencyCode'] ??
                          'USD';
          
          setState(() {
            networkFee = fee.toString();
            networkFeeCurrency = currency.toString();
          });
        } else {
          setState(() {
            networkFee = '0';
            networkFeeCurrency = 'USD';
          });
        }
      }
    } catch (e) {
      // On error, default to 0
      if (mounted) {
        setState(() {
          networkFee = '0';
          networkFeeCurrency = 'USD';
        });
      }
    } finally {
      if (mounted) {
        setState(() => isLoadingFee = false);
      }
    }
  }

  Future<void> _handleConfirm() async {
    if (isLoading) return;

    // Check if mPIN is enabled
    final mpinNotifier = ref.read(mpinProvider.notifier);
    final pinEnabled = await mpinNotifier.checkPinStatus();

    if (pinEnabled) {
      // Show mPIN verification screen
      final verified = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (context) => const EnterMpinScreen()),
      );

      if (verified != true) {
        // User cancelled or PIN verification failed
        return;
      }

      // Small delay to ensure the previous screen is fully popped
      await Future.delayed(const Duration(milliseconds: 100));
    } else {
      // mPIN not set, show setup screen first
      if (mounted) {
        final pinSet = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) => const MpinScreen(canSkip: false),
          ),
        );

        // If PIN was not set, don't proceed
        if (pinSet != true) {
          return;
        }
      }
    }

    // Proceed with withdrawal after PIN verification
    if (!mounted) return;

    setState(() => isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null || token.isEmpty) {
        throw Exception('User not authenticated');
      }

      final response = await _walletRepository.withdraw(
        token: token,
        toAddress: widget.toAddress,
        amount: widget.amount,
        network: _withdrawApiNetwork,
      );

      if (response['success'] == true) {
        // Extract the success message and data from the API response
        final successMessage = response['message'] ?? 'Withdrawal request submitted successfully';
        final data = response['data'] as Map<String, dynamic>?;
        final transactionId = data?['transactionId'] ?? '';
        final amount = data?['amount']?.toString() ?? widget.amount;
        final toAddress = data?['toAddress']?.toString() ?? widget.toAddress;
        final status = data?['status']?.toString() ?? 'pending';

        if (mounted) {
          // Show success message first
          CustomSnackBar.showSuccess(
            context,
            message: successMessage,
          );

          // Small delay to show the message, then navigate
          await Future.delayed(const Duration(milliseconds: 1500));

          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => WithdrawalInProgressScreen(
                  currencyCode: widget.currencyCode,
                  amount: amount,
                  toAddress: toAddress,
                  status: status,
                  transactionId: transactionId,
                ),
              ),
            );
          }
        }
      } else {
        throw Exception(response['message'] ?? 'Withdrawal failed');
      }
    } catch (e) {
      if (mounted) {
        String errorMessage = 'Withdrawal failed. Please try again.';
        
        // Extract the actual error message from the exception
        if (e is DioException && e.response?.data != null) {
          // Try to get error message from different possible fields
          final responseData = e.response?.data;
          if (responseData is Map<String, dynamic>) {
            errorMessage = responseData['error'] ?? 
                          responseData['message'] ?? 
                          errorMessage;
          }
        } else if (e is Exception) {
          // ApiService throws Exception with the actual error message
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        
        CustomSnackBar.showError(
          context,
          message: errorMessage,
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  double get _usdEquivalent {
    final amount = double.tryParse(widget.amount) ?? 0.0;
    return amount; // USDT is 1:1 with USD
  }

  double get _networkFeeUsd {
    if (networkFee == null) return 0.0;
    final fee = double.tryParse(networkFee ?? '0') ?? 0.0;
    // If the fee is already in USD, return as is
    // Otherwise, you might need to convert based on currency
    return fee;
  }

  double get _totalCost {
    final amount = double.tryParse(widget.amount) ?? 0.0;
    return amount - _networkFeeUsd;
  }

  String get _networkFeeDisplay {
    if (isLoadingFee) {
      return 'Loading...';
    }
    if (networkFee == null || networkFee == '0' || networkFee == '0.0') {
      return '-0 USD';
    }
    final fee = double.tryParse(networkFee ?? '0') ?? 0.0;
    if (fee == 0.0) {
      return '-0 USD';
    }
    return '${fee.toStringAsFixed(2)} ${networkFeeCurrency ?? 'USD'}';
  }

  @override
  Widget build(BuildContext context) {
    final walletState = ref.watch(walletProvider);
    final fromAddress = walletState.walletAddress;

    return Scaffold(
      appBar: customAppbar(
        title: 'Confirm Withdrawal',
        context: context,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WithdrawalHistoryScreen(),
                ),
              );
            },
            icon: const Icon(Icons.history, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Amount Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: kAppGreenColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: CommonImageView(
                        svgPath: widget.networkIcon,
                        height: 32,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: '${widget.amount} ${widget.currencyCode}',
                            size: 24,
                            weight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 4),
                          MyText(
                            text: '\$${_usdEquivalent.toStringAsFixed(2)}',
                            size: 14,
                            color: kAppGreyColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Details Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildDetailRow(
                      label: 'To',
                      value: _truncateAddress(widget.toAddress),
                    ),
                    SizedBox(height: 20),
                    _buildDetailRow(
                      label: 'Network',
                      value: widget.network,
                      iconPath: _getNetworkIcon(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              Spacer(),
              // Cost Summary
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildDetailRow(label: 'Network Fee', value: _networkFeeDisplay),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: 'Received Amount',
                          size: 16,
                          weight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        MyText(
                          text: '\$ ${_totalCost.toStringAsFixed(2)}',
                          size: 16,
                          weight: FontWeight.bold,
                          color: kAppGreenColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Confirm Button
              MyButton.filled(
                buttonText: 'Confirm',
                textColor: kAppTextColor,
                backgroundColor: kAppPinkButtonColor,
                onTap: isLoading ? () {} : _handleConfirm,
                isLoading: isLoading,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String label,
    required String value,
    String? subValue,
    Widget? iconPath,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(text: label, size: 14, color: kAppGreyColor),
        const Spacer(),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (iconPath != null) ...[iconPath, const SizedBox(width: 2)],
                  Flexible(
                    child: MyText(
                      text: value,
                      size: 14,
                      weight: FontWeight.w500,
                      color: Colors.white,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
              if (subValue != null) ...[
                const SizedBox(height: 4),
                MyText(
                  text: subValue,
                  size: 12,
                  color: kAppGreyColor,
                  textAlign: TextAlign.end,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget? _getNetworkIcon() {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: CommonImageView(svgPath: widget.networkIcon, height: 16),
    );
  }
}
