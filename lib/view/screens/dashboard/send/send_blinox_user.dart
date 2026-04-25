import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/wallet_repository.dart';
import 'package:blonix/view/screens/dashboard/send/transfer_amount_screen.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../../../../generated/assets.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/common_image.dart';
import 'recieve_payment.dart';
import 'qr_scanner_screen.dart';
import 'transfer_history_screen.dart';

class SentToBlonixUser extends StatefulWidget {
  const SentToBlonixUser({super.key});

  @override
  State<SentToBlonixUser> createState() => _SentToBlonixUserState();
}

class _SentToBlonixUserState extends State<SentToBlonixUser>
    with TickerProviderStateMixin {
  int selectedTabIndex = 0;
  final TextEditingController uidController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final List<String> tabs = [
    'UID',
    'Email',
    'Phone',
  ]; // Keeping these hardcoded or localized? Probably generic.

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  String? _errorMessage;
  bool _isChecking = false;
  final WalletRepository _walletRepository = WalletRepository();

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );

    uidController.addListener(() {
      setState(() {
        _errorMessage = null; // Clear error when user types
      });
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    uidController.dispose();
    super.dispose();
  }

  void _triggerShake() {
    HapticFeedback.mediumImpact();
    if (_shakeController.isAnimating) {
      _shakeController.stop();
    }
    _shakeController.reset();
    _shakeController.forward().then((_) {
      _shakeController.reset();
    });
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^\+?[0-9]{10,15}$').hasMatch(phone);
  }

  bool _isInputValid() {
    String input = uidController.text.trim();
    switch (selectedTabIndex) {
      case 0: // UID
        return input.isNotEmpty;
      case 1: // Email
        return input.isNotEmpty && _isValidEmail(input);
      case 2: // Phone
        return input.isNotEmpty && _isValidPhone(input);
      default:
        return false;
    }
  }

  Future<void> _handleNext() async {
    final input = uidController.text.trim();

    // Reset error state
    setState(() {
      _errorMessage = null;
    });

    // Validate based on selected tab
    if (input.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter ${tabs[selectedTabIndex].toLowerCase()}';
      });
      _triggerShake();
      CustomSnackBar.showError(
        context,
        message: 'Please enter ${tabs[selectedTabIndex].toLowerCase()}',
      );
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _errorMessage = null;
          });
        }
      });
      return;
    }

    // Validate format based on tab
    bool isValid = false;
    String errorMsg = '';

    switch (selectedTabIndex) {
      case 0: // UID
        isValid = input.isNotEmpty;
        if (!isValid) {
          errorMsg = 'Please enter a valid UID';
        }
        break;
      case 1: // Email
        isValid = _isValidEmail(input);
        if (!isValid) {
          errorMsg = 'Please enter a valid email address';
        }
        break;
      case 2: // Phone
        isValid = _isValidPhone(input);
        if (!isValid) {
          errorMsg = 'Please enter a valid phone number';
        }
        break;
    }

    if (!isValid) {
      setState(() {
        _errorMessage = errorMsg;
      });
      // Trigger validation to show red border
      _formKey.currentState?.validate();
      _triggerShake();
      CustomSnackBar.showError(context, message: errorMsg);
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _errorMessage = null;
          });
          _formKey.currentState?.validate();
        }
      });
      return;
    }

    // Call check-exists API before navigating
    setState(() {
      _isChecking = true;
      _errorMessage = null;
    });
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';
      if (token.isEmpty && mounted) {
        setState(() {
          _errorMessage = 'Please sign in again';
          _isChecking = false;
        });
        _triggerShake();
        return;
      }
      await _walletRepository.checkUserExists(token: token, identifier: input);
      if (!mounted) return;
      setState(() => _isChecking = false);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TransferAmountScreen(
            toUniqueId: input,
            recipientType: tabs[selectedTabIndex],
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      final errorMsg = e.toString().replaceFirst('Exception: ', '');
      setState(() {
        _errorMessage = errorMsg;
        _isChecking = false;
      });
      _triggerShake();
      _formKey.currentState?.validate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TransferHistoryScreen(),
                ),
              );
            },
            icon: CommonImageView(svgPath: Assets.iconsRefresh),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _buildGlassButton(
              text: t.dashboard.send.receive,
              onTap: () {},
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () {
          // Dismiss keyboard when tapping outside
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                // Title
                MyText(
                  text: t.dashboard.send.title,
                  size: 29,
                  weight: FontWeight.w500,
                  color: Colors.white,
                  fontFamily: "SFPRODISPLAY",
                ),

                SizedBox(height: 20),

                // Tab Bar with Liquid Glass and QR Button
                Row(
                  children: [
                    Expanded(child: _buildGlassTabBar()),

                    SizedBox(width: 56),

                    // QR Code Button
                    _buildGlassQRButton(),
                  ],
                ),

                SizedBox(height: 20),

                // New Recipient Label
                Form(
                  key: _formKey,
                  child: AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) {
                      final progress = _shakeAnimation.value;
                      // Horizontal shake
                      final shakeOffset = (progress < 0.5)
                          ? -15 *
                                (progress * 4) // Move left
                          : 15 * ((1 - progress) * 4); // Move right
                      return Transform.translate(
                        offset: Offset(shakeOffset, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            MyTextField(
                              label: t.dashboard.send.new_recipient,
                              hint: tabs[selectedTabIndex],
                              controller: uidController,
                              validator:
                                  (_errorMessage != null &&
                                      _errorMessage!.isNotEmpty)
                                  ? (_) =>
                                        ' ' // Return space to trigger error border
                                  : null,
                              autovalidateMode: AutovalidateMode.always,
                              marginBottom: 0, // Remove default bottom margin
                            ),
                            // Error message with minimal spacing - positioned right below field
                            if (_errorMessage != null &&
                                _errorMessage!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(left: 4, top: 0),
                                child: MyText(
                                  text: _errorMessage!,
                                  size: 12,
                                  color: kAppRedColor,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 24),

                MyButton.filled(
                  buttonText: _isChecking ? '...' : t.dashboard.send.next,
                  onTap: _isChecking ? () {} : _handleNext,
                  backgroundColor: (_isInputValid() && !_isChecking)
                      ? kAppPinkButtonColor
                      : kAppGreyColor,
                  textColor: (_isInputValid() && !_isChecking)
                      ? kLightBlockColor
                      : kWhiteColor,
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Liquid Glass Button (Receive)
  Widget _buildGlassButton({
    required String text,
    required VoidCallback onTap,
  }) {
    return Stack(
      children: [
        Container(
          height: 25,
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 20,
            blur: 10,
            visibility: 2,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 20),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReceiveScreen()),
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 25,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: MyText(
                    text: text,
                    size: 8,
                    weight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "SFPRODISPLAY",
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Liquid Glass Tab Bar
  Widget _buildGlassTabBar() {
    return Stack(
      children: [
        Container(
          height: 38,
          decoration: BoxDecoration(
            color: Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 20,
            blur: 10,
            visibility: 2,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 20),
            child: Container(
              height: 38,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 0.5,
                ),
              ),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = selectedTabIndex == index;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTabIndex = index;
                          uidController.clear();
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 250),
                        margin: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.black : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Center(
                          child: MyText(
                            text: tabs[index], // Keeping these generic
                            size: 14,
                            weight: FontWeight.w500,
                            color: isSelected
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.6),
                            fontFamily: "SFPRODISPLAY",
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Parse Blonix QR code format: blonix://pay?email=...&amount=...&currency=...
  Map<String, String?> _parseBlonixQrCode(String qrData) {
    if (qrData.startsWith('blonix://pay?')) {
      try {
        final uri = Uri.parse(qrData);
        return {
          'email': uri.queryParameters['email'],
          'amount': uri.queryParameters['amount'],
          'currency': uri.queryParameters['currency'],
        };
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  // Liquid Glass QR Button
  Widget _buildGlassQRButton() {
    return Stack(
      children: [
        Container(
          width: 56,
          height: 38,
          decoration: BoxDecoration(
            color: Color(0xff2C2C2E).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        LiquidGlassLayer(
          settings: const LiquidGlassSettings(
            thickness: 20,
            blur: 10,
            visibility: 2,
            saturation: 1,
            glassColor: Colors.transparent,
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 20),
            child: InkWell(
              onTap: () async {
                final scannedCode = await Navigator.push<String>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QRScannerScreen(),
                  ),
                );
                if (scannedCode != null && scannedCode.isNotEmpty) {
                  // Check if it's a Blonix QR code format
                  if (scannedCode.startsWith('blonix://pay?')) {
                    final parsedData = _parseBlonixQrCode(scannedCode);
                    final email = parsedData['email'];
                    final amount = parsedData['amount'];
                    final currency = parsedData['currency'];

                    // If it's a valid Blonix QR code with email
                    if (email != null && email.isNotEmpty) {
                      if (mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TransferAmountScreen(
                              toUniqueId: email,
                              recipientType: 'Email',
                              initialAmount: amount,
                              initialCurrency: currency,
                            ),
                          ),
                        );
                      }
                    } else {
                      // Blonix QR code but email is empty - show error
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Invalid QR code: recipient email is missing',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                    return;
                  }

                  // Not a Blonix QR code - validate based on current tab
                  bool isValid = false;
                  switch (selectedTabIndex) {
                    case 0: // UID
                      isValid = scannedCode.isNotEmpty;
                      break;
                    case 1: // Email
                      isValid = _isValidEmail(scannedCode);
                      break;
                    case 2: // Phone
                      isValid = _isValidPhone(scannedCode);
                      break;
                  }

                  if (isValid) {
                    // Navigate directly to transfer amount screen
                    if (mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TransferAmountScreen(
                            toUniqueId: scannedCode,
                            recipientType: tabs[selectedTabIndex],
                          ),
                        ),
                      );
                    }
                  } else {
                    // If invalid, show error and set in text field for user to correct
                    if (mounted) {
                      setState(() {
                        uidController.text = scannedCode;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Invalid ${tabs[selectedTabIndex]} format',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                }
              },
              borderRadius: BorderRadius.circular(28),
              child: Container(
                width: 56,
                height: 38,
                decoration: BoxDecoration(
                  color: Color(0xff2C2C2E).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 0.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [CommonImageView(svgPath: Assets.iconsQr)],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
