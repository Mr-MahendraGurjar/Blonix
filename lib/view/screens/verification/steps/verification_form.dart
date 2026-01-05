import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/i18n/strings.g.dart';
import 'package:blonix/providers/verification_provider.dart'; // Import provider
import 'package:blonix/view/widgets/custom_drop_down.dart';
import 'package:blonix/view/widgets/my_button.dart';
import 'package:blonix/view/widgets/my_text_field.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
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

  String _selectedNationality = "";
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

    _selectedNationality = state.nationality ?? "";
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

  void _saveData() {
    ref
        .read(verificationProvider.notifier)
        .updateFormData(
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          dob: _dateController.text,
          nationality: _selectedNationality,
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

                      // Nationality Dropdown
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
                          CustomDropDown(
                            hint: t.verification.form.hint.nationality,
                            items: [
                              "India",
                              "Nigeria",
                              "Ghana",
                              "Kenya",
                              "Uganda",
                              "South Africa",
                              "Tanzania",
                              "Rwanda",
                              "United States",
                              "United Arab Emirates",
                              "United Kingdom",
                            ],
                            selectedValue: _selectedNationality.isEmpty
                                ? t.verification.form.hint.nationality
                                : _selectedNationality,
                            onChanged: (val) {
                              setState(() {
                                _selectedNationality = val.toString();
                              });
                            },
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  value ==
                                      t.verification.form.hint.nationality) {
                                return "Please select Nationality";
                              }
                              return null;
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
