import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../generated/assets.dart';

class CurrencySelector extends StatefulWidget {
  final String currency;
  final bool isSelectable;
  final String? icon;
  final Function(String)? onCurrencyChanged;

  const CurrencySelector({
    super.key,
    required this.currency,
    this.isSelectable = false,
    this.icon,
    this.onCurrencyChanged,
  });

  @override
  State<CurrencySelector> createState() => _CurrencySelectorState();
}

class _CurrencySelectorState extends State<CurrencySelector> {
  late String selectedCurrency;
  late String? iconPath;

  @override
  void initState() {
    super.initState();
    selectedCurrency = widget.currency;
    iconPath = _getCurrencyIcon(widget.currency);
  }

  @override
  void didUpdateWidget(CurrencySelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currency != widget.currency) {
      selectedCurrency = widget.currency;
      iconPath = _getCurrencyIcon(widget.currency);
    }
  }

  String _getCurrencyIcon(String currency) {
    switch (currency) {
      case 'USDT':
        return Assets.currencyCryptocurrencyColorUsdt;
      case 'USDC':
        return Assets.currencyCryptocurrencyColorUsd;
      case 'BTC':
        return Assets.currencyCryptocurrencyColorBtc;
      case 'ETH':
        return Assets.currencyCryptocurrencyColorEth;
      default:
        return Assets.currencyCryptocurrencyColorUsd; // Default fallback
    }
  }


  @override
  Widget build(BuildContext context) {
    Widget selector = Stack(
      children: [
        Container(
          height: 50,
          width: 100,
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
              height: 50,
              width: 150,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xff2C2C2E).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CommonImageView(
                    svgPath: iconPath ?? Assets.currencyCryptocurrencyColorUsd,
                    height: 20,
                  ),
                  SizedBox(width: 10),
                  MyText(
                    text: selectedCurrency,
                    size: 16,
                    weight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    // Disabled bottom sheet - currency selector is now non-interactive
    // if (widget.isSelectable) {
    //   selector = GestureDetector(onTap: _showCurrencyPicker, child: selector);
    // }

    return selector;
  }
}
