import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/excluded_countries.dart';
import 'package:blonix/providers/auth_provider.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_pin_code.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangePhoneNumberScreen extends ConsumerStatefulWidget {
  const ChangePhoneNumberScreen({super.key});

  @override
  ConsumerState<ChangePhoneNumberScreen> createState() => _ChangePhoneNumberScreenState();
}

class _ChangePhoneNumberScreenState extends ConsumerState<ChangePhoneNumberScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  Country _selectedCountry = Country.parse("IN");
  int _phoneMaxLength = 10;
  bool _isOtpSent = false;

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
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _handleSendOtp() async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      final phoneNumber = "+${_selectedCountry.phoneCode}${_phoneController.text}";
      
      final success = await ref
          .read(authProvider.notifier)
          .phoneAuthSendOtp(context, phoneNumber);
      
      if (success && mounted) {
        setState(() {
          _isOtpSent = true;
        });
      }
    }
  }

  Future<void> _handleVerify() async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      final phoneNumber = "+${_selectedCountry.phoneCode}${_phoneController.text}";
      final otp = _otpController.text.trim();
      
      if (otp.isEmpty || otp.length < 6) {
        return;
      }

      final success = await ref
          .read(authProvider.notifier)
          .phoneAuthVerify(context, phoneNumber, otp);
      
      if (success && mounted) {
        // Small delay to ensure backend has processed the update
        await Future.delayed(const Duration(milliseconds: 500));
        // Pop back to phone authentication screen which will refresh
        if (mounted) {
          Navigator.pop(context, true); // Pass result to trigger refresh
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: kAppBGColor,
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
          text: _isOtpSent 
              ? t.security.phone_authentication.change_phone_number
              : t.security.phone_authentication.add_phone_number,
          size: 16,
          weight: FontWeight.w500,
          color: kAppTextColor,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                MyText(
                  text: t.security.phone_authentication.phone_number_label,
                  size: 14,
                  color: kAppGreyColor,
                ),
                SizedBox(height: 8),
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
                                  borderSide: BorderSide(
                                    color: kAppGreyColor,
                                  ),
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
                              return t.auth.phone_login.validators.phone_required;
                            }
                            if (value.length < _phoneMaxLength) {
                              return t.auth.phone_login.validators.phone_invalid;
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                 
                if (_isOtpSent) ...[
                  SizedBox(height: 20),
                  MyText(
                    text: t.auth.otp.title,
                    size: 14,
                    color: kAppGreyColor,
                  ),
                  SizedBox(height: 8),
                  MyPinCode(
                    controller: _otpController,
                    onChanged: (val) {},
                    onCompleted: (val) {},
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return t.auth.otp.validator;
                      }
                      return null;
                    },
                  ),
                ],

                Spacer(),

                !_isOtpSent
                    ? MyButton.filled(
                        buttonText: t.profile.send_otp,
                        isLoading: authState.isLoading,
                        onTap: _handleSendOtp,
                      )
                    : MyButton.filled(
                        buttonText: t.security.phone_authentication.verify_update,
                        isLoading: authState.isLoading,
                        onTap: _handleVerify,
                      ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
