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
import 'deposit_history_screen.dart';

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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DepositHistoryScreen(),
                ),
              );
            },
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

            // Content based on selected tab - Using ListView directly for better performance
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    // Pre-calculate local currency list to avoid rebuilding it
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

    // Calculate total items count
    int totalItems = 0;
    if (_selectedTabIndex == 0) {
      // All: Crypto + Local
      totalItems = _currencyList.length + localCurrencyList.length;
    } else if (_selectedTabIndex == 1) {
      // Crypto only
      totalItems = _currencyList.length;
    } else {
      // Local only
      totalItems = localCurrencyList.length;
    }

    return Consumer(
      builder: (context, ref, _) {
        // Only watch what's needed for USDT
        final walletState = ref.watch(walletProvider);
        final exchangeRateState = ref.watch(exchangeRateProvider);

        // Calculate USDT data once at the top level
        String usdtBalance = '0.00';
        String usdtUsdValue = '≈ 0.00 USD';
        
        for (var currency in _currencyList) {
          if (currency.currencyCode == 'USDT') {
            // Use mainBalance instead of usdt balance
            usdtBalance = walletState.mainBalance;
            final usdtAmount = double.tryParse(usdtBalance) ?? 0.0;
            final usdEquivalent = usdtAmount * exchangeRateState.usdtToUsd;
            usdtUsdValue = '≈ \$${usdEquivalent.toStringAsFixed(2)} USD';
            break;
          }
        }

        // Determine if items have fixed height based on tab
        double? itemHeight;
        if (_selectedTabIndex == 1) {
          // Crypto only: fixed 60px + 12px padding = 72px
          itemHeight = 72.0;
        } else if (_selectedTabIndex == 2) {
          // Local only: fixed 80px + 12px padding = 92px
          itemHeight = 92.0;
        }
        // Tab 0 (All) has mixed heights, so keep null

        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 20),
          itemCount: totalItems,
          itemExtent: itemHeight, // Use fixed height when possible for better performance
          // Performance optimizations for smooth scrolling
          cacheExtent: 200, // Limit cache to reduce off-screen rendering
          addAutomaticKeepAlives: false, // Don't keep off-screen items alive
          addRepaintBoundaries: true, // Add repaint boundaries automatically
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: _buildItemAtIndex(
                index,
                _selectedTabIndex,
                localCurrencyList,
                usdtBalance,
                usdtUsdValue,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildItemAtIndex(
    int index,
    int tabIndex,
    List<Map<String, String>> localCurrencyList,
    String usdtBalance,
    String usdtUsdValue,
  ) {
    if (tabIndex == 0) {
      // All tab: Show crypto first, then local
      if (index < _currencyList.length) {
        // Crypto currency
        final currency = _currencyList[index];
        String balance = currency.balance;
        String usdValue = currency.usdValue;
        
        if (currency.currencyCode == 'USDT') {
          balance = usdtBalance;
          usdValue = usdtUsdValue;
        }
        
        return CurrencyGlassCard(
          currencyCode: currency.currencyCode,
          currencySymbol: currency.currencySymbol,
          balance: balance,
          usdValue: usdValue,
          icon: currency.icon,
          isDepositSelected: widget.isDepositSelected,
          comingSoon: currency.comingSoon,
        );
      } else {
        // Local currency
        final localIndex = index - _currencyList.length;
        final currency = localCurrencyList[localIndex];
        return LocalCurrencyCard(
          currencyCode: currency['currencyCode']!,
          icon: currency['icon']!,
          description: currency['description']!,
        );
      }
    } else if (tabIndex == 1) {
      // Crypto tab only
      final currency = _currencyList[index];
      String balance = currency.balance;
      String usdValue = currency.usdValue;
      
      if (currency.currencyCode == 'USDT') {
        balance = usdtBalance;
        usdValue = usdtUsdValue;
      }
      
      return CurrencyGlassCard(
        currencyCode: currency.currencyCode,
        currencySymbol: currency.currencySymbol,
        balance: balance,
        usdValue: usdValue,
        icon: currency.icon,
        isDepositSelected: widget.isDepositSelected,
        comingSoon: currency.comingSoon,
      );
    } else {
      // Local currency tab only
      final currency = localCurrencyList[index];
      return LocalCurrencyCard(
        currencyCode: currency['currencyCode']!,
        icon: currency['icon']!,
        description: currency['description']!,
      );
    }
  }
}
