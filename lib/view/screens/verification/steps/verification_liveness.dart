import 'dart:developer';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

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

            // Hide TEVAU branding
            _removeTevauLogo();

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
      // enableDebugging must be false in production (security)
      AndroidWebViewController.enableDebugging(kDebugMode);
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

    // iOS-specific: Auto-grant camera/microphone permissions to avoid showing URL in dialog
    if (controller.platform is WebKitWebViewController) {
      (controller.platform as WebKitWebViewController)
          .setOnPlatformPermissionRequest((
            PlatformWebViewPermissionRequest request,
          ) async {
            log('iOS Liveness Permission Request: ${request.types}');
            await request.grant();
          });
    }

    _controller = controller;
  }

  void _removeTevauLogo() {
    _controller.runJavaScript('''
      (function() {
        // 1. CSS Injection (Best)
        var style = document.createElement('style');
        style.innerHTML = `
          img[src*="tevau"],
          img[alt*="TEVAU"],
          img[alt*="tevau"],
          div[class*="tevau"],
          .tevau,
          .branding,
          .logo {
            display: none !important;
            visibility: hidden !important;
          }
        `;
        document.head.appendChild(style);

        // 2. JS Interval for SVGs and Text (SPA Support)
        setInterval(() => {
          // Images/SVGs
          document.querySelectorAll("img, svg").forEach(el => {
             var str = (el.src || '') + (el.alt || '') + (el.className || '');
             if (str.toLowerCase().includes("tevau")) {
                el.style.display = "none";
             }
          });
          
          // Text content search (careful)
          document.querySelectorAll("div, span, p, h1, h2, h3").forEach(el => {
            if (el.children.length === 0 && el.innerText && el.innerText.toLowerCase().includes("tevau")) {
               el.style.display = "none";
            }
          });
        }, 500);
      })();
    ''');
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
                  text: context.t.verification.steps.liveness_check,
                  size: 24,
                  weight: FontWeight.w700,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                MyText(
                  text: context.t.verification.steps.follow_instructions,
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
                // Hacky fix to hide TEVAU logo
                if (!_isLoading)
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 73,
                      color: Colors.black,
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child:Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 12),child: Image.asset(
                          'assets/images/app_name.png',
                          fit: BoxFit.fill,
                        )),
                      ),
                    ),
                  ),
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
