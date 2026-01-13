import 'dart:async';
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/main.dart';
import 'package:blonix/models/three_ds_model.dart';
import 'package:blonix/providers/three_ds_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ThreeDSScreen extends ConsumerStatefulWidget {
  final ThreeDSModel verification;

  const ThreeDSScreen({
    super.key,
    required this.verification,
  });

  @override
  ConsumerState<ThreeDSScreen> createState() => _ThreeDSScreenState();
}

class _ThreeDSScreenState extends ConsumerState<ThreeDSScreen> {
  Timer? _countdownTimer;
  int _remainingSeconds = 0;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.verification.expiresInSeconds;
    _startCountdown();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
        // Auto-reject when time expires
        _handleExpiry();
      }
    });
  }

  void _handleExpiry() {
    if (!_isProcessing && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transaction verification expired'),
          backgroundColor: kAppRedColor,
        ),
      );
      Navigator.pop(context);
    }
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(1, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  String _formatDateTime(String dateTimeStr) {
    try {
      final dateTime = DateTime.parse(dateTimeStr);
      return DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
    } catch (e) {
      return dateTimeStr;
    }
  }

  Future<void> _handleVerification(bool approve) async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
    });

    final result = await ref.read(threeDSProvider.notifier).submitVerification(
          authId: widget.verification.authId,
          approve: approve,
        );

    if (mounted) {
      final success = result['success'] ?? false;
      final message = result['message'] ?? 'Unknown response';

      if (success) {
        debugPrint('✅ [3DS Screen] Verification successful: $message');
        
        // Show SnackBar first
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: approve ? kAppGreenColor : kAppRedColor,
            duration: const Duration(seconds: 2),
          ),
        );
        
        // Close the screen after a short delay so user can see the message
        Future.delayed(const Duration(milliseconds: 800), () {
          debugPrint('🚪 [3DS Screen] Attempting to close screen...');
          
          // Try multiple methods to ensure the screen closes
          bool closed = false;
          
          // Method 1: Use navigatorKey (same way it was opened)
          try {
            if (navigatorKey.currentState != null && navigatorKey.currentState!.canPop()) {
              navigatorKey.currentState!.pop();
              debugPrint('✅ [3DS Screen] Screen closed via navigatorKey');
              closed = true;
            } else {
              debugPrint('⚠️ [3DS Screen] navigatorKey cannot pop');
            }
          } catch (e) {
            debugPrint('❌ [3DS Screen] navigatorKey error: $e');
          }
          
          // Method 2: Use context if first method didn't work
          if (!closed && mounted) {
            try {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
                debugPrint('✅ [3DS Screen] Screen closed via context');
                closed = true;
              } else {
                debugPrint('⚠️ [3DS Screen] Context cannot pop');
              }
            } catch (e) {
              debugPrint('❌ [3DS Screen] Context pop error: $e');
            }
          }
          
          // Method 3: Force close with maybePop
          if (!closed && mounted) {
            try {
              Navigator.of(context).maybePop();
              debugPrint('✅ [3DS Screen] Screen closed via maybePop');
            } catch (e) {
              debugPrint('❌ [3DS Screen] maybePop error: $e');
            }
          }
          
          if (!closed) {
            debugPrint('❌ [3DS Screen] All close methods failed!');
          }
        });
      } else {
        setState(() {
          _isProcessing = false;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: kAppRedColor,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBar(
        backgroundColor: kWhiteColor,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          '3DS',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
            fontFamily: 'SFPRODISPLAY',
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Alert message
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'A transaction is pending. Confirm authorization?',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey[700],
                          fontFamily: 'SFPRODISPLAY',
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 24),

                    // Transaction Amount
                    _buildInfoCard(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Transaction Amount',
                      value: '${widget.verification.transactionAmount} ${widget.verification.transactionCurrency}',
                    ),

                    const SizedBox(height: 16),

                    // Card Number
                    _buildInfoCard(
                      icon: Icons.credit_card,
                      title: 'Card Number',
                      value: widget.verification.cardPan,
                    ),

                    const SizedBox(height: 16),

                    // Transaction Time
                    _buildInfoCard(
                      icon: Icons.access_time,
                      title: 'Transaction Time',
                      value: _formatDateTime(widget.verification.createdAt),
                    ),

                    const SizedBox(height: 16),

                    // Merchant
                    _buildInfoCard(
                      icon: Icons.store_outlined,
                      title: 'Merchant',
                      value: widget.verification.merchantName,
                      isLast: true,
                    ),

                    const SizedBox(height: 24),

                    // Countdown Timer
                    if (_remainingSeconds > 0)
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _remainingSeconds <= 30
                                ? kAppRedColor.withOpacity(0.1)
                                : const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.timer_outlined,
                                size: 20,
                                color: _remainingSeconds <= 30
                                    ? kAppRedColor
                                    : Colors.grey[700],
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Time remaining: ${_formatTime(_remainingSeconds)}',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: _remainingSeconds <= 30
                                      ? kAppRedColor
                                      : Colors.grey[700],
                                  fontFamily: 'SFPRODISPLAY',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Action Buttons
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: kWhiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Reject Button
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: OutlinedButton(
                        onPressed: _isProcessing ? null : () => _handleVerification(false),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: BorderSide(
                            color: _isProcessing ? Colors.grey[300]! : Colors.black,
                            width: 2,
                          ),
                          backgroundColor: kWhiteColor,
                        ),
                        child: _isProcessing
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.grey,
                                ),
                              )
                            : const Text(
                                'Reject',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                  fontFamily: 'SFPRODISPLAY',
                                ),
                              ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 16),

                  // Approve Button
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isProcessing ? null : () => _handleVerification(true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isProcessing
                              ? Colors.grey
                              : const Color(0xFF1B5E20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: _isProcessing
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Approve',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  fontFamily: 'SFPRODISPLAY',
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 24,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey[600],
                    fontFamily: 'SFPRODISPLAY',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: 'SFPRODISPLAY',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
