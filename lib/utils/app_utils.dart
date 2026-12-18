import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shopping_app/res/colors/app_color.dart';

class AppUtils {
  AppUtils._();

  static void setSystemUI({
    Color? statusBarColor,
    Brightness? statusBarIconBrightness,
    Color? navigationBarColor,
    Brightness? navigationBarIconBrightness,
  }) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: statusBarColor ?? Colors.transparent,
        statusBarIconBrightness:
            statusBarIconBrightness ?? Brightness.dark,
        systemNavigationBarColor:
            navigationBarColor ?? Colors.transparent,
        systemNavigationBarIconBrightness:
            navigationBarIconBrightness ?? Brightness.dark,
      ),
    );
  }

  static void toastMessage(String title, Color color) {
    Fluttertoast.showToast(
      msg: title,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      backgroundColor: color,
      textColor: AppColor.textColorWhite,
      fontSize: 14,
    );
  }

  static void appDebugPrint(dynamic message) {
    if (kDebugMode) {
      log('MOM Print: \n$message');
    }
  }
}
