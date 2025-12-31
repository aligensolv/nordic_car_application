import 'package:car_app/core/helpers/theme_helper.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  Color? backgroundColor;
  Color? textColor;
  final VoidCallback onPressed;

  CustomButton({
    Key? key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? ThemeHelper.primaryColor,
        minimumSize: Size(double.infinity, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        )
      ),
      child: Text(text.toUpperCase(), style: TextStyle(
        fontSize: 18,
        color: textColor ?? Colors.white
      )),
    );
  }
}
