import 'package:blonix/models/currency_model.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/custom_tab.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/local_currency.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/common_image.dart';
import 'widgets/currency_widget.dart';

class SelectCurrency extends StatefulWidget {
  const SelectCurrency({super.key});

  @override
  State<SelectCurrency> createState() => _SelectCurrencyState();
}

class _SelectCurrencyState extends State<SelectCurrency> {
  int _selectedTabIndex = 0; // 0: All, 1: Local Currency, 2: Crypto

  final List<CurrencyModel> _currencyList = [
    CurrencyModel(
      currencyCode: 'USD',
      currencySymbol: 'USD®',
      balance: '1.33',
      usdValue: '≈ 5.00 USD',
      icon: Assets.currencyCryptocurrencyColorUsd,
    ),
    CurrencyModel(
      currencyCode: 'USDT',
      currencySymbol: 'USDT',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorUsdt,
    ),
    CurrencyModel(
      currencyCode: 'USDC',
      currencySymbol: 'USDC',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorUsdc,
    ),
    CurrencyModel(
      currencyCode: 'BTC',
      currencySymbol: 'Bitcoin',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorBtc,
    ),
    CurrencyModel(
      currencyCode: 'ETH',
      currencySymbol: 'Ethereum',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorEth,
    ),
    CurrencyModel(
      currencyCode: 'SOL',
      currencySymbol: 'Solana',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyTokenBrandedSolana,
    ),
    CurrencyModel(
      currencyCode: 'TON',
      currencySymbol: 'TON',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyTokenBrandedTon,
    ),
  ];

  // Local currency list (you can move this to a separate model if needed)
  final List<Map<String, String>> _localCurrencyList = [
    {
      'currencyCode': 'GBP',
      'description': 'Sort Code and Account Number',
      'icon': Assets.imagesLocal,
    },
    {
      'currencyCode': 'EUR',
      'description': 'IBAN and Swift/BIC',
      'icon': Assets.imagesLocalOne,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: "Select Currency",
        context: context,
        actions: [
          IconButton(
            onPressed: () {},
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          children: [
            SizedBox(height: 18),

            // Segmented Control
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 42.0),
              child: LiquidGlassSegmentedControl(
                tabs: ['All', 'Local Currency', 'Crypto'],
                height: 45,
                borderRadius: 28,
                onTabChanged: (index) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                },
              ),
            ),

            SizedBox(height: 25),

            // Content based on selected tab
            Expanded(child: SingleChildScrollView(child: _buildContent())),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedTabIndex) {
      case 0: // All
        return _buildAllCurrencies();
      case 1: // Local Currency
        return _buildLocalCurrencies();
      case 2: // Crypto
        return _buildCryptoCurrencies();
      default:
        return _buildAllCurrencies();
    }
  }

  // Show both Crypto and Local currencies for "All" tab
  Widget _buildAllCurrencies() {
    return Column(
      children: [
        // Crypto currencies
        ListView.builder(
          itemCount: _currencyList.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, i) {
            final currency = _currencyList[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: CurrencyGlassCard(
                currencyCode: currency.currencyCode,
                currencySymbol: currency.currencySymbol,
                balance: currency.balance,
                usdValue: currency.usdValue,
                icon: currency.icon,
              ),
            );
          },
        ),
      ],
    );
  }

  // Show only Local currencies for "Local Currency" tab
  Widget _buildLocalCurrencies() {
    return ListView.builder(
      itemCount: _localCurrencyList.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, i) {
        final currency = _localCurrencyList[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: LocalCurrencyCard(
            currencyCode: currency['currencyCode']!,
            icon: currency['icon']!,
            description: currency['description']!,
          ),
        );
      },
    );
  }

  // Show only Crypto currencies for "Crypto" tab
  Widget _buildCryptoCurrencies() {
    return ListView.builder(
      itemCount: _currencyList.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, i) {
        final currency = _currencyList[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: CurrencyGlassCard(
            currencyCode: currency.currencyCode,
            currencySymbol: currency.currencySymbol,
            balance: currency.balance,
            usdValue: currency.usdValue,
            icon: currency.icon,
          ),
        );
      },
    );
  }
}
