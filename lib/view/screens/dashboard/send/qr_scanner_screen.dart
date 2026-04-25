import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/custom_glass_button_widget.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'recieve_payment.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _isProcessing = false;

  late final MobileScannerController cameraController;

  @override
  void initState() {
    super.initState();
    cameraController = MobileScannerController(facing: CameraFacing.back);
  }

  // ---------------------------------------------------------------------------
  // Validation
  // ---------------------------------------------------------------------------

  /// Returns true if [address] looks like a valid blockchain address.
  /// Supports:
  ///   • Ethereum / EVM  — 0x + 40 hex chars  (total 42)
  ///   • Bitcoin Base58  — 25-34 chars, starts with 1, 3, or bc1
  ///   • Solana          — 32-44 Base58 chars (no 0x prefix)
  bool _isValidBlockchainAddress(String address) {
    final trimmed = address.trim();

    // Ethereum / EVM
    if (trimmed.startsWith('0x')) {
      return trimmed.length == 42 &&
          RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(trimmed);
    }

    // Bitcoin Legacy (P2PKH / P2SH) and SegWit bech32
    if (trimmed.startsWith('1') ||
        trimmed.startsWith('3') ||
        trimmed.toLowerCase().startsWith('bc1')) {
      return trimmed.length >= 25 && trimmed.length <= 62;
    }

    // Solana (Base58, 32–44 chars, no prefix)
    if (RegExp(r'^[1-9A-HJ-NP-Za-km-z]{32,44}$').hasMatch(trimmed)) {
      return true;
    }

    return false;
  }

  // ---------------------------------------------------------------------------
  // Camera scan handler — validates before popping
  // ---------------------------------------------------------------------------
  void _onBarcodeDetected(BarcodeCapture capture) {
    if (_isProcessing) return;

    for (final barcode in capture.barcodes) {
      final raw = barcode.rawValue;
      if (raw != null) {
        _isProcessing = true;
        cameraController.stop();

        if (_isValidBlockchainAddress(raw)) {
          Navigator.pop(context, raw);
        } else {
          // Resume scanning after showing the error
          _showError('Invalid blockchain address scanned. Please try again.');
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              _isProcessing = false;
              cameraController.start();
            }
          });
        }
        break;
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Gallery pick + scan + validate
  // ---------------------------------------------------------------------------
  Future<void> _pickAndScanQrFromGallery() async {
    // 1. Pick image from gallery
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image == null) return; // user cancelled

    // 2. Analyse the image for QR / barcodes
    final BarcodeCapture? capture = await cameraController.analyzeImage(
      image.path,
    );

    if (!mounted) return;

    if (capture == null || capture.barcodes.isEmpty) {
      _showError('No QR code found in the selected image.');
      return;
    }

    final raw = capture.barcodes.first.rawValue;

    if (raw == null || raw.isEmpty) {
      _showError('Could not read QR code data from the image.');
      return;
    }

    // 3. Validate blockchain address
    if (!_isValidBlockchainAddress(raw)) {
      _showError('QR code does not contain a valid blockchain address.');
      return;
    }

    // 4. All good — return the address
    Navigator.pop(context, raw);
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: kAppRedColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: kAppTextColor,
            size: 16,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        actions: [
          // Torch toggle — uses ValueListenableBuilder to track live state
          ValueListenableBuilder(
            valueListenable: cameraController,
            builder: (context, state, child) {
              final torchOn = state.torchState == TorchState.on;
              return IconButton(
                icon: Icon(
                  torchOn ? Icons.flash_on : Icons.flash_off,
                  color: kAppTextColor,
                ),
                onPressed: () => cameraController.toggleTorch(),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // ── Camera feed ────────────────────────────────────────────────────
          MobileScanner(
            controller: cameraController,
            onDetect: _onBarcodeDetected,
          ),

          // ── Scan frame overlay ─────────────────────────────────────────────
          CustomPaint(
            painter: QrScannerOverlayPainter(
              borderColor: Colors.white,
              borderRadius: 10,
              borderLength: 30,
              borderWidth: 10,
              cutOutSize: MediaQuery.of(context).size.width * 0.8,
            ),
            child: const SizedBox.expand(),
          ),

          // ── Top instructions ───────────────────────────────────────────────
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  MyText(
                    text: context.t.send.scan_qr_code,
                    size: 24,
                    weight: FontWeight.w700,
                    color: kAppTextColor,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  MyText(
                    text: context.t.send.scan_qr_to_transfer,
                    size: 12,
                    color: kAppGreyColor,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          // ── Bottom action buttons ──────────────────────────────────────────
          Positioned(
            bottom: 120,
            left: 50,
            right: 50,
            child: Row(
              children: [
                Expanded(
                  child: CustomGlassButtonWidget(
                    text: context.t.send.receive,
                    isDark: true,
                    icon: Assets.qrCodeIcon,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ReceiveScreen()),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomGlassButtonWidget(
                    text: context.t.send.gallery,
                    isDark: true,
                    icon: Assets.galleryIcon,
                    onTap: _pickAndScanQrFromGallery,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Custom overlay painter
// ──────────────────────────────────────────────────────────────────────────────
class QrScannerOverlayPainter extends CustomPainter {
  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;
  final double borderRadius;
  final double borderLength;
  final double cutOutSize;

  const QrScannerOverlayPainter({
    this.borderColor = Colors.red,
    this.borderWidth = 3.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 0.5),
    this.borderRadius = 0,
    this.borderLength = 40,
    this.cutOutSize = 250,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final halfWidth = width / 2;
    final halfHeight = height / 2;

    final cutOutWidth = cutOutSize;
    final cutOutHeight = cutOutSize;

    final backgroundPaint = Paint()
      ..color = overlayColor
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth
      ..strokeCap = StrokeCap.round;

    final backgroundPath = Path()..addRect(Rect.fromLTWH(0, 0, width, height));

    final cutOutRect = Rect.fromLTWH(
      halfWidth - cutOutWidth / 2,
      halfHeight - cutOutHeight / 2,
      cutOutWidth,
      cutOutHeight,
    );

    final cutOutPath = Path()
      ..addRRect(
        RRect.fromRectAndRadius(cutOutRect, Radius.circular(borderRadius)),
      );

    canvas.drawPath(
      Path.combine(PathOperation.difference, backgroundPath, cutOutPath),
      backgroundPaint,
    );

    final cornerWidth = borderLength;
    final cornerHeight = borderLength;

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(cutOutRect.left, cutOutRect.top + cornerHeight)
        ..lineTo(cutOutRect.left, cutOutRect.top + borderRadius)
        ..quadraticBezierTo(
          cutOutRect.left,
          cutOutRect.top,
          cutOutRect.left + borderRadius,
          cutOutRect.top,
        )
        ..lineTo(cutOutRect.left + cornerWidth, cutOutRect.top),
      borderPaint,
    );

    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(cutOutRect.right - cornerWidth, cutOutRect.top)
        ..lineTo(cutOutRect.right - borderRadius, cutOutRect.top)
        ..quadraticBezierTo(
          cutOutRect.right,
          cutOutRect.top,
          cutOutRect.right,
          cutOutRect.top + borderRadius,
        )
        ..lineTo(cutOutRect.right, cutOutRect.top + cornerHeight),
      borderPaint,
    );

    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(cutOutRect.left, cutOutRect.bottom - cornerHeight)
        ..lineTo(cutOutRect.left, cutOutRect.bottom - borderRadius)
        ..quadraticBezierTo(
          cutOutRect.left,
          cutOutRect.bottom,
          cutOutRect.left + borderRadius,
          cutOutRect.bottom,
        )
        ..lineTo(cutOutRect.left + cornerWidth, cutOutRect.bottom),
      borderPaint,
    );

    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(cutOutRect.right - cornerWidth, cutOutRect.bottom)
        ..lineTo(cutOutRect.right - borderRadius, cutOutRect.bottom)
        ..quadraticBezierTo(
          cutOutRect.right,
          cutOutRect.bottom,
          cutOutRect.right,
          cutOutRect.bottom - borderRadius,
        )
        ..lineTo(cutOutRect.right, cutOutRect.bottom - cornerHeight),
      borderPaint,
    );
  }

  @override
  bool shouldRepaint(QrScannerOverlayPainter oldDelegate) => false;
}
