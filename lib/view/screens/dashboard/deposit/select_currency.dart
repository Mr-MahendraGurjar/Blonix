import 'package:blonix/models/currency_model.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/providers/exchange_rate_provider.dart';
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
  // Only USDT (crypto) is shown
  static final List<CurrencyModel> _currencyList = [
    CurrencyModel(
      currencyCode: 'USDT',
      currencySymbol: 'USDT',
      balance: '0.00', // Overridden with real wallet data
      usdValue: '≈ 0.00 USD',
      icon: Assets.currencyCryptocurrencyColorUsdt,
      comingSoon: false,
    ),
  ];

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
            const SizedBox(height: 18),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Consumer(
      builder: (context, ref, _) {
        final walletState = ref.watch(walletProvider);
        final exchangeRateState = ref.watch(exchangeRateProvider);

        final usdtBalance = walletState.mainBalance;
        final usdtAmount = double.tryParse(usdtBalance) ?? 0.0;
        final usdEquivalent = usdtAmount * exchangeRateState.usdtToUsd;
        final usdtUsdValue = '≈ \$${usdEquivalent.toStringAsFixed(2)} USD';

        final currency = _currencyList[0];
        return ListView(
          padding: const EdgeInsets.only(bottom: 20,top: 20),
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: CurrencyGlassCard(
                currencyCode: currency.currencyCode,
                currencySymbol: currency.currencySymbol,
                balance: usdtBalance,
                usdValue: usdtUsdValue,
                icon: currency.icon,
                isDepositSelected: widget.isDepositSelected,
                comingSoon: currency.comingSoon,
              ),
            ),
          ],
        );
      },
    );
  }
}
