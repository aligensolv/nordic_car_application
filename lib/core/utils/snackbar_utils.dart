import 'package:flutter/material.dart';
import '../widgets/snackbars.dart';

enum SnackBarType { success, failure, info }

class SnackbarUtils {
  static void showSnackbar(BuildContext context, String message, {SnackBarType type = SnackBarType.info}) {
    if(type == SnackBarType.success){
      ScaffoldMessenger.of(context).showSnackBar(SuccessSnackbar(message));
    }else if(type == SnackBarType.failure){
      ScaffoldMessenger.of(context).showSnackBar(ErrorSnackbar(message));
    }else if(type == SnackBarType.info){
      ScaffoldMessenger.of(context).showSnackBar(InfoSnackbar(message));
    }
  }
}
