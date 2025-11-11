import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide Trans;
import 'package:get/get_core/src/get_main.dart';

import '../../../Constants/app-colors.dart';
import '../../../Widgets/custombutton.dart';
import '../../../Widgets/easy-loading.dart';
import '../../../Widgets/text-form.dart';


class forgot_password_tab extends StatefulWidget {
  const forgot_password_tab({super.key});

  @override
  State<forgot_password_tab> createState() => _forgot_password_tabState();
}

class _forgot_password_tabState extends State<forgot_password_tab> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FirebaseAuth auth = FirebaseAuth.instance;

  final TextEditingController _emailController = TextEditingController();
  final FirebaseFirestore fire = FirebaseFirestore.instance;

  Future<String> forgotPassword(String email) async {
    CustomEasyLoading.show();
    try {
      final userQuery =
      await fire.collection('users').where('email', isEqualTo: email).get();
      if (userQuery.docs.isEmpty) {
        CustomEasyLoading.dismiss();

        Get.snackbar('Forgot Password Request Failed'.tr(),
            'User not found.'.tr());
        return 'User not found';
      }
      await auth.sendPasswordResetEmail(email: email);
      CustomEasyLoading.dismiss();

      Get.snackbar('Forgot Password Request Success'.tr(),
          'Check your Gmail we send a reset password link on it.'.tr());
      return 'Password reset email sent to $email';
    } catch (e) {
      print('Error sending password reset email: $e');
      CustomEasyLoading.dismiss();

      Get.snackbar('Forgot Password Request Failed'.tr(),
          'User not found.'.tr());

      return 'Error';
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w, right: 20.w),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                height: 50.h,
              ),
              TextFormFieldWidget(
                hintText: "Please enter email address",
                headingText: "Email Address",
                maxLines: 1,
                textInputType: TextInputType.emailAddress,
                controller: _emailController,
                actionKeyboard: TextInputAction.next,
                autoFocus: false,
              ),

              SizedBox(
                height: 45.h,
              ),
              custom_button(
                  label: "Generate link",
                  backgroundcolor: AppColors.appcolor,
                  textcolor: Colors.white,
                  function: () async {
                    await forgotPassword(_emailController.text);

                  })
            ],
          ),
        ),
      ),
    );
  }
}