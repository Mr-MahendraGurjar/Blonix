import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/utils/payment_qr_parser.dart';
import 'package:blonix/view/screens/dashboard/deposit/select_currency.dart';
import 'package:blonix/view/screens/dashboard/send/qr_scanner_screen.dart';
import 'package:blonix/view/screens/dashboard/send/transfer_amount_screen.dart';
import 'package:blonix/view/screens/hub/widgets/coming_soon_dialog.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../i18n/strings.g.dart';
import '../earn/withdraw_bottom_sheet.dart';
import '../send/send_bottom_sheet.dart';

class ActionButtonsWidget extends ConsumerWidget {
  final Function(int)? onTabChange;

  const ActionButtonsWidget({super.key, this.onTabChange});

  Future<void> _scanPaymentQr(BuildContext context) async {
    final scannedCode = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );

    if (!context.mounted || scannedCode == null || scannedCode.isEmpty) {
      return;
    }

    final paymentQrData = parsePaymentQrData(scannedCode);
    if (paymentQrData == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TransferAmountScreen(
          toUniqueId: paymentQrData.email,
          recipientType: 'Email',
          initialAmount: paymentQrData.amount,
          initialCurrency: paymentQrData.currency,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton(
          context: context,
          icon: Assets.iconsAdd,
          label: context.t.buttons.deposit,
          color: kAppPrimaryColor,
          onTapped: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SelectCurrency(isDepositSelected: true),
              ),
            );
          },
        ),
        _buildActionButton(
          context: context,
          icon: Assets.iconsSend,
          label: context.t.buttons.send,
          color: Colors.grey[800]!,
          onTapped: () async {
            await showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.black,
              useRootNavigator: true,
              builder: (context) => SendBottomSheet(),
            );
          },
        ),
        _buildActionButton(
          context: context,
          icon: Assets.iconsScan,
          label: context.t.buttons.scan,
          color: Colors.grey[800]!,
          onTapped: () {
            _scanPaymentQr(context);
          },
        ),
        _buildActionButton(
          context: context,
          icon: Assets.iconsWith,
          label: context.t.buttons.withdraw,
          color: Colors.grey[800]!,
          onTapped: () async {
            await showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.black,
              useRootNavigator: true,
              builder: (context) => WithdrawBottomSheet(),
            );
          },
        ),
        _buildActionButton(
          context: context,
          icon: Assets.iconsMore,
          label: context.t.buttons.more,
          color: Colors.grey[800]!,
          onTapped: () {
            if (onTabChange != null) {
              onTabChange!(3);
            } else {
              ComingSoonDialog.show(context, context.t.buttons.more);
            }
          },
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String icon,
    required String label,
    required VoidCallback onTapped,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTapped,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
            decoration: BoxDecoration(
              color: color ?? kAppGreyColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [CommonImageView(svgPath: icon)],
            ),
          ),
          SizedBox(height: 8),
          MyText(
            text: label,
            size: 12,
            weight: FontWeight.w500,
            fontFamily: "SFPRODISPLAY",
          ),
        ],
      ),
    );
  }
}
