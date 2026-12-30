import 'package:flutter/material.dart';

class MySnackBar {
  const MySnackBar._();

  static void showSuccess(BuildContext context, String message) {
    _show(context, message, const Color(0xFF142D2B));
  }

  static void showError(BuildContext context, String message) {
    _show(context, message, const Color(0xFFC62828));
  }

  static void showInfo(BuildContext context, String message) {
    _show(context, message, const Color(0xFF526B68));
  }

  static void _show(BuildContext context, String message, Color backgroundColor) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(
              fontFamily: 'Poppins',
              color: Color(0xFFF5F0E6),
            ),
          ),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
  }
}
