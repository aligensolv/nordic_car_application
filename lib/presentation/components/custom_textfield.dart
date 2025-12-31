import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  IconData? prefixIcon;
  final TextEditingController controller;
  final bool obscureText;
  TextInputType? keyboardType;

  CustomTextField({
    Key? key,
    required this.labelText,
    this.prefixIcon,
    this.keyboardType,
    required this.controller,
    this.obscureText = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      obscureText: obscureText,
    );
  }
}

