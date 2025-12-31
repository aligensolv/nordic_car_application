import 'package:flutter/material.dart';

import '../constants/snackbar_values.dart';
import '../helpers/theme_helper.dart';


  SnackBar SuccessSnackbar(String message) {
    return SnackBar(
      content: Padding(
        padding: snackbarContentPadding,
        child: Text(
          message,
          style: snackbarTextStyle,
        ),
      ),
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: ThemeHelper.successColor,
      behavior: SnackBarBehavior.floating,
    );
  }

SnackBar ErrorSnackbar(String message) {
  return SnackBar(
      content: Padding(
        padding: snackbarContentPadding,
        child: Text(
          message,
          style: snackbarTextStyle,
        ),
      ),
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: ThemeHelper.dangerColor,
      behavior: SnackBarBehavior.floating,
    );
}

SnackBar InfoSnackbar(String message) {
  return SnackBar(
      content: Padding(
        padding: snackbarContentPadding,
        child: Text(
          message,
          style: snackbarTextStyle,
        ),
      ),
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: ThemeHelper.infoColor,
      behavior: SnackBarBehavior.floating,
    );
}