import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xff003e75);
  static const Color secondaryColor = Color.fromRGBO(32, 67, 89, 1);
  static const Color lightTextColor = Color(0xff6E6D7A);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color darkGrey = Color(0xFF717171);
  static const Color redColor = Color(0xffDC3545);
  static const Color textColor = Color(0xff393939);
  static const Color borderColor = Color(0xFFE6E6E6);

  static const String graphPrimaryColorString = "#FF3F34";

  Color hexToColor(String? hexColor) {
    hexColor ??= graphPrimaryColorString;
    if (hexColor.startsWith('#')) {
      hexColor = hexColor.substring(1);
    }
    int colorInt = int.tryParse(hexColor, radix: 16) ?? 5141177;
    colorInt = 0xFF000000 | colorInt;
    return Color(colorInt);
  }
}
