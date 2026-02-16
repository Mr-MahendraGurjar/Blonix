import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/constant/excluded_countries.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/verification_provider.dart'; // Import provider
import 'package:blonix/view/widgets/custom_drop_down.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VerificationForm extends ConsumerStatefulWidget {
  final VoidCallback onNext;

  const VerificationForm({super.key, required this.onNext});

  @override
  ConsumerState<VerificationForm> createState() => _VerificationFormState();
}

class _VerificationFormState extends ConsumerState<VerificationForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _dateController;
  late TextEditingController _idNumberController;
  late TextEditingController _expiryDateController;

  /// Stores country code (e.g. IN, NG) - same source as apply card country list
  String _selectedNationalityCode = "";
  String _selectedIdType = "";

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current state if available (optional for now)
    final state = ref.read(verificationProvider);
    _firstNameController = TextEditingController(text: state.firstName);
    _lastNameController = TextEditingController(text: state.lastName);
    _dateController = TextEditingController(text: state.dob);
    _idNumberController = TextEditingController(text: state.idNumber);
    _expiryDateController = TextEditingController(text: state.idExpiryDate);

    // State may store code (2 letters) or legacy name
    final saved = state.nationality ?? "";
    _selectedNationalityCode = saved.length == 2 ? saved : _nameToCode(saved);
    _selectedIdType = state.idType ?? "";
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dateController.dispose();
    _idNumberController.dispose();
    _expiryDateController.dispose();

    super.dispose();
  }

  /// Map legacy country names to code (for loading existing state)
  String _nameToCode(String name) {
    if (name.isEmpty) return '';
    const map = {
      'India': 'IN', 'Nigeria': 'NG', 'Ghana': 'GH', 'Kenya': 'KE',
      'Uganda': 'UG', 'South Africa': 'ZA', 'Tanzania': 'TZ', 'Rwanda': 'RW',
      'United States': 'US', 'United Arab Emirates': 'AE', 'United Kingdom': 'GB',
    };
    return map[name] ?? '';
  }

  void _saveData() {
    ref
        .read(verificationProvider.notifier)
        .updateFormData(
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          dob: _dateController.text,
          nationality: _selectedNationalityCode,
          idType: _selectedIdType,
          idNumber: _idNumberController.text,
          idExpiryDate: _expiryDateController.text,
        );
  }

  Future<void> _showDatePicker() async {
    final now = DateTime.now();
    final eighteenYearsAgo = DateTime(now.year - 18, now.month, now.day);

    final picked = await showDatePicker(
      context: context,
      initialDate: eighteenYearsAgo,
      firstDate: DateTime(1900),
      lastDate: eighteenYearsAgo,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: kAppPrimaryColor,
              onPrimary: kWhiteColor,
              onSurface: kWhiteColor,
              surface: Color(0xFF1E1E1E),
            ),
            dialogTheme: DialogThemeData(backgroundColor: Color(0xFF1E1E1E)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dateController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _showExpiryDatePicker() async {
    final now = DateTime.now();
    // Allow selecting future dates (e.g., up to 20 years from now)
    final lastDate = DateTime(now.year + 20, now.month, now.day);

    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      // ID shouldn't be expired so forbid past dates? Or just allow any?
      // Usually valid IDs are not expired. Let's allow today onwards.
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: kAppPrimaryColor,
              onPrimary: kWhiteColor,
              onSurface: kWhiteColor,
              surface: Color(0xFF1E1E1E),
            ),
            dialogTheme: DialogThemeData(backgroundColor: Color(0xFF1E1E1E)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _expiryDateController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            MyText(
              text: t.verification.form.title,
              size: 24,
              weight: FontWeight.w700,
              textAlign: TextAlign.center,
            ),
            //  SizedBox(height: 8),
            MyText(
              text: t.verification.form.subtitle,
              size: 12,
              color: kAppGreyColor,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyTextField(
                        controller: _firstNameController,
                        label: t.verification.form.first_name,
                        hint: t.verification.form.hint.first_name,
                        marginBottom: 16,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                      ),
                      MyTextField(
                        controller: _lastNameController,
                        label: t.verification.form.last_name,
                        hint: t.verification.form.hint.last_name,
                        marginBottom: 16,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                      ),
                      // Date of Birth
                      MyTextField(
                        controller: _dateController,
                        label: t.verification.form.dob,
                        hint: t.verification.form.hint.date,
                        suffixIcon: Icon(
                          Icons.calendar_month,
                          color: kAppGreyColor,
                          size: 20,
                        ),
                        marginBottom: 16,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        readOnly: true,
                        onTap: () {
                          _showDatePicker();
                        },
                        suffixTap: () {
                          _showDatePicker();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                      ),

                      // Nationality - same country list as apply card (exclude: kExcludedCountryCodes)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: t.verification.form.nationality,
                            size: 12,
                            color: kAppGreyColor,
                            weight: FontWeight.w500,
                          ),
                          SizedBox(height: 4),
                          FormField<String>(
                            initialValue: _selectedNationalityCode,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please select Nationality";
                              }
                              return null;
                            },
                            builder: (formState) {
                              final displayName = _selectedNationalityCode.isEmpty
                                  ? t.verification.form.hint.nationality
                                  : (Country.tryParse(_selectedNationalityCode)?.name ?? _selectedNationalityCode);
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      showCountryPicker(
                                        context: context,
                                        exclude: kExcludedCountryCodes,
                                        showPhoneCode: false,
                                        onSelect: (Country country) {
                                          setState(() {
                                            _selectedNationalityCode = country.countryCode;
                                            formState.didChange(country.countryCode);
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
                                                color: kAppGreyColor.withValues(alpha: 0.2),
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(color: kAppPrimaryColor),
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
                                            text: displayName,
                                            size: 14,
                                            color: _selectedNationalityCode.isEmpty
                                                ? kAppGreyColor
                                                : kWhiteColor,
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
                                  if (formState.hasError)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: MyText(
                                        text: formState.errorText!,
                                        size: 12,
                                        color: kAppRedColor,
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),

                      // ID Type Dropdown
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: t.verification.form.id_type,
                            size: 12,
                            color: kAppGreyColor,
                            weight: FontWeight.w500,
                          ),
                          SizedBox(height: 4),
                          CustomDropDown(
                            hint: t.verification.form.hint.id_type,
                            items: [
                              "Identity Card / National ID",
                              "Passport",
                              "Driver License",
                              "Resident Permit",
                              "Social Security / Tax ID",
                            ],
                            selectedValue: _selectedIdType.isEmpty
                                ? t.verification.form.hint.id_type
                                : _selectedIdType,
                            onChanged: (val) {
                              setState(() {
                                _selectedIdType = val.toString();
                              });
                            },
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  value == t.verification.form.hint.id_type) {
                                return "Please select ID Type";
                              }
                              return null;
                            },
                          ),
                        ],
                      ),

                      MyTextField(
                        controller: _idNumberController,
                        label: t.verification.form.id_number,
                        hint: t.verification.form.hint.id_number,
                        marginBottom: 16,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                      ),
                      // ID Expiry Date
                      MyTextField(
                        controller: _expiryDateController,
                        label: "ID Expiration Date",
                        // Localize later
                        hint: "YYYY-MM-DD",
                        suffixIcon: Icon(
                          Icons.calendar_month,
                          color: kAppGreyColor,
                          size: 20,
                        ),
                        marginBottom: 16,
                        isFilled: false,
                        fbordercolor: kAppGreyColor,
                        readOnly: true,
                        onTap: () {
                          _showExpiryDatePicker();
                        },
                        suffixTap: () {
                          _showExpiryDatePicker();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Sticky Button
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: MyButton.filled(
                backgroundColor: kAppGreyButtonColor,
                textColor: kAppTextColor,
                buttonText: t.verification.form.button,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    _saveData();
                    widget.onNext();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
