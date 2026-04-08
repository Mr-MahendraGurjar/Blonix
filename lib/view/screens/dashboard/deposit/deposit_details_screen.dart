import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/providers/wallet_provider.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/note_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../widgets/qr_share_screen.dart';
import 'deposit_history_screen.dart';

class DepositDetailsScreen extends ConsumerStatefulWidget {
  final String network;
  /// When set (e.g. for Tron), this address is shown instead of fetching from wallet provider.
  final String? overrideAddress;

  const DepositDetailsScreen({
    super.key,
    required this.network,
    this.overrideAddress,
  });

  @override
  ConsumerState<DepositDetailsScreen> createState() => _DepositDetailsScreenState();
}

class _DepositDetailsScreenState extends ConsumerState<DepositDetailsScreen> {
  bool get _isTron => widget.network.toLowerCase().contains('tron') ||
      widget.network.toLowerCase().contains('trc20');

  String get _networkShortName => _isTron ? 'TRC20' : 'BSC';
  String get _networkIcon => _isTron ? Assets.chainIcon : Assets.binanceIcon;

  @override
  void initState() {
    super.initState();
    // Only fetch if no override address and wallet data is not already loaded
    if (widget.overrideAddress == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final walletState = ref.read(walletProvider);
        if (walletState.wallet == null && !walletState.isLoading) {
          ref.read(walletProvider.notifier).fetchWallet();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final walletState = ref.watch(walletProvider);
    final depositAddress =
        widget.overrideAddress ?? walletState.walletAddress;
    final isLoading = widget.overrideAddress == null && walletState.isLoading;

    return Scaffold(
      appBar: customAppbar(
        title: "Deposit",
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            NoteWidget(
              title: context.t.deposit.send_only_network.replaceAll('{network}', widget.network),
            ),
            const SizedBox(height: 20),
            // Network icon
            CommonImageView(
              svgPath: _networkIcon,
              height: 48,
            ),
            const SizedBox(height: 12),
            // QR Code Container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: isLoading
                  ? const SizedBox(
                      height: 200,
                      width: 200,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: kAppPrimaryColor,
                        ),
                      ),
                    )
                  : depositAddress.isEmpty
                      ? Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  color: kAppRedColor,
                                  size: 48,
                                ),
                                const SizedBox(height: 8),
                                MyText(
                                  text: walletState.error ?? 'Failed to load address',
                                  size: 12,
                                  color: kAppRedColor,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        )
                      : QrImageView(
                          data: depositAddress,
                          version: QrVersions.auto,
                          size: 200.0,
                          backgroundColor: Colors.white,
                        ),
            ),
            const SizedBox(height: 20),

            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: context.t.deposit.network,
                    size: 12,
                    color: kAppTextColor.withValues(alpha: 0.7),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MyText(
                          text: _networkShortName,
                          size: 14,
                          weight: FontWeight.w500,
                          color: kAppTextColor,
                        ),
                      ),
                      Icon(Icons.swap_horiz, color: kAppTextColor),
                    ],
                  ),
                  MyText(
                    text: widget.network,
                    size: 12,
                    color: kAppTextColor.withValues(alpha: 0.7),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kLightBlockColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: context.t.deposit.address,
                    size: 12,
                    color: kAppTextColor.withValues(alpha: 0.7),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: isLoading
                            ? const SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: kAppPrimaryColor,
                                ),
                              )
                            : MyText(
                                text: depositAddress.isEmpty
                                    ? (walletState.error ?? 'Address not available')
                                    : depositAddress,
                                size: 14,
                                weight: FontWeight.w500,
                                color: depositAddress.isEmpty
                                    ? kAppRedColor
                                    : kAppTextColor,
                              ),
                      ),
                      if (depositAddress.isNotEmpty)
                        IconButton(
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: depositAddress),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(context.t.deposit.address_copied),
                                backgroundColor: kAppPrimaryColor,
                              ),
                            );
                          },
                          icon: Icon(Icons.copy, color: Colors.white),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: MyText(
                    text: context.t.deposit.minimum_deposit,
                    size: 12,
                    weight: FontWeight.w400,
                    color: kAppTextColor,
                  ),
                ),
                Spacer(),
                MyText(
                  text: _isTron ? '50.00 USD' : '10.00 USD',
                  size: 14,
                  weight: FontWeight.w500,
                  color: kAppTextColor,
                ),
              ],
            ),

            const SizedBox(height: 40),
            Builder(
              builder: (context) {
                VoidCallback shareCallback = depositAddress.isEmpty
                    ? () {} // Disabled when address is not available
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QrShareScreen(
                              title: '',
                              subtitle: 'Scan with the BLONIX App to pay',
                              amount: '1,250',
                              tokenSymbol: widget.network,
                              qrImagePath: Assets.imagesQrCode,
                            ),
                          ),
                        );
                      };
                
                return MyButton.filled(
                  outlineColor: kWhiteColor,
                  backgroundColor: depositAddress.isEmpty
                      ? kWhiteColor.withValues(alpha: 0.5)
                      : kWhiteColor,
                  buttonText: context.t.deposit.share,
                  onTap: shareCallback,
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
