import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/excluded_countries.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/screens/auth/otp.dart';
import 'package:blonix/view/screens/auth/sign_up.dart';
import 'package:blonix/view/widgets/common_image.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/view/widgets/rich_texts.dart';
import 'package:country_picker/country_picker.dart';
import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../generated/assets.dart';
import '../../../i18n/strings.g.dart';

class PhoneLoginScreen extends ConsumerStatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  ConsumerState<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends ConsumerState<PhoneLoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  Country _selectedCountry = Country.parse("IN");
  int _phoneMaxLength = 10;

  @override
  void initState() {
    super.initState();
    _phoneMaxLength = _selectedCountry.example.isNotEmpty
        ? _selectedCountry.example.length
        : 15;
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      final authNotifier = ref.read(authProvider.notifier);
      final phoneNumber =
          "+${_selectedCountry.phoneCode}${_phoneController.text}";

      final success = await authNotifier.loginWithPhoneSendOtp(
        context,
        phoneNumber,
      );

      if (!mounted) return;

      if (success) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const Otp(isLogin: true, isPhoneLogin: true),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: kAppBGColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 28),
                  Align(
                    alignment: Alignment.center,
                    child: CommonImageView(
                      height: 14,
                      imagePath: Assets.imagesAppName,
                    ),
                  ),
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: CommonImageView(
                      svgPath: Assets.iconsLeftIcon,
                      height: 15,
                    ),
                  ),
                  SizedBox(height: 25),
                  MyText(
                    text: t.auth.phone_login.title,
                    size: 30,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w700,
                    color: kWhiteColor,
                  ),
                  const SizedBox(height: 10),
                  MyText(
                    text: t.auth.phone_login.subtitle,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    letterSpacing: 1.2,
                    weight: FontWeight.w500,
                    color: kAppGreyColor,
                  ),
                  const SizedBox(height: 25),
                  // Phone Number Input
                  MyText(
                    text: t.auth.phone_login.phone_label,
                    size: 12,
                    fontFamily: "SFPRODISPLAY",
                    weight: FontWeight.w500,
                    color: kAppGreyColor,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Country Picker
                      GestureDetector(
                        onTap: () {
                          showCountryPicker(
                            context: context,
                            exclude: kExcludedCountryCodes,
                            showPhoneCode: true,
                            onSelect: (Country country) {
                              setState(() {
                                _selectedCountry = country;
                                _phoneMaxLength = country.example.isNotEmpty
                                    ? country.example.length
                                    : 15;
                              });
                            },
                            countryListTheme: CountryListThemeData(
                              backgroundColor: kAppBGColor,
                              textStyle: const TextStyle(color: kWhiteColor),
                              searchTextStyle: const TextStyle(
                                color: kWhiteColor,
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20.0),
                                topRight: Radius.circular(20.0),
                              ),
                              inputDecoration: InputDecoration(
                                labelText: 'Search',
                                hintText: 'Search',
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: kAppGreyColor),
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 100,
                          height: 48,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8.0),
                              bottomLeft: Radius.circular(8.0),
                            ),
                            border: Border.all(color: kAppGreyColor),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MyText(
                                text: _selectedCountry.flagEmoji,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: MyText(
                                  text: "+${_selectedCountry.phoneCode}",
                                  size: 12,
                                  color: kWhiteColor,
                                  maxLines: 1,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_drop_down,
                                color: kAppGreyColor,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Phone Number Input
                      Expanded(
                        child: MyTextField(
                          controller: _phoneController,
                          hint: t.auth.phone_login.phone_hint,
                          keyboardType: TextInputType.phone,
                          maxLength: _phoneMaxLength,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(8.0),
                            bottomRight: Radius.circular(8.0),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return t
                                  .auth
                                  .phone_login
                                  .validators
                                  .phone_required;
                            }
                            if (value.length < _phoneMaxLength) {
                              return t
                                  .auth
                                  .phone_login
                                  .validators
                                  .phone_invalid;
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // Send OTP Button
                  Align(
                    alignment: Alignment.center,
                    child: EasyButton(
                      idleStateWidget: MyText(
                        text: t.auth.phone_login.send_otp,
                        size: 12,
                        weight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      loadingStateWidget: const CircularProgressIndicator(
                        strokeWidth: 3.0,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      useWidthAnimation: true,
                      useEqualLoadingStateWidgetDimension: true,
                      width: double.infinity,
                      height: kToolbarHeight - 5,
                      borderRadius: 12.0,
                      contentGap: 6.0,
                      buttonColor: kAppPrimaryColor,
                      onPressed: authState.isLoading ? null : _sendOtp,
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Sign Up Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Texts(
                        children: [
                          TextSpan(
                            text: t.auth.phone_login.no_account,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              fontFamily: "SFPRODISPLAY",
                              color: kAppGreyColor,
                            ),
                          ),
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SignUp(),
                                  ),
                                );
                              },
                            text: t.buttons.sign_up,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              fontFamily: "SFPRODISPLAY",
                              color: kBlueColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  // Divider with "Or login with"
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Divider(
                  //         color: kAppBorderColor,
                  //         thickness: 0.8,
                  //       ),
                  //     ),
                  //     const SizedBox(width: 18),
                  //     MyText(
                  //       text: t.auth.sign_in.or_login_with,
                  //       size: 10,
                  //       color: kAppGreyColor,
                  //     ),
                  //     const SizedBox(width: 18),
                  //     Expanded(
                  //       child: Divider(
                  //         color: kAppBorderColor,
                  //         thickness: 0.8,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // const SizedBox(height: 25),
                  // // Google Login Button
                  // GestureDetector(
                  //   onTap: () {
                  //     // TODO: Implement Google login
                  //   },
                  //   child: Container(
                  //     height: kToolbarHeight - 5,
                  //     decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(8),
                  //       color: kWhiteColor,
                  //     ),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //         CommonImageView(
                  //           svgPath: Assets.imagesGoogle,
                  //         ),
                  //         const SizedBox(width: 10),
                  //         MyText(
                  //           text: t.auth.sign_in.google_title,
                  //           size: 12,
                  //           weight: FontWeight.w600,
                  //           color: kLightBlockColor,
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  // const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
