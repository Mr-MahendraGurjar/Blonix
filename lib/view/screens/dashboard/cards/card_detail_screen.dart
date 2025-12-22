import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CardDetailScreen extends ConsumerStatefulWidget {
  final String cardId;
  final Map<String, dynamic>? initialCardData;

  const CardDetailScreen({
    super.key,
    required this.cardId,
    this.initialCardData,
  });

  @override
  ConsumerState<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends ConsumerState<CardDetailScreen> {
  bool _isLoading = true;
  String? _error;
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();
    _fetchCardDetails();
  }

  Future<void> _fetchCardDetails() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tokenToUse = prefs.getString('token');

      // Also get the user name if possible for the UI, though API might not provide it
      // final userString = prefs.getString('user');

      if (tokenToUse != null) {
        final repository = CardRepository();
        final response = await repository.getCardPanHtml(
          token: tokenToUse,
          cardId: widget.cardId,
        );

        final accessUrl = response['data']['data']['accessUrl'];
        if (accessUrl != null) {
          _webViewController = WebViewController()
            ..setJavaScriptMode(JavaScriptMode.unrestricted)
            ..setBackgroundColor(const Color(0xFFFFFFFF))
            ..setNavigationDelegate(
              NavigationDelegate(
                onProgress: (int progress) {
                  // Update loading bar.
                },
                onPageStarted: (String url) {},
                onPageFinished: (String url) {},
                onWebResourceError: (WebResourceError error) {},
              ),
            )
            ..loadRequest(Uri.parse(accessUrl));
        }

        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      } else {
        // Handle missing token/auth
        if (mounted) {
          setState(() {
            _error = "User not authenticated";
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? Center(
              child: Lottie.asset(Assets.lottieLoadingAnimation, height: 100),
            )
          : _error != null
          ? Center(
              child: MyText(
                text: _error!,
                color: Colors.red,
                fontFamily: "SFPRODISPLAY",
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
              ), // Top padding
              child: Container(
                height: 240, // Height for card visual
                width: double.infinity,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: WebViewWidget(controller: _webViewController),
              ),
            ),
    );
  }
}
