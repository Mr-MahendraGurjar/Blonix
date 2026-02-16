import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../constant/app_colors.dart';

class MyPinCode4 extends StatefulWidget {
  final Function(String) onChanged;
  final Function(String) onCompleted;
  final Color? color;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  /// When false, system keyboard is hidden (use with custom keypad).
  final bool useNativeKeyboard;

  const MyPinCode4({
    super.key,
    required this.onChanged,
    required this.onCompleted,
    this.color,
    this.controller,
    this.validator,
    this.obscureText = true,
    this.useNativeKeyboard = true,
  });

  @override
  State<MyPinCode4> createState() => _MyPinCode4State();
}

class _MyPinCode4State extends State<MyPinCode4> {
  @override
  Widget build(BuildContext context) {
    double width = (MediaQuery.of(context).size.width - 60) / 5;
    final defaultPinTheme = PinTheme(
      width: width,
      height: 45,
      margin: EdgeInsets.all(3),
      textStyle: TextStyle(
        fontSize: 18,
        color: widget.color ?? kAppTextColor,
        fontWeight: FontWeight.w700,
      ),
      decoration: BoxDecoration(
        color: kAppBGColor,
        border: Border.all(color: kAppBorderColor),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAppPrimaryColor, width: 1.5),
        color: kAppBGColor,
      ),
    );

    return Pinput(
      length: 4,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      animationDuration: Duration(milliseconds: 300),
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      obscureText: widget.obscureText,
      useNativeKeyboard: widget.useNativeKeyboard,
      obscuringWidget: Container(
        height: 8,
        width: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: kWhiteColor,
        ),
      ),
      pinAnimationType: PinAnimationType.slide,
      submittedPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kAppPrimaryColor, width: 1.5),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyWith(
        textStyle: TextStyle(
          fontSize: 18,
          color: kAppTextColor,
          fontWeight: FontWeight.w400,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.red, width: 1.5),
        ),
      ),
      validator: widget.validator,
      controller: widget.controller,
      onChanged: widget.onChanged,
      onCompleted: widget.onCompleted,
    );
  }
}
