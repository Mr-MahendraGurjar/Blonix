import 'dart:ui';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/excluded_countries.dart';
import 'package:blonix/view/screens/dashboard/cards/bind_card_screen.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:country_picker/country_picker.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class BindCardBillingAddressScreen extends StatefulWidget {
  const BindCardBillingAddressScreen({super.key});

  @override
  State<BindCardBillingAddressScreen> createState() =>
      _BindCardBillingAddressScreenState();
}

class _BindCardBillingAddressScreenState
    extends State<BindCardBillingAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _cityController;
  late TextEditingController _addressController;
  late TextEditingController _postalCodeController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  Country _selectedCountry = Country.parse("HK");
  Country _selectedPhoneCountry = Country.parse("HK");
  int _phoneMaxLength = 8;

  @override
  void initState() {
    super.initState();
    _cityController = TextEditingController();
    _addressController = TextEditingController();
    _postalCodeController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _cityController.dispose();
    _addressController.dispose();
    _postalCodeController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: AppBar(
        backgroundColor: kAppBGColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kWhiteColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: MyText(
          text: context.t.apply_card.billing_address,
          size: 18,
          weight: FontWeight.w600,
          color: kWhiteColor,
          fontFamily: "SFPRODISPLAY",
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Country or Region
                      _buildLabel(context.t.apply_card.country_region),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () {
                          showCountryPicker(
                            context: context,
                            exclude: kExcludedCountryCodes,
                            showPhoneCode: false,
                            onSelect: (Country country) {
                              setState(() {
                                _selectedCountry = country;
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
                                labelText: context.t.apply_card.search,
                                labelStyle: const TextStyle(
                                  color: kAppGreyColor,
                                ),
                                hintText: context.t.apply_card.start_typing,
                                hintStyle: TextStyle(
                                  color: kAppGreyColor.withValues(alpha: 0.5),
                                ),
                                prefixIcon: const Icon(
                                  Icons.search,
                                  color: kAppGreyColor,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: kAppGreyColor.withValues(alpha: 0.2),
                                  ),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: kAppPrimaryColor,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: kAppGreyColor.withValues(alpha: 0.2),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          height: 52,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: kAppGreyColor),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              MyText(
                                text: _selectedCountry.name,
                                size: 14,
                                color: kWhiteColor,
                              ),
                              const Icon(
                                Icons.keyboard_arrow_down,
                                color: kAppGreyColor,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // City
                      MyTextField(
                        controller: _cityController,
                        hint: "e.g. Central",
                        label: context.t.apply_card.city,
                        marginBottom: 0,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        textInputAction: TextInputAction.next,
                        validator: (val) => val == null || val.isEmpty
                            ? context.t.apply_card.required
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // Address
                      MyTextField(
                        controller: _addressController,
                        hint: "e.g. 123 Queen's Road Central",
                        label: context.t.apply_card.address_label,
                        marginBottom: 0,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        textInputAction: TextInputAction.next,
                        validator: (val) => val == null || val.isEmpty
                            ? context.t.apply_card.required
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // Postal Code
                      MyTextField(
                        controller: _postalCodeController,
                        hint: "000000",
                        label: context.t.apply_card.postal_code,
                        keyboardType: TextInputType.number,
                        marginBottom: 0,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        textInputAction: TextInputAction.next,
                        validator: (val) => val == null || val.isEmpty
                            ? context.t.apply_card.required
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // Email
                      MyTextField(
                        controller: _emailController,
                        hint: "name@example.com",
                        label: context.t.apply_card.email,
                        keyboardType: TextInputType.emailAddress,
                        marginBottom: 0,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        textInputAction: TextInputAction.next,
                        validator: (val) {
                          if (val == null || val.isEmpty)
                            return context.t.apply_card.required;
                          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          if (!emailRegex.hasMatch(val)) {
                            return context.t.apply_card.invalid_email;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Phone Number
                      _buildLabel(context.t.apply_card.phone_number),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              showCountryPicker(
                                context: context,
                                exclude: kExcludedCountryCodes,
                                showPhoneCode: true,
                                onSelect: (Country country) {
                                  setState(() {
                                    _selectedPhoneCountry = country;
                                    _phoneMaxLength = country.example.isNotEmpty
                                        ? country.example.length
                                        : 15;
                                  });
                                },
                                countryListTheme: CountryListThemeData(
                                  backgroundColor: kAppBGColor,
                                  textStyle: const TextStyle(
                                    color: kWhiteColor,
                                  ),
                                  searchTextStyle: const TextStyle(
                                    color: kWhiteColor,
                                  ),
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20.0),
                                    topRight: Radius.circular(20.0),
                                  ),
                                  inputDecoration: InputDecoration(
                                    labelText: context.t.apply_card.search,
                                    labelStyle: const TextStyle(
                                      color: kAppGreyColor,
                                    ),
                                    hintText: context.t.apply_card.start_typing,
                                    hintStyle: TextStyle(
                                      color: kAppGreyColor.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.search,
                                      color: kAppGreyColor,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: kAppGreyColor.withValues(
                                          alpha: 0.2,
                                        ),
                                      ),
                                    ),
                                    focusedBorder: const OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: kAppPrimaryColor,
                                      ),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: kAppGreyColor.withValues(
                                          alpha: 0.2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              width: 100,
                              height: 52,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: kAppGreyColor),
                              ),
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  MyText(
                                    text: _selectedPhoneCountry.flagEmoji,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: MyText(
                                      text:
                                          "+${_selectedPhoneCountry.phoneCode}",
                                      size: 13,
                                      color: kWhiteColor,
                                      maxLines: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Phone Number Input
                          Expanded(
                            child: MyTextField(
                              controller: _phoneController,
                              hint: "Phone number",
                              keyboardType: TextInputType.phone,
                              marginBottom: 0,
                              isFilled: false,
                              maxLength: _phoneMaxLength,
                              fbordercolor: kAppGreyColor,
                              textInputAction: TextInputAction.done,
                              validator: (val) => val == null || val.isEmpty
                                  ? context.t.apply_card.required
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Continue Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: MyButton.filled(
              buttonText: context.t.apply_card.continue_btn,
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  // Form is valid - create billing data matching API requirements
                  final billingData = {
                    "address": _addressController.text,
                    "countryArea": _selectedCountry.countryCode,
                    "city": _cityController.text,
                    "postCode": _postalCodeController.text,
                    "dialCode": _selectedPhoneCountry.phoneCode,
                    "phoneNumber": _phoneController.text,
                    "email": _emailController.text,
                    "displayAddress":
                        "${_addressController.text}, ${_cityController.text}, ${_postalCodeController.text}, ${_selectedCountry.name}",
                  };

                  // Navigate to Bind Card Screen with billing data
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          BindCardScreen(billingData: billingData),
                    ),
                  );
                }
              },
              backgroundColor: kAppSecondaryColor,
              textColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return MyText(
      text: text,
      size: 12,
      weight: FontWeight.w500,
      color: kAppGreyColor,
      fontFamily: "SFPRODISPLAY",
    );
  }
}
