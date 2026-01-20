import 'package:flutter/material.dart';

import 'button_theme/button_theme.dart';
import 'input_decoration/input_decoration.dart';

class AppTheme {
  static ThemeData themeData = ThemeData(
    scaffoldBackgroundColor: Colors.grey.shade100,
    inputDecorationTheme: AppInputDecoration.darkInputDecoration,
    elevatedButtonTheme: AppButtonTheme.darkElevatedButtonThemeData,
    outlinedButtonTheme: AppButtonTheme.darkOutlinedButtonThemeData,
  );
}
