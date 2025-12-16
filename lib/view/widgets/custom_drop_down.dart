import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constant/app_colors.dart';
import 'my_text_widget.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    this.label,
    required this.hint,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.mBottom,
    this.showLabel = true,
    this.validator,
  });

  final List<dynamic> items;
  final String selectedValue;
  final ValueChanged<dynamic> onChanged;
  final String hint;
  final String? label;
  final double? mBottom;
  final bool showLabel;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        MoveEffect(
          curve: Curves.ease,
          duration: Duration(milliseconds: 500),
          transformHitTests: false,
        ),
      ],
      child: Padding(
        padding: EdgeInsets.only(bottom: mBottom ?? 16),
        child: FormField<String>(
          initialValue: selectedValue,
          validator: validator,
          builder: (FormFieldState<String> state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonHideUnderline(
                  child: DropdownButton2(
                    autofocus: true,
                    items: items
                        .map(
                          (item) => DropdownMenuItem<dynamic>(
                            value: item,
                            child: MyText(
                              text: item,
                              size: 12,
                              color: kAppTextColor,
                              weight: FontWeight.w500,
                            ),
                          ),
                        )
                        .toList(),
                    value: selectedValue == hint ? null : selectedValue,
                    onChanged: (value) {
                      state.didChange(value.toString());
                      onChanged(value);
                    },
                    iconStyleData: IconStyleData(iconSize: 0),
                    isDense: true,
                    isExpanded: false,
                    customButton: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: state.hasError ? Colors.red : kAppGreyColor,
                        ),
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 18, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              text: selectedValue == hint
                                  ? hint
                                  : selectedValue,
                              size: 12,
                              weight: FontWeight.w400,
                              color: kAppTextColor,
                            ),
                            Icon(
                              Icons.arrow_drop_down_outlined,
                              color: kAppTextColor,
                              size: 28,
                            ),
                          ],
                        ),
                      ),
                    ),
                    menuItemStyleData: MenuItemStyleData(
                      height: 48,
                      padding: EdgeInsets.symmetric(horizontal: 18),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      elevation: 1,
                      maxHeight: 300,
                      offset: Offset(0, -8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: kAppPrimaryColor.withValues(alpha: 0.1),
                        ),
                        borderRadius: BorderRadius.circular(12),
                        color: kAppBGColor,
                      ),
                    ),
                  ),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 5, left: 16),
                    child: Text(
                      state.errorText!,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
