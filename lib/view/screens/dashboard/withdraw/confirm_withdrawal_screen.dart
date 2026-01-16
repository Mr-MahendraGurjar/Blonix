import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../widgets/custom_appbar.dart';
import 'withdrawal_in_progress_screen.dart';
import '../../../../providers/wallet_provider.dart';
import '../../../../data/repository/wallet_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfirmWithdrawalScreen extends ConsumerStatefulWidget {
  final String currencyCode;
  final String toAddress;
  final String amount;
  final String network;
  final String networkShortName;

  const ConfirmWithdrawalScreen({
    super.key,
    required this.currencyCode,
    required this.toAddress,
    required this.amount,
    required this.network,
    required this.networkShortName,
  });

  @override
  ConsumerState<ConfirmWithdrawalScreen> createState() =>
      _ConfirmWithdrawalScreenState();
}

class _ConfirmWithdrawalScreenState
    extends ConsumerState<ConfirmWithdrawalScreen> {
  bool isLoading = false;
  final WalletRepository _walletRepository = WalletRepository();

  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}......${address.substring(address.length - 6)}';
  }

  Future<void> _handleConfirm() async {
    if (isLoading) return;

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
      );

      if (response['success'] == true) {
        final txHash = response['data']?['txHash'] ?? '';
        
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => WithdrawalInProgressScreen(
                currencyCode: widget.currencyCode,
                amount: widget.amount,
                toAddress: widget.toAddress,
                network: widget.network,
                txHash: txHash,
              ),
            ),
          );
        }
      } else {
        throw Exception(response['message'] ?? 'Withdrawal failed');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: Colors.red,
          ),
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
            onPressed: () {},
            icon: const Icon(Icons.history, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18),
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
                      child: const Icon(
                        Icons.circle,
                        color: kAppGreenColor,
                        size: 32,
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
                      label: 'From',
                      value: 'Invincible Investment',
                      subValue: _truncateAddress(fromAddress),
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    _buildDetailRow(
                      label: 'To',
                      value: _truncateAddress(widget.toAddress),
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    _buildDetailRow(
                      label: 'Network',
                      value: widget.network,
                      icon: _getNetworkIcon(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Cost Summary
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kLightBlockColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildDetailRow(
                      label: 'Network Fee',
                      value: '-0 USD',
                    ),
                    const Divider(color: kAppGreyColor, height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: 'Total Cost',
                          size: 16,
                          weight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        MyText(
                          text: '\$ ${widget.amount}',
                          size: 16,
                          weight: FontWeight.bold,
                          color: kAppGreenColor,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Confirm Button
              MyButton.filled(
                buttonText: 'Confirm',
                backgroundColor: Colors.pink,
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
    Widget? icon,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: label,
          size: 14,
          color: kAppGreyColor,
        ),
        const Spacer(),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    icon,
                    const SizedBox(width: 8),
                  ],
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
    if (widget.networkShortName == 'BNB Smart Chain') {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: Colors.amber.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.diamond,
          color: Colors.amber,
          size: 16,
        ),
      );
    }
    return null;
  }
}