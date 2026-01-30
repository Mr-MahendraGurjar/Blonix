import 'dart:io';
import 'dart:ui' as ui;
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrShareScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final String tokenSymbol;
  final String qrImagePath;
  final String? qrData; // Dynamic QR data
  final GlobalKey _qrKey = GlobalKey();

  QrShareScreen({
    super.key,
    String? title,
    String? subtitle,
    this.amount = '\$1,250',
    this.tokenSymbol = 'USDT',
    this.qrImagePath = Assets.imagesQrCode,
    this.qrData,
  }) : title = title ?? t.send.qr_default_title,
       subtitle = subtitle ?? t.send.qr_default_subtitle;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Container(
            width: size.width,
            height: size.height,
            color: Colors.black.withOpacity(0.85),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 80.0),
              child: RepaintBoundary(key: _qrKey, child: _buildQrCard(context)),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildSharePanel(context),
          ),
        ],
      ),
    );
  }

  Widget _buildQrCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      decoration: BoxDecoration(
        color: const Color(0xFF101010),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.7),
            offset: const Offset(0, 12),
            blurRadius: 32,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 35),
          CommonImageView(imagePath: Assets.imagesAppName, height: 30),
          const SizedBox(height: 20),
          MyText(
            text: subtitle,
            size: 18,
            weight: FontWeight.w400,
            color: kWhiteColor.withOpacity(0.7),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          // ClipRRect(
          //   borderRadius: BorderRadius.circular(16),
          //   child: qrData != null
          //       ? Container(
          //           padding: const EdgeInsets.all(16),
          //           decoration: BoxDecoration(
          //             color: Colors.black,
          //             borderRadius: BorderRadius.circular(16),
          //           ),
          //           child: QrImageView(
          //             data: qrData!,
          //             version: QrVersions.auto,
          //             size: 218,
          //             backgroundColor: Colors.black,
          //             eyeStyle: const QrEyeStyle(
          //               eyeShape: QrEyeShape.square,
          //               color: kWhiteColor,
          //             ),
          //             dataModuleStyle: const QrDataModuleStyle(
          //               dataModuleShape: QrDataModuleShape.square,
          //               color: kWhiteColor,
          //             ),
          //           ),
          //         )
          //       : CommonImageView(
          //           imagePath: qrImagePath,
          //           width: 250,
          //           height: 250,
          //           fit: BoxFit.cover,
          //         ),
          // ),
          // QR Code with Center Icon
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: QrImageView(
                  data: qrData!,
                  version: QrVersions.auto,
                  size: 250.0,
                  backgroundColor: Colors.black,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: kWhiteColor,
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: kWhiteColor,
                  ),
                ),
              ),

              // Center Icon Overlay (only show if email is valid and not loading)
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  // color: Color(0xFF00D9C8), // Turquoise color
                  shape: BoxShape.circle,
                ),
                child: CommonImageView(
                  svgPath: Assets.currencyCryptocurrencyColorUsdt,
                  height: 35,
                  width: 35,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyText(
                text: "\$ ",
                size: 30,
                weight: FontWeight.w500,
                color: kWhiteColor,
              ),
              MyText(
                text: amount,
                size: 30,
                weight: FontWeight.w500,
                color: kWhiteColor,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CommonImageView(
                  svgPath: Assets.currencyCryptocurrencyColorUsdt,
                  width: 18,
                  height: 18,
                ),
                const SizedBox(width: 8),
                MyText(
                  text: tokenSymbol,
                  size: 12,
                  weight: FontWeight.w500,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSharePanel(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 26),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MyText(
            text: t.common.share,
            size: 16,
            weight: FontWeight.w500,
            color: kWhiteColor,
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shareButton(context, Assets.saveIcon, t.send.share_labels.save),
              _shareButton(context, Assets.xIcon, t.send.share_labels.x),
              _shareButton(
                context,
                Assets.telegramIcon,
                t.send.share_labels.telegram,
              ),
              _shareButton(
                context,
                Assets.whatsAppIcon,
                t.send.share_labels.whatsapp,
              ),
              _shareButton(context, Assets.moreIcon, t.send.share_labels.more),
            ],
          ),
        ],
      ),
    );
  }

  Widget _shareButton(BuildContext context, String svgPath, String label) {
    return InkWell(
      onTap: () => _handleShareAction(context, label),
      borderRadius: BorderRadius.circular(28),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kLightBlockColor,
            ),
            child: Center(
              child: CommonImageView(
                svgPath: svgPath,
                fit: BoxFit.contain,
                width: 40,
                height: 40,
              ),
            ),
          ),
          const SizedBox(height: 6),
          MyText(
            text: label,
            size: 12,
            color: kAppGreyColor,
            fontFamily: "SFPRODISPLAY",
            weight: FontWeight.w400,
          ),
        ],
      ),
    );
  }

  Future<void> _handleShareAction(BuildContext context, String action) async {
    try {
      final saveLabel = t.send.share_labels.save;
      final xLabel = t.send.share_labels.x;
      final telegramLabel = t.send.share_labels.telegram;
      final whatsappLabel = t.send.share_labels.whatsapp;
      final moreLabel = t.send.share_labels.more;

      if (action == saveLabel) {
        await _saveToGallery(context);
      } else if (action == xLabel) {
        await _shareToTwitter(context);
      } else if (action == telegramLabel) {
        await _shareToTelegram(context);
      } else if (action == whatsappLabel) {
        await _shareToWhatsApp(context);
      } else if (action == moreLabel) {
        await _shareMore(context);
      }
    } catch (e) {
      _showErrorSnackbar(context, '${t.common.error_prefix}: ${e.toString()}');
    }
  }

  Future<void> _saveToGallery(BuildContext context) async {
    try {
      // Request storage permission
      if (Platform.isAndroid) {
        final status = await Permission.storage.request();
        if (status.isDenied) {
          _showErrorSnackbar(context, 'Storage permission is required');
          return;
        }
      } else if (Platform.isIOS) {
        final status = await Permission.photos.request();
        if (status.isDenied) {
          _showErrorSnackbar(context, 'Photos permission is required');
          return;
        }
      }

      // Capture the QR card as image
      final boundary =
          _qrKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) {
        _showErrorSnackbar(context, 'Could not capture QR code');
        return;
      }

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();

      // Save to gallery
      final result = await ImageGallerySaverPlus.saveImage(
        pngBytes,
        quality: 100,
        name: 'blonix_qr_${DateTime.now().millisecondsSinceEpoch}',
      );

      if (result['isSuccess']) {
        _showSuccessSnackbar(context, t.common.image_saved_to_gallery);
      } else {
        _showErrorSnackbar(context, t.common.failed_to_save_image);
      }
    } catch (e) {
      _showErrorSnackbar(
        context,
        '${t.common.error_prefix} saving image: ${e.toString()}',
      );
    }
  }

  Future<File> _captureAndSaveQrCode() async {
    final boundary =
        _qrKey.currentContext?.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final pngBytes = byteData!.buffer.asUint8List();

    final tempDir = await getTemporaryDirectory();
    final file = File(
      '${tempDir.path}/blonix_qr_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(pngBytes);
    return file;
  }

  Future<void> _shareToTwitter(BuildContext context) async {
    try {
      final file = await _captureAndSaveQrCode();
      final text = t.send.pay_me_via_blonix
          .replaceAll('{amount}', amount)
          .replaceAll('{tokenSymbol}', tokenSymbol);

      // Try to open Twitter app first, then fallback to web
      final twitterUrl = 'twitter://post?message=${Uri.encodeComponent(text)}';
      final webUrl =
          'https://twitter.com/intent/tweet?text=${Uri.encodeComponent(text)}';

      if (await canLaunchUrl(Uri.parse(twitterUrl))) {
        await launchUrl(Uri.parse(twitterUrl));
      } else if (await canLaunchUrl(Uri.parse(webUrl))) {
        await launchUrl(
          Uri.parse(webUrl),
          mode: LaunchMode.externalApplication,
        );
      } else {
        // Fallback to share sheet with image
        await Share.shareXFiles([XFile(file.path)], text: text);
      }
    } catch (e) {
      _showErrorSnackbar(context, 'Could not share to X');
    }
  }

  Future<void> _shareToTelegram(BuildContext context) async {
    try {
      final file = await _captureAndSaveQrCode();
      final text = t.send.pay_me_via_blonix
          .replaceAll('{amount}', amount)
          .replaceAll('{tokenSymbol}', tokenSymbol);

      // Try to open Telegram app
      final telegramUrl = 'tg://msg?text=${Uri.encodeComponent(text)}';

      if (await canLaunchUrl(Uri.parse(telegramUrl))) {
        await launchUrl(Uri.parse(telegramUrl));
        // Note: Telegram URL scheme doesn't support images directly
        // So we'll use the share sheet as fallback
      } else {
        await Share.shareXFiles([XFile(file.path)], text: text);
      }
    } catch (e) {
      _showErrorSnackbar(context, 'Could not share to Telegram');
    }
  }

  Future<void> _shareToWhatsApp(BuildContext context) async {
    try {
      final file = await _captureAndSaveQrCode();
      final text = t.send.pay_me_via_blonix
          .replaceAll('{amount}', amount)
          .replaceAll('{tokenSymbol}', tokenSymbol);

      // Try to open WhatsApp
      final whatsappUrl = 'whatsapp://send?text=${Uri.encodeComponent(text)}';

      if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
        await launchUrl(Uri.parse(whatsappUrl));
        // Note: WhatsApp URL scheme doesn't support images directly
        // So we'll use share sheet as fallback
      } else {
        await Share.shareXFiles([XFile(file.path)], text: text);
      }
    } catch (e) {
      _showErrorSnackbar(context, 'Could not share to WhatsApp');
    }
  }

  Future<void> _shareMore(BuildContext context) async {
    try {
      final file = await _captureAndSaveQrCode();
      final text = t.send.pay_me_via_blonix
          .replaceAll('{amount}', amount)
          .replaceAll('{tokenSymbol}', tokenSymbol);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: text,
        subject: t.send.payment_qr_code_subject,
      );
    } catch (e) {
      _showErrorSnackbar(context, 'Could not open share sheet');
    }
  }

  void _showSuccessSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
