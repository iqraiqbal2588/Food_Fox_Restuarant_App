import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Constants/app-colors.dart';
import '../../../Services/auth-service.dart';
import '../../../Widgets/custombutton.dart';
import '../../../Widgets/snackbar.dart';
import '../../../Widgets/text-form.dart';
import '../forget-password.dart';


class create_account_tab extends StatefulWidget {
  const create_account_tab({super.key});

  @override
  State<create_account_tab> createState() => _create_account_tabState();
}

class _create_account_tabState extends State<create_account_tab> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();
  final AuthService _authService = AuthService();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w, right: 20.w),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(
                height: 30.h,
              ),
              TextFormFieldWidget(
                hintText: "Please enter full name",
                headingText: "Full Name",
                maxLines: 1,
                textInputType: TextInputType.emailAddress,
                controller: _nameController,
                actionKeyboard: TextInputAction.next,
                autoFocus: false,
              ),
              SizedBox(
                height: 15.h,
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
                height: 15.h,
              ),
              TextFormFieldWidget(
                hintText: "Please enter your password",
                headingText: "Password",
                maxLines: 1,
                obscureText: true,
                textInputType: TextInputType.emailAddress,
                controller: _passwordController,
                actionKeyboard: TextInputAction.next,
                autoFocus: false,
              ),
              SizedBox(
                height: 25.h,
              ),
              TextFormFieldWidget(
                hintText: "Please Confirm your password",
                headingText: "Confirm password",
                maxLines: 1,
                obscureText: true,
                textInputType: TextInputType.emailAddress,
                controller: _confirmPasswordController,
                actionKeyboard: TextInputAction.next,
                autoFocus: false,
              ),
              SizedBox(
                height: 25.h,
              ),
              Padding(
                padding: EdgeInsets.only(left: 25.w, right: 25.w),
                child: Column(
                  children: [
                    custom_button(
                        label: "Registration",
                        backgroundcolor: AppColors.appcolor,
                        textcolor: AppColors.creamycolor,
                        function: () {
                          if (_emailController.text.toString().isEmpty) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content: "Please enter your email.");
                          } else if (!RegExp(
                              r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$')
                              .hasMatch(_emailController.text.toString())) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content: "Please enter a valid email.");
                          }
                          if (_passwordController.text.toString().isEmpty) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content: "Please enter your current password");
                          } else if (_passwordController.text
                              .toString()
                              .isEmpty) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content: 'Please enter your new password');
                          }

                          // Check for minimum password length (adjust as needed)
                          if (_passwordController.text.toString().length < 6) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content:
                                'Password must be at least 6 characters long');
                          }

                          // Check for special characters (adjust as needed)
                          if (!_passwordController.text.toString().contains(
                              RegExp(r'[!@#\$%^&*()_+{}|:;<>,.?~]'))) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content:
                                "Password must contain at least one special character");
                          } else if (_confirmPasswordController.text
                              .toString()
                              .isEmpty) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content: "Enter you new password again");
                          }
                          if (_passwordController.text.toString() !=
                              _confirmPasswordController.text.toString()) {
                            return SnackbarUtils().showSnackBar(
                                context: context,
                                content: "Password Do Not Match");
                          }
                          _authService.signUp(
                            context,
                            _formKey,
                            _emailController,
                            _passwordController,
                            _nameController,
                          );
                        }),
                    SizedBox(
                      height: 15.h,
                    ),
                    custom_button_icon(
                      label: "Sign up with Google",
                      backgroundcolor: AppColors.creamycolor,
                      textcolor: AppColors.appcolor,
                      function: () {},
                      svgPath: 'assets/google-icon.svg',
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}