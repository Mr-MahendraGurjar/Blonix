import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../i18n/strings.g.dart';

class BalanceSectionWidget extends ConsumerStatefulWidget {
  const BalanceSectionWidget({super.key});

  @override
  ConsumerState<BalanceSectionWidget> createState() => _BalanceSectionWidgetState();
}

class _BalanceSectionWidgetState extends ConsumerState<BalanceSectionWidget> {
  bool _isBalanceHidden = false;

  String _formatBalance(String balance) {
    final balanceValue = double.tryParse(balance) ?? 0.0;
    return balanceValue.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final walletState = ref.watch(walletProvider);
    final usdtBalance = walletState.usdtBalance;

    // Format the balance
    final formattedBalance = _formatBalance(usdtBalance);
    final parts = formattedBalance.split('.');
    final integerPart = parts.isNotEmpty ? parts[0] : '0';
    final decimalPart = parts.length > 1 ? parts[1] : '00';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            MyText(
              text: context.t.dashboard.total_balance,
              size: 13,
              weight: FontWeight.w600,
              color: kAppGreyColor,
              fontFamily: "SFPRODISPLAY",
              letterSpacing: 1,
            ),
            SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isBalanceHidden = !_isBalanceHidden;
                });
              },
              child: CommonImageView(svgPath: Assets.iconsHide),
            ),
          ],
        ),
        SizedBox(height: 12),
        walletState.isLoading
            ? Shimmer.fromColors(
                baseColor: kAppGreyColor.withOpacity(0.3),
                highlightColor: kAppGreyColor.withOpacity(0.1),
                child: Texts(
                  children: [
                    TextSpan(
                      text: "\$ ",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                    TextSpan(
                      text: "0.00",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: kAppTextColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                  ],
                ),
              )
            : _isBalanceHidden
                ? Texts(
                    children: [
                      TextSpan(
                        text: "\$ ",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: kAppGreyColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                      TextSpan(
                        text: "••••••",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: kAppTextColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                    ],
                  )
                : Texts(
                    children: [
                      TextSpan(
                        text: "\$ ",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: kAppGreyColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                      TextSpan(
                        text: "$integerPart.",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: kAppTextColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                      TextSpan(
                        text: decimalPart,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: kAppGreyColor,
                          fontFamily: "SFPRODISPLAY",
                        ),
                      ),
                    ],
                  ),
      ],
    );
  }
}
