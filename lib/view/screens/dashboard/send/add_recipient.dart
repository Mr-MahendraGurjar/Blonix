import 'package:flutter/material.dart';

import '../../../../constant/app_colors.dart';
import '../../../widgets/custom_appbar.dart';
import '../../../widgets/my_button.dart';
import '../../../widgets/my_text_field.dart';
import '../../../widgets/my_text_widget.dart';
import 'send_blinox_user.dart';

class AddRecipient extends StatefulWidget {
  const AddRecipient({super.key});

  @override
  State<AddRecipient> createState() => _AddRecipientState();
}

class _AddRecipientState extends State<AddRecipient> {
  final TextEditingController recipientNameController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController swiftCodeController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  String selectedCountry = "India";
  String selectedFlag = "🇮🇳";

  final List<Map<String, String>> countries = [
    {"name": "India", "flag": "🇮🇳"},
    {"name": "United States", "flag": "🇺🇸"},
    {"name": "United Kingdom", "flag": "🇬🇧"},
    {"name": "Canada", "flag": "🇨🇦"},
    {"name": "Australia", "flag": "🇦🇺"},
    {"name": "Germany", "flag": "🇩🇪"},
    {"name": "France", "flag": "🇫🇷"},
    {"name": "Japan", "flag": "🇯🇵"},
    {"name": "China", "flag": "🇨🇳"},
    {"name": "Brazil", "flag": "🇧🇷"},
  ];

  void _showCountryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Color(0xff1A1A1A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white.withValues(alpha: 0.1),
                      width: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: "Select Country",
                      size: 16,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: countries.length,
                  padding: EdgeInsets.symmetric(vertical: 8),
                  itemBuilder: (context, index) {
                    final country = countries[index];
                    final isSelected = country['name'] == selectedCountry;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCountry = country['name']!;
                          selectedFlag = country['flag']!;
                        });
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.05)
                              : Colors.transparent,
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.white.withValues(alpha: 0.05),
                              width: 0.5,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              country['flag']!,
                              style: TextStyle(fontSize: 24),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: MyText(
                                text: country['name']!,
                                size: 15,
                                weight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            if (isSelected)
                              Icon(
                                Icons.check,
                                color: kAppPrimaryColor,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: customAppbar(context: context, title: "Add Recipient"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bank Account Header
              MyText(
                text: "Bank Account",
                size: 20,
                weight: FontWeight.w600,
                color: Colors.white,
                fontFamily: "Raleway",
              ),
              SizedBox(height: 24),

              // Country/Region Dropdown
              MyText(
                text: "Country/Region",
                weight: FontWeight.w400,
                color: kAppGreyColor,

                size: 12,
                fontFamily: "SFPRODISPLAY",
              ),
              SizedBox(height: 8),
              GestureDetector(
                onTap: _showCountryPicker,
                child: Container(
                  height: 48,
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: kAppTextColor, width: 0.6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Text(selectedFlag, style: TextStyle(fontSize: 24)),
                      SizedBox(width: 12),
                      Expanded(
                        child: MyText(
                          text: selectedCountry,
                          size: 14,
                          weight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      Icon(
                        Icons.arrow_drop_down_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),

              // Recipient Name Field
              MyTextField(
                controller: recipientNameController,
                label: "Recipient Name",
                hint: "Enter Name",
              ),

              // Bank Name Field
              MyTextField(
                controller: bankNameController,
                label: "Bank Name",
                hint: "Enter Bank Name",
              ),

              // SWIFT Code Field
              MyTextField(
                controller: swiftCodeController,
                label: "SWIFT Code",
                hint: "Enter SWIFT Code",
              ),

              // Account Number Field
              MyTextField(
                controller: accountNumberController,
                label: "Account Number",
                hint: "Enter Account Number",
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: MyButton.filled(
          buttonText: "Next",
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SentToBlonixUser()),
            );
          },
          backgroundColor: kAppGreyColor.withValues(alpha: 0.13),
          textColor: kAppTextColor,
        ),
      ),
    );
  }

  @override
  void dispose() {
    recipientNameController.dispose();
    bankNameController.dispose();
    swiftCodeController.dispose();
    accountNumberController.dispose();
    super.dispose();
  }
}
