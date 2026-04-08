import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_details_screen.dart';
import 'package:blonix/view/screens/dashboard/deposit/deposit_history_screen.dart';
import 'package:blonix/view/screens/dashboard/deposit/widgets/select_network_widget.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectNetworkScreen extends StatefulWidget {
  final bool isDepositSelected;
  const SelectNetworkScreen({super.key, required this.isDepositSelected});

  @override
  State<SelectNetworkScreen> createState() => _SelectNetworkScreenState();
}

class _SelectNetworkScreenState extends State<SelectNetworkScreen> {
  int selectedIndex = 0; // Default first item selected

  final List<Map<String, dynamic>> networks = [
    {"name": "BNB Smart Chain (BEP20)", "arrival": "3m"},
    {
      "name": "Tron (TRC20)",
      "arrival": "5m",
      "trailingExtra": "Deposit Fee = 5 USDT",
    },
    // {"name": "Ethereum (ERC20)", "fee": "2.50 USDT", "arrival": "5m"},
  ];

  /// Fetches deposit address from [GET /crypto/wallet?network=…] (e.g. BSC, TRON).
  Future<void> _openWalletDepositNetwork(
    BuildContext ctx, {
    required String apiNetwork,
    required String networkLabel,
  }) async {
    showDialog(
      context: ctx,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) {
        if (ctx.mounted) Navigator.of(ctx).pop(); // dismiss loader
        if (mounted) {
          CustomSnackBar.showError(context, message: 'Please sign in again');
        }
        return;
      }
      final response =
          await WalletRepository().getWallet(token, network: apiNetwork);

      if (!mounted) return;
      Navigator.of(context).pop(); // dismiss loader

      if (response is! Map || response['success'] != true) {
        final msg = response is Map
            ? (response['message']?.toString() ??
                'Could not load deposit address')
            : 'Could not load deposit address';
        CustomSnackBar.showError(context, message: msg);
        return;
      }
      final walletData = response['data'] as Map<String, dynamic>?;
      final address = walletData?['address']?.toString() ?? '';
      if (address.isEmpty) {
        CustomSnackBar.showError(
          context,
          message: 'Could not load deposit address',
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DepositDetailsScreen(
            network: networkLabel,
            overrideAddress: address,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop(); // dismiss loader on error
        CustomSnackBar.showError(
          context,
          message: 'Failed to load wallet. Please try again.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(
          text: context.t.deposit.select_network,
          size: 15,
          weight: FontWeight.w500,
        ),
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
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: networks.length,
                itemBuilder: (context, index) {
                  final name = networks[index]["name"] as String? ?? '';
                  final isBnb = name == 'BNB Smart Chain (BEP20)';
                  final isTron = name == 'Tron (TRC20)';
                  final String? apiNetwork;
                  if (isBnb) {
                    apiNetwork = 'BSC';
                  } else if (isTron) {
                    apiNetwork = 'TRON';
                  } else {
                    apiNetwork = null;
                  }
                  return SelectNetworkWidget(
                    name: name,
                    arrival: networks[index]["arrival"] as String? ?? '',
                    trailingExtra:
                        networks[index]["trailingExtra"] as String?,
                    isSelected: selectedIndex == index,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    isDepositSelected: widget.isDepositSelected,
                    customTap: (apiNetwork != null && widget.isDepositSelected)
                        ? () => _openWalletDepositNetwork(
                              context,
                              apiNetwork: apiNetwork!,
                              networkLabel: name,
                            )
                        : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
