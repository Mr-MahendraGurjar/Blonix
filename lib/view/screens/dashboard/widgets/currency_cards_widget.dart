import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/exchange_rate_provider.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

class CurrencyCardsWidget extends ConsumerWidget {
  const CurrencyCardsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletState = ref.watch(walletProvider);
    final exchangeRateState = ref.watch(exchangeRateProvider);

    if (walletState.isLoading || exchangeRateState.isLoading) {
      return _buildCurrencyCardsShimmer();
    }

    // Use mainBalance instead of usdt balance
    final mainBalance = walletState.mainBalance;
    final mainBalanceAmount = double.tryParse(mainBalance) ?? 0.0;

    // Calculate USD equivalent using real-time exchange rate
    final usdEquivalent = mainBalanceAmount * exchangeRateState.usdtToUsd;
    // final tronBalance = walletState.tronMainBalance;
    // final tronBalanceAmount = double.tryParse(tronBalance) ?? 0.0;
    // final tronUsdEquivalent = tronBalanceAmount * exchangeRateState.usdtToUsd;

    return Row(
      children: [
        Expanded(
          child: _buildCurrencyCard(
            currency: "USDT",
            amount: mainBalance,
            subtitle: "≈ \$${usdEquivalent.toStringAsFixed(2)} USD",
            icon: Assets.currencyCryptocurrencyColorUsdt,
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(child: SizedBox()),
      ],
    );
  }

  Widget _buildCurrencyCard({
    required String currency,
    required String amount,
    required String subtitle,
    required String icon,
    bool comingSoon = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kWhiteColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kWhiteColor.withValues(alpha: 0.1), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CommonImageView(svgPath: icon),
              SizedBox(width: 8),
              MyText(
                text: currency,
                size: 12,
                weight: FontWeight.w500,
                color: kAppGreyColor,
              ),
              if (comingSoon) ...[
                SizedBox(width: 6),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: kAppPrimaryColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: kAppPrimaryColor.withValues(alpha: 0.4),
                      width: 0.5,
                    ),
                  ),
                  child: MyText(
                    text: "Coming Soon",
                    size: 8,
                    weight: FontWeight.w600,
                    color: kAppPrimaryColor,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 12),
          MyText(
            text: amount,
            size: 16,
            weight: FontWeight.w500,
            fontFamily: "SFPRODISPLAY",
          ),
          SizedBox(height: 4),
          MyText(
            text: subtitle,
            size: 12,
            weight: FontWeight.w400,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyCardsShimmer() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1C1C1E),
      highlightColor: const Color(0xFF2C2C2E),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(width: 24, height: 24, color: Colors.white),
                      SizedBox(width: 8),
                      Container(width: 40, height: 12, color: Colors.white),
                    ],
                  ),
                  SizedBox(height: 12),
                  Container(width: 80, height: 16, color: Colors.white),
                  SizedBox(height: 4),
                  Container(width: 100, height: 12, color: Colors.white),
                ],
              ),
            ),
          ),
          // SizedBox(width: 16),
          // Expanded(
          //   child: Container(
          //     padding: EdgeInsets.all(16),
          //     decoration: BoxDecoration(
          //       color: Colors.white,
          //       borderRadius: BorderRadius.circular(8),
          //     ),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         Row(
          //           children: [
          //             Container(width: 24, height: 24, color: Colors.white),
          //             SizedBox(width: 8),
          //             Container(width: 40, height: 12, color: Colors.white),
          //           ],
          //         ),
          //         SizedBox(height: 12),
          //         Container(width: 80, height: 16, color: Colors.white),
          //         SizedBox(height: 4),
          //         Container(width: 100, height: 12, color: Colors.white),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
