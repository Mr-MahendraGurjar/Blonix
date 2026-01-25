import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constant/app_colors.dart';
import 'my_text_widget.dart';

// ignore: must_be_immutable
class MyTextField extends StatefulWidget {
  const MyTextField({
    super.key,
    this.controller,
    this.hint,
    this.onChanged,
    this.isObSecure = false,
    this.marginBottom = 16.0,
    this.marginTop = 0,
    this.maxLines,
    this.maxLength,
    this.isFilled = false,
    this.filledColor,
    this.focusedFilledColor,
    this.fhintColor,
    this.hintColor,
    this.bordercolor,
    this.isright,
    this.radius = 8,
    this.prefixIcon,
    this.suffixtext,
    this.suffixIcon,
    this.suffixTap,
    this.keyboardType,
    this.showFlag,
    this.labelColor,
    this.labelWeight,
    this.validator,
    this.label,
    this.textColor,
    this.isoptional = false,
    this.fbordercolor,
    this.focusedLabelColor,
    this.useCountryCodePicker = false,
    this.useOutlinedBorder = true,
    this.autovalidateMode,
    this.onTap,
    this.readOnly,
    this.textInputAction,
    this.borderRadius
  });

  final String? hint, suffixtext, label;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final AutovalidateMode? autovalidateMode;
  final BorderRadius? borderRadius;
  final bool? isObSecure,
      isoptional,
      isFilled,
      isright,
      useCountryCodePicker,
      showFlag,
      useOutlinedBorder;
  final double? marginBottom, marginTop;
  final int? maxLines;
  final int? maxLength;
  final double? radius;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Color? filledColor,
      focusedFilledColor,
      focusedLabelColor,
      hintColor,
      bordercolor,
      fbordercolor,
      fhintColor,
      textColor,
      labelColor;
  final FontWeight? labelWeight;
  final TextInputType? keyboardType;
  final VoidCallback? suffixTap;
  final VoidCallback? onTap;
  final bool? readOnly;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;

  @override
  MyTextFieldState createState() => MyTextFieldState();
}

class MyTextFieldState extends State<MyTextField> {
  late FocusNode _focusNode;
  final ValueNotifier<bool> _focusNotifier = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _focusNotifier.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    _focusNotifier.value = _focusNode.hasFocus;
  }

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
        padding: EdgeInsets.only(bottom: widget.marginBottom!),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.label != null && widget.label!.isNotEmpty) ...[
              MyText(
                text: widget.label ?? "",
                weight: FontWeight.w500,
                color: kAppGreyColor,
                size: 12,
                fontFamily: "Raleway",
              ),
              SizedBox(height: 4),
            ],
            ValueListenableBuilder(
              valueListenable: _focusNotifier,
              builder: (_, isFocused, child) {
                return TextFormField(
                  autovalidateMode: widget.autovalidateMode,
                  cursorColor: kAppPrimaryColor,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  maxLines: widget.maxLines ?? 1,
                  maxLength: widget.maxLength,
                  controller: widget.controller,
                  onChanged: widget.onChanged,
                  obscureText: widget.isObSecure!,
                  obscuringCharacter: '*',
                  onTap: widget.onTap,
                  readOnly: widget.readOnly ?? false,
                  onTapOutside: (event) => _focusNode.unfocus(),
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.textColor ?? kAppTextColor,
                    fontWeight: FontWeight.w400,
                  ),
                  validator: widget.validator,
                  textAlign: widget.isright == true
                      ? TextAlign.right
                      : TextAlign.left,
                  focusNode: _focusNode,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(
                      left: 18,
                      right: 18,
                      top: widget.marginTop!,
                    ),
                    hintStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: isFocused
                          ? widget.focusedLabelColor ?? kAppGreyColor
                          : widget.labelColor ?? Color(0xffD0D0D0),
                    ),
                    prefixIcon: widget.prefixIcon,
                    suffixIcon: widget.suffixIcon != null
                        ? GestureDetector(
                            onTap: widget.suffixTap,
                            child: widget.suffixIcon,
                          )
                        : null,
                    hintText: widget.hint,
                    filled: false,
                    fillColor: isFocused
                        ? widget.focusedFilledColor ?? kWhiteColor
                        : widget.filledColor ?? kWhiteColor,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: widget.fbordercolor ?? Color(0xffEDF1F3),
                        width: 0.6,
                      ),
                      borderRadius: widget.borderRadius ?? BorderRadius.circular(widget.radius ?? 10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: widget.fbordercolor ?? kAppPrimaryColor,
                        width: 0.8,
                      ),
                      borderRadius: widget.borderRadius ?? BorderRadius.circular(widget.radius ?? 10),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red, width: 0.6),
                      borderRadius: widget.borderRadius ?? BorderRadius.circular(widget.radius ?? 10),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red, width: 0.8),
                      borderRadius: widget.borderRadius ?? BorderRadius.circular(widget.radius ?? 10),
                    ),
                    errorStyle: TextStyle(
                      height: 0,
                      fontSize: 0,
                    ), // Hide default error text
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
