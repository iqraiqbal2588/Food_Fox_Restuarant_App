import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../Constants/app-colors.dart';



class CustomEasyLoading {
  static void init() {
    EasyLoading.instance
      ..indicatorType = EasyLoadingIndicatorType.threeBounce
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorSize = 30.0
      ..radius = 10.0
      ..progressColor = Colors.white
      ..backgroundColor = Colors.transparent
      ..indicatorColor = Colors.white
      ..textColor = Colors.white
      ..textStyle = TextStyle(fontSize: 16.0, color: Colors.white)
      ..maskColor = Colors.black.withOpacity(0.5)
      ..userInteractions = false
      ..dismissOnTap = true;
  }

  static void show() {
    EasyLoading.show(
      status: 'Loading...',
      indicator: const CircularProgressIndicator(
        color: AppColors.appcolor,
      ),
    );
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }
}