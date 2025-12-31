import 'package:flutter/material.dart';

class ThemeHelper {
  static Color primaryColor = Color(0xFF33658A);
  static Color secondaryColor = Color(0xFFF6AE2D);
  static Color accentColor = Color(0xFFF3DFA2);

  static Color textColor = Colors.blue[900]!;

  static Color dangerColor = Color(0xFFBB4430);
  static Color successColor = Colors.green;
  static Color infoColor = Color(0xFF212121);

  static final ThemeData _theme = ThemeData(
    scaffoldBackgroundColor: Colors.grey[200],
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: primaryColor,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(primaryColor), // Background color for elevated buttons
        foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
        ),
        elevation: MaterialStateProperty.all<double>(0.0),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: MaterialStateColor.resolveWith((states) => secondaryColor), 
      checkColor: MaterialStateColor.resolveWith((states) => primaryColor),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2)
      ),
      
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );

  static ThemeData get theme => _theme;
}

