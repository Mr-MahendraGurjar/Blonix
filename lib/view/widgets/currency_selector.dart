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
                        _buildCurrencyOption(
                          'USDT',
                          Assets.currencyCryptocurrencyColorUsdt,
                        ),
                        _buildCurrencyOption(
                          'USDC',
                          Assets.currencyCryptocurrencyColorUsd,
                        ),
                        _buildCurrencyOption(
                          'BTC',
                          Assets.currencyCryptocurrencyColorBtc,
                        ),
                        _buildCurrencyOption(
                          'ETH',
                          Assets.currencyCryptocurrencyColorEth,
                        ),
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
        setState(() {
          selectedCurrency = code;
          iconPath = _getCurrencyIcon(code);
        });
        widget.onCurrencyChanged?.call(code);
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        color: isSelected ? Color(0xff2C2C2E) : Colors.transparent,
        child: Row(
          children: [
            CommonImageView(svgPath: icon, height: 20),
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
                  const Spacer(),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    if (widget.isSelectable) {
      selector = GestureDetector(onTap: _showCurrencyPicker, child: selector);
    }

    return selector;
  }
}
