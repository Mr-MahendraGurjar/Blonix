import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constant/app_colors.dart';
import 'my_text_widget.dart';

class CustomDropDown extends StatefulWidget {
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
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  late final ValueNotifier<String?> _valueNotifier;

  @override
  void initState() {
    super.initState();
    _valueNotifier = ValueNotifier<String?>(_selectedToNullable(widget.selectedValue));
  }

  @override
  void didUpdateWidget(CustomDropDown oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = _selectedToNullable(widget.selectedValue);
    if (_valueNotifier.value != next) {
      _valueNotifier.value = next;
    }
  }

  String? _selectedToNullable(String selected) =>
      selected == widget.hint ? null : selected;

  @override
  void dispose() {
    _valueNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        MoveEffect(
          curve: Curves.ease,
          duration: const Duration(milliseconds: 500),
          transformHitTests: false,
        ),
      ],
      child: Padding(
        padding: EdgeInsets.only(bottom: widget.mBottom ?? 16),
        child: FormField<String>(
          initialValue: widget.selectedValue,
          validator: widget.validator,
          builder: (FormFieldState<String> state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.showLabel && widget.label != null) ...[
                  MyText(
                    text: widget.label!,
                    size: 12,
                    color: kAppGreyColor,
                    weight: FontWeight.w500,
                  ),
                  const SizedBox(height: 4),
                ],
                DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    valueListenable: _valueNotifier,
                    hint: MyText(
                      text: widget.hint,
                      size: 12,
                      color: kAppTextColor,
                      weight: FontWeight.w400,
                    ),
                    items: widget.items
                        .map(
                          (item) => DropdownItem<String>(
                            value: item.toString(),
                            height: 48,
                            child: MyText(
                              text: item.toString(),
                              size: 12,
                              color: kAppTextColor,
                              weight: FontWeight.w500,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      _valueNotifier.value = value;
                      final fieldValue = value ?? widget.hint;
                      state.didChange(fieldValue);
                      widget.onChanged(value ?? widget.hint);
                    },
                    iconStyleData: const IconStyleData(iconSize: 0),
                    isDense: true,
                    isExpanded: false,
                    menuItemStyleData: const MenuItemStyleData(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      elevation: 1,
                      maxHeight: 300,
                      offset: const Offset(0, -8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: kAppPrimaryColor.withValues(alpha: 0.1),
                        ),
                        borderRadius: BorderRadius.circular(12),
                        color: kAppBGColor,
                      ),
                    ),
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
                              text: widget.selectedValue == widget.hint
                                  ? widget.hint
                                  : widget.selectedValue,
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
                  ),
                ),
                if (state.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 5, left: 16),
                    child: Text(
                      state.errorText!,
                      style: const TextStyle(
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
