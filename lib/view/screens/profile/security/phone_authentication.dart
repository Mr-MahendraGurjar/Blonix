import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/generated/assets.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/profile/change_phone_number.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/custom_menu_list_item.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhoneAuthentication extends ConsumerStatefulWidget {
  const PhoneAuthentication({super.key});

  @override
  ConsumerState<PhoneAuthentication> createState() => _PhoneAuthenticationState();
}

class _PhoneAuthenticationState extends ConsumerState<PhoneAuthentication> {
  bool _isLoading = true;
  bool _hasPhone = false;
  String? _maskedPhone;

  @override
  void initState() {
    super.initState();
    _fetchPhoneAuthStatus();
  }

  Future<void> _fetchPhoneAuthStatus() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
      });
    }
    
    final authNotifier = ref.read(authProvider.notifier);
    final phoneData = await authNotifier.getPhoneAuthStatus();
    
    if (mounted) {
      setState(() {
        _isLoading = false;
        if (phoneData != null) {
          _hasPhone = phoneData['hasPhone'] ?? false;
          _maskedPhone = phoneData['maskedPhone'];
        } else {
          _hasPhone = false;
          _maskedPhone = null;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: kAppBGColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: kAppTextColor, size: 16),
        ),
        title: MyText(
          text: t.security.authentication_methods.phone,
          size: 15,
          weight: FontWeight.w500,
        ),
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: kAppPrimaryColor,
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  CommonImageView(svgPath: Assets.phoneIc, height: 70, width: 70),
                  MyText(
                    text: t.security.authentication_methods.phone,
                    size: 20,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  if (_hasPhone && _maskedPhone != null)
                    MyText(
                      text: _maskedPhone!,
                      size: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    )
                  else if (!_hasPhone)
                    MyText(
                      text: t.security.phone_authentication.no_phone_number,
                      size: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  const SizedBox(height: 30),
                  CustomMenuListItem(
                    icon: '',
                    title: _hasPhone
                        ? t.security.phone_authentication.change_phone_number
                        : t.security.phone_authentication.add_phone_number,
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChangePhoneNumberScreen(),
                        ),
                      );
                      // Refresh phone auth status after returning, especially if verification was successful
                      if (mounted && result == true) {
                        await _fetchPhoneAuthStatus();
                      } else if (mounted) {
                        // Refresh anyway in case something changed
                        _fetchPhoneAuthStatus();
                      }
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
