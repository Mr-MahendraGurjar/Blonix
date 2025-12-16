import 'dart:developer';

import 'package:blonix/constant/app_colors.dart';

import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:permission_handler/permission_handler.dart';

class VerificationLiveness extends ConsumerStatefulWidget {
  final String url;
  final VoidCallback onNext;

  const VerificationLiveness({
    super.key,
    required this.url,
    required this.onNext,
  });

  @override
  ConsumerState<VerificationLiveness> createState() =>
      _VerificationLivenessState();
}

class _VerificationLivenessState extends ConsumerState<VerificationLiveness> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _requestPermissions();

    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller =
        WebViewController.fromPlatformCreationParams(params);

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            final url = request.url.toLowerCase();
            log('Liveness NavigationRequest: $url');
            if (url.contains('success') ||
                url.contains('complete') ||
                url.contains('step=finish')) {
              log('Liveness Success Detected via NavigationRequest!');
              if (mounted && !_isCompleted) {
                _isCompleted = true;
                widget.onNext();
              }
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onPageStarted: (String url) {
            log('Liveness PageStarted: $url');
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (String url) {
            log('Liveness PageFinished: $url');
            if (mounted) setState(() => _isLoading = false);
            // Check for success fragment which might not trigger navigation
            if (url.toLowerCase().contains('step=finish')) {
              log('Liveness Success Detected via PageFinished!');
              if (mounted && !_isCompleted) {
                _isCompleted = true;
                widget.onNext();
              }
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));

    // Android-specific: Enable permissions
    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);

      try {
        (controller.platform as AndroidWebViewController)
            .setOnPlatformPermissionRequest((
              PlatformWebViewPermissionRequest request,
            ) async {
              if (request is AndroidWebViewPermissionRequest) {
                await request.grant();
              }
            });
      } catch (e) {
        // Fallback or older version
      }
    }

    _controller = controller;
  }

  Future<void> _requestPermissions() async {
    await [Permission.camera, Permission.microphone].request();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 0,
      ), // Full width for webview
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                MyText(
                  text: "Liveness Check",
                  size: 24,
                  weight: FontWeight.w700,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                MyText(
                  text: "Please follow the instructions on the screen.",
                  size: 12,
                  color: kAppGreyColor,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Stack(
              children: [
                WebViewWidget(controller: _controller),
                if (_isLoading)
                  Center(
                    child: CircularProgressIndicator(color: kAppPrimaryColor),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
