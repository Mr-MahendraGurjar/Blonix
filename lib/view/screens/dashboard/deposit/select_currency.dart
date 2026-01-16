import 'package:blonix/models/currency_model.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/providers/exchange_rate_provider.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/custom_tab.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/local_currency.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../generated/assets.dart';
import '../../../widgets/common_image.dart';
import 'widgets/currency_widget.dart';
import '../../../../i18n/strings.g.dart';

class SelectCurrency extends ConsumerStatefulWidget {
  final bool isDepositSelected;
  const SelectCurrency({super.key, required this.isDepositSelected});

  @override
  ConsumerState<SelectCurrency> createState() => _SelectCurrencyState();
}

class _SelectCurrencyState extends ConsumerState<SelectCurrency> {
  int _selectedTabIndex = 0; // 0: All, 1: Crypto, 2: Local Currency

  // Crypto currencies list (USD removed, USDT will use real wallet data)
  List<CurrencyModel> get _currencyList => [
    CurrencyModel(
      currencyCode: 'USDT',
      currencySymbol: 'USDT',
      balance: '0.00', // Will be overridden with real wallet data
      usdValue: '≈ 0.00 USD', // Will be overridden with real wallet data
      icon: Assets.currencyCryptocurrencyColorUsdt,
      comingSoon: false, // USDT is available
    ),
    CurrencyModel(
      currencyCode: 'USDC',
      currencySymbol: 'USDC',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorUsdc,
      comingSoon: true, // Coming soon
    ),
    CurrencyModel(
      currencyCode: 'BTC',
      currencySymbol: 'Bitcoin',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorBtc,
      comingSoon: true, // Coming soon
    ),
    CurrencyModel(
      currencyCode: 'ETH',
      currencySymbol: 'Ethereum',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorEth,
      comingSoon: true, // Coming soon
    ),
    CurrencyModel(
      currencyCode: 'SOL',
      currencySymbol: 'Solana',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyTokenBrandedSolana,
      comingSoon: true, // Coming soon
    ),
    CurrencyModel(
      currencyCode: 'TON',
      currencySymbol: 'TON',
      balance: '0.00',
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyTokenBrandedTon,
      comingSoon: true, // Coming soon
    ),
  ];

  // Local currency list (you can move this to a separate model if needed)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppbar(
        title: context.t.dashboard.deposit.select_currency.title,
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
                tabs: [
                  context.t.dashboard.deposit.select_currency.tabs.all,
                  context.t.dashboard.deposit.select_currency.tabs.crypto,
                  context.t.dashboard.deposit.select_currency.tabs.local,
                ],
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
      case 1: // Crypto
        return _buildCryptoCurrencies();
      case 2: // Local Currency
        return _buildLocalCurrencies([
          {
            'currencyCode': 'GBP',
            'description': context
                .t
                .dashboard
                .deposit
                .select_currency
                .local_desc
                .sort_code,
            'icon': Assets.imagesLocal,
          },
          {
            'currencyCode': 'EUR',
            'description':
                context.t.dashboard.deposit.select_currency.local_desc.iban,
            'icon': Assets.imagesLocalOne,
          },
        ]);
      default:
        return _buildAllCurrencies();
    }
  }

  // Show both Crypto and Local currencies for "All" tab
  Widget _buildAllCurrencies() {
    final walletState = ref.watch(walletProvider);
    final exchangeRateState = ref.watch(exchangeRateProvider);
    
    // Local currencies list
    final localCurrencyList = [
      {
        'currencyCode': 'GBP',
        'description': context
            .t
            .dashboard
            .deposit
            .select_currency
            .local_desc
            .sort_code,
        'icon': Assets.imagesLocal,
      },
      {
        'currencyCode': 'EUR',
        'description':
            context.t.dashboard.deposit.select_currency.local_desc.iban,
        'icon': Assets.imagesLocalOne,
      },
    ];
    
    return Column(
      children: [
        // Crypto currencies
        ListView.builder(
          itemCount: _currencyList.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, i) {
            final currency = _currencyList[i];
            
            // Use real wallet data for USDT
            String balance = currency.balance;
            String usdValue = currency.usdValue;
            
            if (currency.currencyCode == 'USDT') {
              balance = walletState.usdtBalance;
              final usdtAmount = double.tryParse(balance) ?? 0.0;
              final usdEquivalent = usdtAmount * exchangeRateState.usdtToUsd;
              usdValue = '≈ \$${usdEquivalent.toStringAsFixed(2)} USD';
            }
            
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: CurrencyGlassCard(
                currencyCode: currency.currencyCode,
                currencySymbol: currency.currencySymbol,
                balance: balance,
                usdValue: usdValue,
                icon: currency.icon,
                isDepositSelected: widget.isDepositSelected,
                comingSoon: currency.comingSoon,
              ),
            );
          },
        ),
        // Local currencies
        ListView.builder(
          itemCount: localCurrencyList.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, i) {
            final currency = localCurrencyList[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: LocalCurrencyCard(
                currencyCode: currency['currencyCode']!,
                icon: currency['icon']!,
                description: currency['description']!,
              ),
            );
          },
        ),
      ],
    );
  }

  // Show only Local currencies for "Local Currency" tab
  Widget _buildLocalCurrencies(List<Map<String, String>> localCurrencyList) {
    return ListView.builder(
      itemCount: localCurrencyList.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, i) {
        final currency = localCurrencyList[i];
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
    final walletState = ref.watch(walletProvider);
    final exchangeRateState = ref.watch(exchangeRateProvider);
    
    return ListView.builder(
      itemCount: _currencyList.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, i) {
        final currency = _currencyList[i];
        
        // Use real wallet data for USDT
        String balance = currency.balance;
        String usdValue = currency.usdValue;
        
        if (currency.currencyCode == 'USDT') {
          balance = walletState.usdtBalance;
          final usdtAmount = double.tryParse(balance) ?? 0.0;
          final usdEquivalent = usdtAmount * exchangeRateState.usdtToUsd;
          usdValue = '≈ \$${usdEquivalent.toStringAsFixed(2)} USD';
        }
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: CurrencyGlassCard(
            currencyCode: currency.currencyCode,
            currencySymbol: currency.currencySymbol,
            balance: balance,
            usdValue: usdValue,
            icon: currency.icon,
            isDepositSelected: widget.isDepositSelected,
            comingSoon: currency.comingSoon,
          ),
        );
      },
    );
  }
}
