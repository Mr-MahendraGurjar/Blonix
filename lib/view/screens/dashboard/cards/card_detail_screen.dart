import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/card_repository.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:blonix/i18n/strings.g.dart';

class CardDetailScreen extends ConsumerStatefulWidget {
  final String cardId;
  final Map<String, dynamic>? initialCardData;
  final Map<String, dynamic>? cardData;

  const CardDetailScreen({
    super.key,
    required this.cardId,
    this.initialCardData,
    this.cardData,
  });

  @override
  ConsumerState<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends ConsumerState<CardDetailScreen> {
  bool _isLoading = true;
  bool _isWebviewLoading = true;
  String? _error;
  late final WebViewController _webViewController;

  // Storage for extracted details
  String? _cardNumber;
  String? _expiry;
  String? _cvv;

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

        final accessUrl = response['data']['data']['accessUrl']
            ?.toString()
            .replaceAll('copyPan=false', 'copyPan=true');
        if (accessUrl != null) {
          _webViewController = WebViewController()
            ..setJavaScriptMode(JavaScriptMode.unrestricted)
            ..setBackgroundColor(Colors.transparent) // Make webview transparent
            ..addJavaScriptChannel(
              'FlutterCardDetails',
              onMessageReceived: (JavaScriptMessage message) {
                try {
                  final data = Uri.decodeComponent(message.message);
                  debugPrint("Received card data: $data");
                  // The message is a comma separated string: number,expiry,cvv
                  final parts = data.split(',');
                  debugPrint("Parts count: ${parts.length}");
                  if (parts.length >= 3) {
                    debugPrint("Part 0 (cardNumber): ${parts[0]}");
                    debugPrint("Part 1 (expiry): ${parts[1]}");
                    debugPrint("Part 2 (cvv): ${parts[2]}");
                    setState(() {
                      _cardNumber = parts[0].trim();
                      _expiry = parts[1].trim();
                      _cvv = parts[2].trim();
                    });
                  }
                } catch (e) {
                  debugPrint("Error parsing card details: $e");
                }
              },
            )
            ..setNavigationDelegate(
              NavigationDelegate(
                onProgress: (int progress) {
                  // Update loading bar.
                },
                onPageStarted: (String url) {
                  setState(() {
                    _isWebviewLoading = true;
                  });
                },
                onPageFinished: (String url) {
                  setState(() {
                    _isWebviewLoading = false;
                  });
                  // Inject Refined Premium CSS - Show All Details
                  _webViewController.runJavaScript('''
                    (function() {
                      var style = document.createElement('style');
                      style.innerHTML = `
                        @import url('https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@500&display=swap');
                        
                        body { 
                          background: transparent !important; 
                          color: white !important; 
                          font-family: 'JetBrains Mono', monospace !important;
                          overflow: hidden !important;
                          margin: 0 !important;
                          padding: 24px !important;
                          display: flex !important;
                          flex-direction: column !important;
                          justify-content: flex-start !important;
                          height: 100vh !important;
                          box-sizing: border-box !important;
                        }
                        
                        /* Style the main container if any */
                        div { 
                          background: transparent !important; 
                          border: none !important;
                          box-shadow: none !important;
                        }

                        /* Style labels (b tags) */
                        b { 
                          display: block !important;
                          font-size: 10px !important; 
                          color: rgba(255, 255, 255, 0.5) !important; 
                          text-transform: uppercase !important;
                          letter-spacing: 1px !important;
                          margin-bottom: 4px !important;
                          margin-top: 16px !important;
                          font-weight: 500 !important;
                        }
                        
                        b:first-child {
                           margin-top: 0 !important;
                        }

                        /* Style the values (span or p tags) */
                        span, p { 
                          display: block !important;
                          color: white !important; 
                          font-weight: 500 !important;
                          margin: 0 !important;
                          padding: 0 !important;
                          font-size: 18px !important;
                          letter-spacing: 1px !important;
                        }

                        /* Make card number slightly more prominent if it's the first one */
                        span:first-of-type, p:first-of-type {
                          letter-spacing: 2px !important;
                        }

                        /* Ensure everything is white and uses Mono font */
                        * { 
                          color: white !important; 
                          font-family: 'JetBrains Mono', monospace !important;
                        }
                      `;
                      document.head.appendChild(style);

                      // Extract data and send to Flutter
                      setTimeout(() => {
                        // Search ALL elements for text content
                        const allElements = Array.from(document.querySelectorAll('*'));
                        const allTextContent = [];
                        
                        allElements.forEach(el => {
                          // Get direct text content (not from children)
                          const text = el.innerText ? el.innerText.trim() : '';
                          if (text && text.length > 0) {
                            allTextContent.push(text);
                          }
                          // Also check value attribute for inputs
                          if (el.value) {
                            allTextContent.push(el.value.trim());
                          }
                          // Check data attributes
                          if (el.dataset && el.dataset.value) {
                            allTextContent.push(el.dataset.value.trim());
                          }
                        });
                        
                        // Also get the entire page text
                        const bodyText = document.body.innerText || '';
                        console.log('Body text:', bodyText);
                        
                        let cardNumber = '';
                        let expiry = '';
                        let cvv = '';
                        
                        // Find card number from body text using regex
                        // Card numbers: 13-19 digits, possibly with spaces every 4 digits
                        const cardNumberMatch = bodyText.match(/(\\d{4}[\\s]?\\d{4}[\\s]?\\d{4}[\\s]?\\d{4}[\\s]?\\d{0,3})/);
                        if (cardNumberMatch) {
                          cardNumber = cardNumberMatch[1].trim();
                          console.log('Found card number via regex:', cardNumber);
                        }
                        
                        // Find expiry - format MM/YY or MM/YYYY
                        const expiryMatch = bodyText.match(/(\\d{2}\\/\\d{2,4})/);
                        if (expiryMatch) {
                          expiry = expiryMatch[1];
                          console.log('Found expiry via regex:', expiry);
                        }
                        
                        // Find CVV - 3 or 4 digit standalone number
                        // Look for CVV pattern: "CVV" or "CVC" followed by 3-4 digits, or just 3-4 digits at end
                        const cvvMatch = bodyText.match(/(?:CVV|CVC|Security)[^\\d]*(\\d{3,4})/i) || 
                                        bodyText.match(/(\\d{3,4})\\s*\$/);
                        if (cvvMatch) {
                          cvv = cvvMatch[1];
                          console.log('Found CVV via regex:', cvv);
                        }
                        
                        // If card number not found, try searching in all text content
                        if (!cardNumber) {
                          for (const text of allTextContent) {
                            const digitsOnly = text.replace(/\\s/g, '');
                            if (/^\\d{13,19}\$/.test(digitsOnly)) {
                              cardNumber = text;
                              console.log('Found card number in elements:', cardNumber);
                              break;
                            }
                          }
                        }
                        
                        console.log('Final extracted - CardNumber:', cardNumber, 'Expiry:', expiry, 'CVV:', cvv);
                        
                        if (cardNumber && expiry && cvv) {
                          // Remove spaces from card number for cleaner copy
                          const message = cardNumber + ',' + expiry + ',' + cvv;
                          console.log('Sending to Flutter:', message);
                          window.FlutterCardDetails.postMessage(message);
                        } else {
                          console.log('Could not extract all card details');
                          // Send whatever we have
                          const message = (cardNumber || '') + ',' + (expiry || '') + ',' + (cvv || '');
                          console.log('Partial sending to Flutter:', message);
                          window.FlutterCardDetails.postMessage(message);
                        }
                      }, 800);
                    })();
                  ''');
                },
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
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: customAppbar(
        context: context,
        title: context.t.cards.details.title,
      ),
      body: _isLoading
          ? Center(
              child: Lottie.asset(Assets.lottieLoadingAnimation, height: 100),
            )
          : _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: MyText(
                  text: _error!,
                  color: kAppRedColor,
                  textAlign: TextAlign.center,
                  fontFamily: "SFPRODISPLAY",
                ),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Container(
                      height: 220,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1C1C1E),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: kWhiteColor.withOpacity(0.1),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Stack(
                          children: [
                            WebViewWidget(controller: _webViewController),
                            if (_isWebviewLoading)
                              Positioned.fill(
                                child: Shimmer.fromColors(
                                  baseColor: const Color(0xFF1C1C1E),
                                  highlightColor: const Color(0xFF2C2C2E),
                                  child: Container(
                                    color: Colors.black,
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 100,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color: kAppTextColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          width: 200,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: kAppTextColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 20),
                                        Container(
                                          width: 80,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color: kAppTextColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          width: 100,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: kAppTextColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    if (_cardNumber != null) ...[
                      _buildCopyAction(
                        label: context.t.cards.details.copy_expiry,
                        value: _expiry ?? "",
                      ),
                      const SizedBox(height: 12),
                      _buildCopyAction(
                        label: context.t.cards.details.copy_number,
                        value: _cardNumber!,
                        copyValue: _cardNumber!.replaceAll(' ', ''),
                      ),
                      const SizedBox(height: 12),
                      _buildCopyAction(
                        label: context.t.cards.details.copy_cvv,
                        value: _cvv ?? "",
                      ),
                      const SizedBox(height: 30),
                    ],
                    MyText(
                      text: context.t.cards.details.security_info_title,
                      size: 16,
                      weight: FontWeight.w600,
                      color: kAppTextColor,
                      fontFamily: "SFPRODISPLAY",
                    ),
                    const SizedBox(height: 12),
                    MyText(
                      text: context.t.cards.details.security_info_desc,
                      size: 13,
                      color: Colors.grey,
                      textAlign: TextAlign.center,
                      fontFamily: "SFPRODISPLAY",
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildCopyAction({
    required String label,
    required String value,
    String? copyValue,
  }) {
    final textToCopy = copyValue ?? value;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAppTextColor.withOpacity(0.05)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Clipboard.setData(ClipboardData(text: textToCopy));
            CustomSnackBar.showSuccess(
              context,
              message: context.t.cards.details.copied_success(label: label),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: label,
                        size: 10,
                        weight: FontWeight.w400,
                        color: kAppGreyColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                      const SizedBox(height: 4),
                      MyText(
                        text: value.isNotEmpty ? value : '---',
                        size: 16,
                        weight: FontWeight.w600,
                        color: kAppTextColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.copy_rounded,
                  color: kAppTextColor.withOpacity(0.6),
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
