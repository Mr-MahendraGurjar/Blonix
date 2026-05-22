import 'dart:io';
import 'dart:ui' as ui;
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrShareScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final String tokenSymbol;
  final String qrImagePath;
  final String? qrData; // Dynamic QR data
  final GlobalKey _qrKey = GlobalKey();
  static const MethodChannel _shareChannel = MethodChannel('blonix/share');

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
      body: Container(
        width: size.width,
        height: size.height,
        color: Colors.black.withValues(alpha: 0.85),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                  child: Center(
                    child: RepaintBoundary(
                      key: _qrKey,
                      child: _buildQrCard(context),
                    ),
                  ),
                ),
              ),
              _buildSharePanel(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQrCard(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardWidth = (size.width - 48).clamp(280.0, 380.0).toDouble();
    final compactHeight = size.height < 760;
    final qrSize = compactHeight ? 220.0 : 250.0;
    final hasAmount = amount.trim().isNotEmpty && amount.trim() != '0';

    return Container(
      width: cardWidth,
      padding: EdgeInsets.fromLTRB(
        20,
        compactHeight ? 20 : 24,
        20,
        compactHeight ? 22 : 28,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF101010),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.7),
            offset: const Offset(0, 12),
            blurRadius: 32,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: compactHeight ? 18 : 35),
          CommonImageView(imagePath: Assets.imagesAppName, height: 30),
          const SizedBox(height: 20),
          MyText(
            text: subtitle,
            size: 18,
            weight: FontWeight.w400,
            color: kWhiteColor.withValues(alpha: 0.7),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          // QR Code with Center Icon
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: QrImageView(
                  data: qrData!,
                  version: QrVersions.auto,
                  size: qrSize,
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
              // Container(
              //   width: 60,
              //   height: 60,
              //   decoration: BoxDecoration(
              //     // color: Color(0xFF00D9C8), // Turquoise color
              //     shape: BoxShape.circle,
              //   ),
              //   child: CommonImageView(
              //     svgPath: Assets.currencyCryptocurrencyColorUsdt,
              //     height: 35,
              //     width: 35,
              //   ),
              // ),
            ],
          ),
          if (hasAmount) ...[
            const SizedBox(height: 24),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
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
            ),
          ],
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
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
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
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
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
    return SizedBox(
      width: 66,
      child: InkWell(
        onTap: () => _handleShareAction(context, label),
        borderRadius: BorderRadius.circular(32),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kLightBlockColor,
                ),
                child: Center(
                  child: CommonImageView(
                    svgPath: svgPath,
                    fit: BoxFit.contain,
                    width: 28,
                    height: 28,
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
                maxLines: 1,
                textOverflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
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
        await _shareCapturedQrToPackages(context, 'Could not open X', const [
          'com.twitter.android',
          'com.x.android',
        ]);
      } else if (action == telegramLabel) {
        await _shareCapturedQrToPackages(
          context,
          'Could not open Telegram',
          const [
            'org.telegram.messenger',
            'org.telegram.messenger.web',
            'org.thunderdog.challegram',
          ],
        );
      } else if (action == whatsappLabel) {
        await _shareCapturedQrToPackages(
          context,
          'Could not open WhatsApp',
          const ['com.whatsapp', 'com.whatsapp.w4b'],
        );
      } else if (action == moreLabel) {
        await _shareCapturedQr(context, 'Could not open share sheet');
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackbar(
          context,
          '${t.common.error_prefix}: ${e.toString()}',
        );
      }
    }
  }

  Future<void> _saveToGallery(BuildContext context) async {
    try {
      // Request storage permission
      if (Platform.isAndroid) {
        final status = await Permission.storage.request();
        if (!context.mounted) return;
        if (status.isDenied) {
          _showErrorSnackbar(context, 'Storage permission is required');
          return;
        }
      } else if (Platform.isIOS) {
        final status = await Permission.photos.request();
        if (!context.mounted) return;
        if (status.isDenied) {
          _showErrorSnackbar(context, 'Photos permission is required');
          return;
        }
      }

      final pngBytes = await _captureQrCardBytes();
      if (!context.mounted) return;

      // Save to gallery
      final result = await ImageGallerySaverPlus.saveImage(
        pngBytes,
        quality: 100,
        name: 'blonix_qr_${DateTime.now().millisecondsSinceEpoch}',
      );
      if (!context.mounted) return;

      if (result['isSuccess']) {
        _showSuccessSnackbar(context, t.common.image_saved_to_gallery);
      } else {
        _showErrorSnackbar(context, t.common.failed_to_save_image);
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackbar(
          context,
          '${t.common.error_prefix} saving image: ${e.toString()}',
        );
      }
    }
  }

  Future<Uint8List> _captureQrCardBytes() async {
    final boundary =
        _qrKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) {
      throw StateError('Could not capture QR code');
    }

    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) {
      throw StateError('Could not render QR code image');
    }
    return byteData.buffer.asUint8List();
  }

  Future<File> _captureAndSaveQrCode() async {
    final pngBytes = await _captureQrCardBytes();
    final tempDir = await getTemporaryDirectory();
    final file = File(
      '${tempDir.path}/blonix_qr_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(pngBytes, flush: true);
    return file;
  }

  Future<void> _shareCapturedQr(
    BuildContext context,
    String errorMessage,
  ) async {
    try {
      final file = await _captureAndSaveQrCode();
      if (!context.mounted) return;

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'image/png')],
          text: _shareText,
          subject: t.send.payment_qr_code_subject,
          fileNameOverrides: ['blonix_qr.png'],
        ),
      );
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackbar(context, errorMessage);
      }
    }
  }

  Future<void> _shareCapturedQrToPackages(
    BuildContext context,
    String errorMessage,
    List<String> packageNames,
  ) async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      await _shareCapturedQr(context, errorMessage);
      return;
    }

    try {
      final file = await _captureAndSaveQrCode();
      if (!context.mounted) return;

      final opened = await _shareChannel
          .invokeMethod<bool>('shareImageToPackages', {
            'filePath': file.path,
            'text': _shareText,
            'subject': t.send.payment_qr_code_subject,
            'packages': packageNames,
          });

      if (opened != true && context.mounted) {
        _showErrorSnackbar(context, errorMessage);
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorSnackbar(context, errorMessage);
      }
    }
  }

  String get _shareText {
    if (!_hasShareAmount) {
      return t.send.qr_default_subtitle;
    }

    return t.send.pay_me_via_blonix
        .replaceAll('{amount}', _shareAmount)
        .replaceAll('{tokenSymbol}', tokenSymbol);
  }

  bool get _hasShareAmount {
    final normalized = _shareAmount.replaceAll(',', '');
    final parsed = double.tryParse(normalized);
    if (parsed != null) {
      return parsed > 0;
    }

    return _shareAmount.isNotEmpty && _shareAmount != '0';
  }

  String get _shareAmount {
    return amount.trim().replaceFirst(RegExp(r'^\$+\s*'), '');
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
