import 'dart:ui';

import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/excluded_countries.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:country_picker/country_picker.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:flutter/material.dart';

class BillingAddressBottomSheet extends StatefulWidget {
  final Map<String, dynamic>? initialData;
  final bool isPhysicalCard;

  const BillingAddressBottomSheet({
    super.key,
    this.initialData,
    this.isPhysicalCard = false,
  });

  @override
  State<BillingAddressBottomSheet> createState() =>
      _BillingAddressBottomSheetState();
}

class _BillingAddressBottomSheetState extends State<BillingAddressBottomSheet> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _cityController;
  late TextEditingController _addressController;
  late TextEditingController _postalCodeController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _provinceController;

  Country _selectedCountry = Country.parse("HK");
  Country _selectedPhoneCountry = Country.parse("HK");
  int _phoneMaxLength = 8;
  String _recipientTitle = "Mr";

  @override
  void initState() {
    super.initState();
    final data = widget.initialData;
    final addressKey = widget.isPhysicalCard ? 'address' : 'billingAddress';

    _cityController = TextEditingController(text: data?[addressKey]?['city']);
    _addressController = TextEditingController(
      text: data?[addressKey]?['address'],
    );
    _postalCodeController = TextEditingController(
      text: data?[addressKey]?['postCode'],
    );
    _phoneController = TextEditingController(text: data?['phoneNumber']);
    _emailController = TextEditingController(text: data?['email']);
    _firstNameController = TextEditingController(
      text: data?[addressKey]?['firstName'],
    );
    _lastNameController = TextEditingController(
      text: data?[addressKey]?['lastName'],
    );
    _provinceController = TextEditingController(
      text: data?[addressKey]?['province'],
    );

    if (data != null) {
      if (data[addressKey]?['recipientTitle'] != null) {
        _recipientTitle = data[addressKey]['recipientTitle'];
      }
      if (data[addressKey]?['countryArea'] != null) {
        _selectedCountry = Country.parse(data[addressKey]['countryArea']);
      }
      if (data['phoneCountryCode'] != null) {
        _selectedPhoneCountry = Country.parse(data['phoneCountryCode']);
        _phoneMaxLength = _selectedPhoneCountry.example.isNotEmpty
            ? _selectedPhoneCountry.example.length
            : 15;
      } else if (data['dialCode'] != null) {
        // Fallback if we only have dialCode (less accurate but helpful)
        _selectedPhoneCountry =
            Country.tryParse(data['dialCode']) ?? Country.parse("HK");
      }
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    _addressController.dispose();
    _postalCodeController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _provinceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Glassmorphism background similar to VerificationBottomSheet
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: kAppBGColor.withValues(alpha: 0.8),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(
                color: Colors.white.withValues(alpha: 0.5),
                width: 1.5,
              ),
            ),
          ),
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            20 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            children: [
              // Handle Bar
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: kAppGreyColor.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // Header
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      size: 20,
                      color: kWhiteColor,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: MyText(
                        text: widget.isPhysicalCard
                            ? context.t.apply_card.postal_address
                            : context.t.apply_card.billing_address,
                        size: 16,
                        weight: FontWeight.w600,
                        color: kWhiteColor,
                        fontFamily: "SFPRODISPLAY",
                      ),
                    ),
                  ),
                  const SizedBox(width: 20), // Balance back button
                ],
              ),
              const SizedBox(height: 30),

              // Form
              Expanded(
                child: SingleChildScrollView(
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
                                textStyle: TextStyle(color: kWhiteColor),
                                searchTextStyle: TextStyle(color: kWhiteColor),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20.0),
                                  topRight: Radius.circular(20.0),
                                ),
                                inputDecoration: InputDecoration(
                                  labelText: context.t.apply_card.search,
                                  labelStyle: TextStyle(color: kAppGreyColor),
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
                                      color: kAppGreyColor.withValues(
                                        alpha: 0.2,
                                      ),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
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
                        const SizedBox(height: 12),

                        // Physical Card specific fields
                        if (widget.isPhysicalCard) ...[
                          // Recipient Title
                          _buildLabel(context.t.apply_card.title_label),
                          const SizedBox(height: 8),
                          Container(
                            height: 52,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: kAppGreyColor),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _recipientTitle,
                                isExpanded: true,
                                dropdownColor: kLightBlockColor,
                                style: const TextStyle(
                                  color: kWhiteColor,
                                  fontSize: 14,
                                  fontFamily: "SFPRODISPLAY",
                                ),
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: kAppGreyColor,
                                ),
                                items: ["Mr", "Mrs", "Ms"].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _recipientTitle = newValue;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // First Name
                          MyTextField(
                            controller: _firstNameController,
                            hint: "e.g. John",
                            label: context.t.apply_card.first_name,
                            marginBottom: 0,
                            isFilled: false,
                            fbordercolor: kAppGreyColor,
                            textInputAction: TextInputAction.next,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                          ),
                          const SizedBox(height: 12),

                          // Last Name
                          MyTextField(
                            controller: _lastNameController,
                            hint: "e.g. Doe",
                            label: context.t.apply_card.last_name,
                            marginBottom: 0,
                            isFilled: false,
                            fbordercolor: kAppGreyColor,
                            textInputAction: TextInputAction.next,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                          ),
                          const SizedBox(height: 12),
                        ],

                        // City
                        MyTextField(
                          controller: _cityController,
                          hint: "e.g. Central",
                          label: context.t.apply_card.city,
                          marginBottom: 0,
                          isFilled: false,
                          fbordercolor: kAppGreyColor,
                          textInputAction: TextInputAction.next,
                          validator: (val) =>
                              val == null || val.isEmpty ? "Required" : null,
                        ),
                        const SizedBox(height: 12),

                        // Province (for physical cards)
                        if (widget.isPhysicalCard) ...[
                          MyTextField(
                            controller: _provinceController,
                            hint: "e.g. Kowloon",
                            label: context.t.apply_card.province,
                            marginBottom: 0,
                            isFilled: false,
                            fbordercolor: kAppGreyColor,
                            textInputAction: TextInputAction.next,
                            validator: (val) =>
                                val == null || val.isEmpty ? "Required" : null,
                          ),
                          const SizedBox(height: 12),
                        ],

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
                        const SizedBox(height: 12),

                        // Address
                        MyTextField(
                          controller: _addressController,
                          hint: "e.g. 123 Queen's Road Central",
                          label: context.t.apply_card.address_label,
                          marginBottom: 0,
                          isFilled: false,
                          fbordercolor: kAppGreyColor,
                          textInputAction: TextInputAction.next,
                          validator: (val) =>
                              val == null || val.isEmpty ? "Required" : null,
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
                          validator: (val) =>
                              val == null || val.isEmpty ? "Required" : null,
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
                                      // Simple dynamic length logic (using example number length if available, else default)
                                      // country_picker usually provides example numbers
                                      _phoneMaxLength =
                                          country.example.isNotEmpty
                                          ? country.example.length
                                          : 15;
                                      // Clear controller if length mismatch? Or just let user edit.
                                    });
                                  },
                                  countryListTheme: CountryListThemeData(
                                    backgroundColor: kAppBGColor,
                                    textStyle: TextStyle(color: kWhiteColor),
                                    searchTextStyle: TextStyle(
                                      color: kWhiteColor,
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20.0),
                                      topRight: Radius.circular(20.0),
                                    ),
                                    inputDecoration: InputDecoration(
                                      labelText: context.t.apply_card.search,
                                      labelStyle: TextStyle(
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
                                      focusedBorder: OutlineInputBorder(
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
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Sticky Continue Button
              MyButton.filled(
                buttonText: context.t.apply_card.continue_btn,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    // Form is valid
                    final addressData = {
                      "address": _addressController.text,
                      "countryArea": _selectedCountry.countryCode,
                      "city": _cityController.text,
                      "postCode": _postalCodeController.text,
                      if (widget.isPhysicalCard) ...{
                        "firstName": _firstNameController.text,
                        "lastName": _lastNameController.text,
                        "province": _provinceController.text,
                        "recipientTitle": _recipientTitle,
                      },
                    };

                    final result = {
                      "dialCode": _selectedPhoneCountry.phoneCode,
                      "phoneCountryCode": _selectedPhoneCountry.countryCode,
                      "phoneNumber": _phoneController.text,
                      "email": _emailController.text,
                      "address": addressData,
                      "displayAddress": widget.isPhysicalCard
                          ? "${_firstNameController.text} ${_lastNameController.text}, ${_addressController.text}, ${_cityController.text}, ${_selectedCountry.name}"
                          : "${_addressController.text}, ${_cityController.text}, ${_postalCodeController.text}, ${_selectedCountry.name}",
                    };
                    Navigator.pop(context, result);
                  }
                },
                backgroundColor: kAppSecondaryColor, // White button
                textColor: Colors.black,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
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
