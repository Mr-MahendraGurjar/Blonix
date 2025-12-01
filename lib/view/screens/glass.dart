import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../generated/assets.dart';

class ScreenshotStyleDropdown extends StatefulWidget {
  const ScreenshotStyleDropdown({super.key});

  @override
  State<ScreenshotStyleDropdown> createState() => _ScreenshotStyleDropdownState();
}

class _ScreenshotStyleDropdownState extends State<ScreenshotStyleDropdown> {
  String selectedCurrency = 'USDT';

  void _showCurrencyPicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Material(
          color: kAppBGColor,
          child: Container(
            height: 300,
            decoration: BoxDecoration(
              color: kWhiteColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Select Currency',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: CupertinoColors.white,
                          ),
                        ),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          child: Text(
                            'Done',
                            style: TextStyle(color: CupertinoColors.activeBlue),
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      children: [
                        _buildCurrencyOption('USDT', '₮'),
                        _buildCurrencyOption('USDC', '\$'),
                        _buildCurrencyOption('BTC', '₿'),
                        _buildCurrencyOption('ETH', 'Ξ'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCurrencyOption(String code, String icon) {
    final isSelected = code == selectedCurrency;

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        setState(() => selectedCurrency = code);
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        color: isSelected ? Color(0xff2C2C2E) : Colors.transparent,
        child: Row(
          children: [
            CommonImageView(
              imagePath: Assets.imagesTesla,
              height: 20,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                code,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: CupertinoColors.white,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                CupertinoIcons.check_mark,
                color: Color(0xff26A17B),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: _showCurrencyPicker,
      child: Stack(
        children: [
          Container(
            height: 25,
            padding: EdgeInsets.symmetric(horizontal: 0),
            decoration: BoxDecoration(
              color: kAppTextColor.withValues(alpha: 0.01),
              borderRadius: BorderRadius.circular(32),
            ),
          ),

          // Liquid Glass Layer
          LiquidGlassLayer(
            settings: const LiquidGlassSettings(
              thickness: 30,
              lightAngle:2,
              lightIntensity:0.2,
              ambientStrength:0.3,
              blur: 20,
              visibility: 1,
              saturation: 0,
              glassColor: kAppBGColor,
            ),
            child: LiquidGlass(
              shape: LiquidRoundedSuperellipse(
                borderRadius: 30,
              ),
              child: Container(
                height: 25,
                padding: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: kAppTextColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(
                    color: kAppTextColor.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesTesla,
                      height: 12,
                    ),
                    SizedBox(width: 4),
                    Text(
                      selectedCurrency,
                      style: TextStyle(
                        color: CupertinoColors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                    SizedBox(width: 2),
                    Icon(
                      Icons.arrow_drop_down_outlined,
                      color: kAppTextColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}