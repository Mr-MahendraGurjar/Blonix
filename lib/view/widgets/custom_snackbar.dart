import 'package:blonix/constant/app_colors.dart';
import 'package:flutter/material.dart';

class CustomSnackBar {
  static void showSuccess(BuildContext context, {required String message}) {
    _show(context, message, kAppGreenColor);
  }

  static void showError(BuildContext context, {required String message}) {
    _show(context, message, kAppRedColor);
  }

  static void showInfo(BuildContext context, {required String message}) {
    _show(context, message, kAppPrimaryColor);
  }

  static void _show(
    BuildContext context,
    String message,
    Color backgroundColor,
  ) {
    final topPadding = MediaQuery.of(context).padding.top;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontFamily: "SFPRODISPLAY",
          ),
          textAlign: TextAlign.center,
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(
          top: topPadding + 10,
          left: 20,
          right: 20,
          bottom: 0,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(milliseconds: 2500),
        dismissDirection: DismissDirection.horizontal,
      ),
    );
  }
}
