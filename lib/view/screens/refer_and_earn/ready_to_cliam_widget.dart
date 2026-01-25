import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/commission_provider.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:shimmer/shimmer.dart';

import '../../widgets/common_image.dart';

class ReadyToCliamWidget extends ConsumerStatefulWidget {
  final int referredUsersCount;
  
  const ReadyToCliamWidget({
    super.key,
    this.referredUsersCount = 0,
  });

  @override
  ConsumerState<ReadyToCliamWidget> createState() => _ReadyToCliamWidgetState();
}

class _ReadyToCliamWidgetState extends ConsumerState<ReadyToCliamWidget> {
  @override
  void initState() {
    super.initState();
    // Fetch commission balance when widget loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(commissionProvider.notifier).fetchCommissionBalance();
    });
  }

  @override
  Widget build(BuildContext context) {
    final commissionState = ref.watch(commissionProvider);
    final commissionBalance = commissionState.commissionBalance ?? 0.0;
    final canClaim = commissionState.canClaim ?? false;
    final hasPendingClaim = commissionState.hasPendingClaim ?? false;
    final isLoading = commissionState.isLoading;
    final minimumWithdrawal = commissionState.minimumWithdrawal ?? 0.0;
    final pendingAmount = commissionState.pendingAmount ?? 0.0;
    final totalCommissionClaimed = commissionState.totalCommissionClaimed ?? 0.0;
    
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Container(
            decoration: BoxDecoration(
              color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ready to Claim amount
                Flexible(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: context.t.referral.ready_to_claim,
                        size: 14,
                        weight: FontWeight.w400,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          MyText(
                            text: commissionBalance.toStringAsFixed(2),
                            size: 24,
                            weight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "SFPRODISPLAY",
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: MyText(
                              text: 'USDT',
                              size: 16,
                              weight: FontWeight.w500,
                              color: kAppGreyColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                _buildClaimButton(context, commissionBalance, canClaim, hasPendingClaim, isLoading, minimumWithdrawal),
              ],
            ),
          ),
          // const SizedBox(height: 10),
          // Stats cards
          Row(
            children: [
              Flexible(
                child: _buildStatCard(
                  title: context.t.referral.invite_friends,
                  value: widget.referredUsersCount.toString(),
                  statTextSize: 9,
                  isLoading: false,
                ),
              ),
              const SizedBox(width: 16),
              Flexible(
                child: _buildStatCard(
                  title: 'Processing (USDT)',
                  value: pendingAmount.toStringAsFixed(2),
                  statTextSize: 9,
                  isLoading: isLoading,
                ),
              ),
              const SizedBox(width: 16),
              Flexible(
                child: _buildStatCard(
                  title: 'Settled (USDT)',
                  value: totalCommissionClaimed.toStringAsFixed(2),
                  statTextSize: 9,
                  isLoading: isLoading,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClaimButton(BuildContext context, double commissionBalance, bool canClaim, bool hasPendingClaim, bool isLoading, double minimumWithdrawal) {
    // Determine the message to show when claim is not available
    String getClaimMessage() {
      // Check for pending claim first
      if (hasPendingClaim) {
        return 'You have a pending withdrawal request. Please wait for it to be processed before making a new claim.';
      }
      
      if (commissionBalance < minimumWithdrawal && minimumWithdrawal > 0) {
        final remaining = minimumWithdrawal - commissionBalance;
        return 'You need ${remaining.toStringAsFixed(2)} more USDT to claim. Minimum withdrawal is ${minimumWithdrawal.toStringAsFixed(0)} USDT.';
      }
      if (minimumWithdrawal > 0) {
        return 'Minimum withdrawal amount is ${minimumWithdrawal.toStringAsFixed(0)} USDT. Keep earning to reach the threshold!';
      }
      return 'Commission will be available for claim soon.';
    }

    return Tooltip(
      message: hasPendingClaim
          ? 'You have a pending withdrawal request'
          : !canClaim && commissionBalance > 0 
              ? getClaimMessage()
              : canClaim && commissionBalance > 0
                  ? 'Tap to claim ${commissionBalance.toStringAsFixed(2)} USDT'
                  : 'No commission available to claim',
      child: Stack(
        children: [
          Container(
            // height: 50,
            decoration: BoxDecoration(
              color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          LiquidGlassLayer(
            settings: const LiquidGlassSettings(
              thickness: 20,
              blur: 10,
              visibility: 2,
              saturation: 1,
              glassColor: Colors.transparent,
            ),
            child: LiquidGlass(
              shape: LiquidRoundedSuperellipse(borderRadius: 25),
              child: Container(
                height: 25,
                decoration: BoxDecoration(
                  color: const Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: ElevatedButton(
                  onPressed: isLoading || hasPendingClaim || !canClaim || commissionBalance <= 0
                      ? () {
                          // Show helpful message when button is disabled
                          if (hasPendingClaim) {
                            CustomSnackBar.showInfo(
                              context,
                              message: getClaimMessage(),
                            );
                          } else if (!canClaim && commissionBalance > 0) {
                            CustomSnackBar.showInfo(
                              context,
                              message: getClaimMessage(),
                            );
                          } else if (commissionBalance <= 0) {
                            CustomSnackBar.showInfo(
                              context,
                              message: 'You don\'t have any commission available to claim yet. Start referring friends to earn!',
                            );
                          }
                        }
                      : () async {
                          // Call claim API with commissionBalance amount
                          final success = await ref
                              .read(commissionProvider.notifier)
                              .claimCommission(commissionBalance);
                          
                          if (success && context.mounted) {
                            // Get the success message from the state
                            final commissionState = ref.read(commissionProvider);
                            final message = commissionState.successMessage ?? 
                                'Congratulations! ${commissionBalance.toStringAsFixed(2)} USDT has been claimed successfully.';
                            
                            CustomSnackBar.showSuccess(
                              context,
                              message: message,
                            );
                          } else if (context.mounted) {
                            final error = ref.read(commissionProvider).error;
                            CustomSnackBar.showError(
                              context,
                              message: error ?? 'Unable to claim commission at this time. Please try again later.',
                            );
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: isLoading
                      ? SizedBox(
                          width: 12,
                          height: 12,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CommonImageView(
                              svgPath: Assets.claimIcon,
                              svgColor: !hasPendingClaim && canClaim && commissionBalance > 0
                                  ? kWhiteColor
                                  : kAppGreyColor,
                              height: 12,
                              width: 15,
                            ),
                            SizedBox(width: 5),
                            MyText(
                              text: context.t.referral.claim,
                              size: 10,
                              weight: FontWeight.w500,
                              color: !hasPendingClaim && canClaim && commissionBalance > 0
                                  ? Colors.white
                                  : kAppGreyColor,
                              fontFamily: "SFPRODISPLAY",
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required double statTextSize,
    bool isLoading = false,
  }) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 15,
            blur: 8,
            visibility: 1.5,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 10),
            child: Container(
              width: 100,
              decoration: BoxDecoration(
                color: const Color(0xff2C2C2E).withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10.0, 8.0, 10.0, 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: title,
                      size: statTextSize,
                      weight: FontWeight.w400,
                      color: kAppGreyColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    const SizedBox(height: 8),
                    isLoading
                        ? Shimmer.fromColors(
                            baseColor: kAppGreyColor.withValues(alpha: 0.3),
                            highlightColor: kAppGreyColor.withValues(alpha: 0.1),
                            child: Container(
                              height: statTextSize + 4,
                              width: 50,
                              decoration: BoxDecoration(
                                color: kAppGreyColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          )
                        : MyText(
                            text: value,
                            size: statTextSize + 2,
                            weight: FontWeight.w600,
                            color: kAppTextColor,
                            fontFamily: "SFPRODISPLAY",
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
