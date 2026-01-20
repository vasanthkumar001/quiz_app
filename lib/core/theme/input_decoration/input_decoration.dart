import 'package:flutter/material.dart';

class AppInputDecoration {
  static InputDecorationThemeData darkInputDecoration =
      InputDecorationThemeData(
        contentPadding: EdgeInsets.all(20),
        // floatingLabelBehavior: FloatingLabelBehavior.never,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 3),
          borderRadius: BorderRadius.circular(15),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300, width: 3),
          borderRadius: BorderRadius.circular(15),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300, width: 3),
          borderRadius: BorderRadius.circular(15),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300, width: 3),
          borderRadius: BorderRadius.circular(15),
        ),
      );
}
