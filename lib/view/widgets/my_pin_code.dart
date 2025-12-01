import 'package:flutter/material.dart';

import 'package:pinput/pinput.dart';

import '../../constant/app_colors.dart';



class MyPinCode extends StatefulWidget {
  final Function(String) onChanged;
  final Function(String) onCompleted;
  final Color? color;

  const MyPinCode({
    super.key,
    required this.onChanged,
    required this.onCompleted,
    this.color,
  });

  @override
  State<MyPinCode> createState() => _MyPinCodeState();
}

class _MyPinCodeState extends State<MyPinCode> {
  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(

      width: 35,
      height: 36,
      margin: EdgeInsets.all(3),
      textStyle: TextStyle(
          fontSize: 12,
          color: widget.color ?? kAppTextColor,
          fontWeight: FontWeight.w700,
         ),
      decoration: BoxDecoration(
        color: kAppBGColor,
        border:Border.all(color:kAppBorderColor),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border:Border.all(color:kAppBorderColor),
        color: kAppBGColor,
      ),
    );

    return Pinput(
      length: 6,
      mainAxisAlignment:MainAxisAlignment.spaceEvenly,
      animationDuration: Duration(milliseconds:300),
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      obscureText:true,
      obscuringWidget:Container(
        height:4,width:4,
        decoration:BoxDecoration(
          shape:BoxShape.circle,
          color:kAppPrimaryColor
        ),
      ),
      pinAnimationType:PinAnimationType.slide,
      submittedPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: kAppPrimaryColor, width: 1),
        ),
      ),
      errorPinTheme:  defaultPinTheme.copyWith(
        textStyle: TextStyle(
          fontSize: 18,
          color:kAppTextColor,
          fontWeight: FontWeight.w400,
        ),
        decoration: BoxDecoration(

          borderRadius: BorderRadius.circular(10),

          border: Border.all(color:kAppBorderColor, width: 1),
        ),
      ),
      // validator: (s) {
      //   return s == '2222' ? null : 'Invalid Code';
      // },
      onChanged: widget.onChanged,
      onCompleted: widget.onCompleted,
    );
  }
}
