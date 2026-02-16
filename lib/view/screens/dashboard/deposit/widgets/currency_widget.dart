import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_bottom_sheet.dart';
import 'package:blonix/view/screens/dashboard/withdraw/withdraw_screen.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/material.dart';

class CurrencyGlassCard extends StatelessWidget {
  final String currencyCode;
  final String currencySymbol;
  final String balance;
  final String usdValue;
  final String icon;
  final VoidCallback? onTap;
  final bool isDepositSelected;
  final bool comingSoon;

  const CurrencyGlassCard({
    super.key,
    required this.currencyCode,
    required this.currencySymbol,
    required this.balance,
    required this.usdValue,
    required this.icon,
    this.onTap,
    this.isDepositSelected = true,
    this.comingSoon = false,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: GestureDetector(
        onTap: comingSoon
            ? null
            : (onTap ??
                  () async {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => DepositBottomSheet(),
                    //   ),
                    // );
                    if (isDepositSelected) {
                      await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        barrierColor: Colors.black.withValues(alpha: 0.5),
                        builder: (context) => DepositBottomSheet(),
                      );
                    } else {
                      // Navigate to withdraw screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              WithdrawScreen(currencyCode: currencyCode, currencySymbol: currencySymbol),
                        ),
                      );
                    }
                  }),
        child: Container(
          height: 60,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff2A2A2A).withValues(alpha: 0.3), Color(0xff1A1A1A).withValues(alpha: 0.3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              // Currency Icon
              CommonImageView(svgPath: icon, height: 24),

              SizedBox(width: 8),

              // Currency Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      currencyCode,
                      style: TextStyle(
                        color: kAppTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        // letterSpacing: 0.5,
                        fontFamily: "SFPRODISPLAY",
                        height: 0,
                      ),
                    ),
                    // SizedBox(height: 4),
                    Text(
                      currencySymbol,
                      style: TextStyle(color: kAppGreyColor, fontSize: 10, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),

              // Balance Info or Coming Soon Button
              comingSoon
                  ? Container(
                      height: 27,
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        border: Border.all(color: kWhiteColor.withValues(alpha: 0.1), width: 1.5),
                        color: kWhiteColor.withValues(alpha: 0.33),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Center(
                        child: Text(
                          context.t.dashboard.deposit.coming_soon,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          balance,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w500,
                            fontFamily: "SFPRODISPLAY",
                            height: 1.45,
                          ),
                        ),
                        // SizedBox(height: 6),
                        Text(
                          usdValue,
                          style: TextStyle(color: kAppGreyColor, fontSize: 10, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
