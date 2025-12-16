import 'package:flutter/material.dart';

import 'package:pinput/pinput.dart';

import '../../constant/app_colors.dart';

class MyPinCode extends StatefulWidget {
  final Function(String) onChanged;
  final Function(String) onCompleted;
  final Color? color;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const MyPinCode({
    super.key,
    required this.onChanged,
    required this.onCompleted,
    this.color,
    this.controller,
    this.validator,
  });

  @override
  State<MyPinCode> createState() => _MyPinCodeState();
}

class _MyPinCodeState extends State<MyPinCode> {
  @override
  Widget build(BuildContext context) {
    double width = (MediaQuery.of(context).size.width - 60) / 7;
    final defaultPinTheme = PinTheme(
      width: width,
      height: width,
      margin: EdgeInsets.all(3),
      textStyle: TextStyle(
        fontSize: 12,
        color: widget.color ?? kAppTextColor,
        fontWeight: FontWeight.w700,
      ),
      decoration: BoxDecoration(
        color: kAppBGColor,
        border: Border.all(color: kAppBorderColor),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kAppBorderColor),
        color: kAppBGColor,
      ),
    );

    return Pinput(
      length: 6,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      animationDuration: Duration(milliseconds: 300),
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      obscureText: false,
      obscuringWidget: Container(
        height: 4,
        width: 4,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: kAppPrimaryColor,
        ),
      ),
      pinAnimationType: PinAnimationType.slide,
      submittedPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: kAppPrimaryColor, width: 1),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyWith(
        textStyle: TextStyle(
          fontSize: 18,
          color: kAppTextColor,
          fontWeight: FontWeight.w400,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),

          border: Border.all(color: Colors.red, width: 1),
        ),
      ),
      validator: widget.validator,
      controller: widget.controller,
      onChanged: widget.onChanged,
      onCompleted: widget.onCompleted,
    );
  }
}
