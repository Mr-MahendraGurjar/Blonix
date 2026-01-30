import 'dart:io';
import 'dart:ui' as ui;
import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import '../screens/refer_and_earn/referal_code_link_widget.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class CommonShareScreen extends StatefulWidget {
  final String? referralCode;
  final String? referralLink;
  final List<String>? imageAssets;
  final int currentPage;

  const CommonShareScreen({
    super.key,
    this.referralCode = '11230s',
    this.referralLink = 'https://blonix.app/link/11230s',
    this.imageAssets = const [
      Assets.shareImage,
      Assets.shareImage2,
      Assets.shareImage3,
    ],
    this.currentPage = 0,
  });

  @override
  State<CommonShareScreen> createState() => _CommonShareScreenState();
}

class _CommonShareScreenState extends State<CommonShareScreen> {
  late int _currentPage;
  final GlobalKey _shareCardKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _currentPage = widget.currentPage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: customAppbar(title: t.common.share, context: context),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            /// 🔳 Main Share Card
            RepaintBoundary(
              key: _shareCardKey,
              child: GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! > 0) {
                    setState(() {
                      if (_currentPage > 0) {
                        _currentPage--;
                      }
                    });
                  } else if (details.primaryVelocity! < 0) {
                    setState(() {
                      if (_currentPage <
                          (widget.imageAssets?.length ?? 1) - 1) {
                        _currentPage++;
                      }
                    });
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: kLightBlockColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CommonImageView(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.5,
                      imagePath:
                          widget.imageAssets?[_currentPage] ??
                          Assets.shareImage,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// ⏺ Page Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.imageAssets?.length ?? 1,
                (index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == _currentPage ? 18 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == _currentPage
                          ? kWhiteColor
                          : kAppGreyColor.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: ReferalCodeLinkWidget(
                title: 'Referral Code',
                value: widget.referralCode ?? 'i1230ts',
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: ReferalCodeLinkWidget(
                title: 'Referral Link',
                value: widget.referralLink ?? 'https://url.fk/i/en/i12dew3',
              ),
            ),

            const Spacer(),

            /// 📤 Share Buttons
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _shareButton(
                    context,
                    Assets.saveIcon,
                    t.send.share_labels.save,
                  ),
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
                  _shareButton(
                    context,
                    Assets.moreIcon,
                    t.send.share_labels.more,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔘 Share Icon Button
  Widget _shareButton(BuildContext context, String svgPath, String label) {
    return GestureDetector(
      onTap: () => _handleShareAction(context, label),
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
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        if (androidInfo.version.sdkInt <= 32) {
          final status = await Permission.storage.request();
          if (status.isDenied) {
            _showErrorSnackbar(context, 'Storage permission is required');
            return;
          }
        }
      } else if (Platform.isIOS) {
        final status = await Permission.photos.request();
        if (status.isDenied) {
          _showErrorSnackbar(context, 'Photos permission is required');
          return;
        }
      }

      // Capture the share card as image
      final boundary =
          _shareCardKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) {
        _showErrorSnackbar(context, 'Could not capture image');
        return;
      }

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();

      // Save to gallery
      final result = await ImageGallerySaverPlus.saveImage(
        pngBytes,
        quality: 100,
        name: 'blonix_share_${DateTime.now().millisecondsSinceEpoch}',
      );

      if (result['isSuccess']) {
        _showSuccessSnackbar(context, t.common.image_saved_to_gallery);
      } else {
        _showErrorSnackbar(context, t.common.failed_to_save_image);
      }
    } catch (e) {
      _showErrorSnackbar(
        context,
        '${t.common.error}: saving image: ${e.toString()}',
      );
    }
  }

  Future<File> _captureAndSaveImage() async {
    final boundary =
        _shareCardKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final pngBytes = byteData!.buffer.asUint8List();

    final tempDir = await getTemporaryDirectory();
    final file = File(
      '${tempDir.path}/blonix_share_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(pngBytes);
    return file;
  }

  Future<void> _shareToTwitter(BuildContext context) async {
    try {
      final file = await _captureAndSaveImage();
      final text =
          'Join BLONIX with my referral code: ${widget.referralCode}\n${widget.referralLink}';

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
      final file = await _captureAndSaveImage();
      final text =
          'Join BLONIX with my referral code: ${widget.referralCode}\n${widget.referralLink}';

      // Try to open Telegram app
      final telegramUrl = 'tg://msg?text=${Uri.encodeComponent(text)}';

      if (await canLaunchUrl(Uri.parse(telegramUrl))) {
        await launchUrl(Uri.parse(telegramUrl));
      } else {
        // Fallback to share sheet with image
        await Share.shareXFiles([XFile(file.path)], text: text);
      }
    } catch (e) {
      _showErrorSnackbar(context, 'Could not share to Telegram');
    }
  }

  Future<void> _shareToWhatsApp(BuildContext context) async {
    try {
      final file = await _captureAndSaveImage();
      final text =
          'Join BLONIX with my referral code: ${widget.referralCode}\n${widget.referralLink}';

      // Try to open WhatsApp
      final whatsappUrl = 'whatsapp://send?text=${Uri.encodeComponent(text)}';

      if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
        await launchUrl(Uri.parse(whatsappUrl));
      } else {
        // Fallback to share sheet with image
        await Share.shareXFiles([XFile(file.path)], text: text);
      }
    } catch (e) {
      _showErrorSnackbar(context, 'Could not share to WhatsApp');
    }
  }

  Future<void> _shareMore(BuildContext context) async {
    try {
      final file = await _captureAndSaveImage();
      final text =
          'Join BLONIX with my referral code: ${widget.referralCode}\n${widget.referralLink}';

      await Share.shareXFiles(
        [XFile(file.path)],
        text: text,
        subject: 'Join BLONIX',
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
