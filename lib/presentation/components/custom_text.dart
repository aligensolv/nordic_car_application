import 'package:flutter/material.dart';

import '../../core/helpers/theme_helper.dart';

class HeadlineText extends StatelessWidget {
  final String text;
  const HeadlineText(this.text,{super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: ThemeHelper.textColor, // Dark blue color
        fontSize: 24,
        fontWeight: FontWeight.bold,
      )
    );
  }
}

class NormalText extends StatelessWidget {
  final String text;
  const NormalText(this.text,{super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: ThemeHelper.textColor, // Dark blue color
      )
    );
  }
}