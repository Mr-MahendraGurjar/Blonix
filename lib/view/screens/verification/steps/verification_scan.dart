import 'dart:io';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/verification_provider.dart';
import 'package:blonix/utils/image_compress_util.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class VerificationScan extends ConsumerStatefulWidget {
  final String title;
  final String description;
  final String? stepName; // "Front Side" or null for Face Scan
  final bool isBackScan;
  final VoidCallback onNext;

  const VerificationScan({
    super.key,
    required this.title,
    required this.description,
    this.stepName,
    this.isBackScan = false,
    required this.onNext,
  });

  @override
  ConsumerState<VerificationScan> createState() => _VerificationScanState();
}

class _VerificationScanState extends ConsumerState<VerificationScan> {
  bool _isCaptured = false;
  File? _imageFile;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );

      if (pickedFile != null) {
        final rawFile = File(pickedFile.path);
        // Compress to JPG/PNG and ensure size is within 10MB for API
        final file = await compressImageForUpload(rawFile);
        if (!mounted) return;
        setState(() {
          _imageFile = file;
          _isCaptured = true;
        });

        if (widget.isBackScan) {
          ref.read(verificationProvider.notifier).captureIdBack(file);
        } else {
          ref.read(verificationProvider.notifier).captureIdFront(file);
        }
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  void _retake() {
    setState(() {
      _isCaptured = false;
      _imageFile = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          MyText(
            text: widget.title,
            size: 24,
            weight: FontWeight.w700,
            textAlign: TextAlign.center,
          ),
          // SizedBox(height: 8),
          MyText(
            text: widget.description,
            size: 12,
            color: kAppGreyColor,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),

          // Scan Area
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: kAppGreyColor.withAlpha(
                  30,
                ), // Dark background for scan area
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kAppGreyColor.withValues(alpha: 0.2)),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Placeholder for Camera Preview or Captured Image
                  if (_isCaptured && _imageFile != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(
                        _imageFile!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.stepName != null)
                          MyText(
                            text: widget.stepName!,
                            size: 24,
                            weight: FontWeight.w600,
                            color: kWhiteColor,
                          ),
                        if (widget.stepName != null) SizedBox(height: 20),
                        Icon(
                          Icons.cloud_upload, // Placeholder icon
                          size: 48,
                          color: kAppGreyColor,
                        ),
                        SizedBox(height: 20),
                        MyText(
                          text: t.verification.scan.upload_hint,
                          size: 12,
                          color: kAppGreyColor,
                        ),
                      ],
                    ),

                  // Confirmation text
                  if (_isCaptured)
                    Positioned(
                      bottom: 20,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: MyText(
                          text: t.verification.scan.confirm,
                          size: 12,
                          color: kWhiteColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          SizedBox(height: 30),

          if (_isCaptured) ...[
            MyButton.filled(
              buttonText: t.verification.scan.continue_action,
              onTap: widget.onNext,
              backgroundColor: kAppPrimaryColor,
              textColor: Colors.black,
            ),
            SizedBox(height: 16),
            MyButton.outline(
              buttonText: t.verification.scan.take_again,
              outlineColor: kAppPrimaryColor,
              borderRadius: 35,
              textColor: kAppPrimaryColor,
              onTap: _retake,
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: MyButton.icon(
                    buttonText: context.t.verification.steps.camera,
                    iconData: Icons.camera_alt,
                    onTap: () => _pickImage(ImageSource.camera),
                    backgroundColor: kAppPrimaryColor,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: MyButton.icon(
                    buttonText: context.t.verification.steps.gallery,
                    iconData: Icons.photo_library,
                    onTap: () => _pickImage(ImageSource.gallery),
                    backgroundColor: kAppPrimaryColor,
                  ),
                ),
              ],
            ),
          ],
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
