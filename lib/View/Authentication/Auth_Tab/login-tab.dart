import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Constants/app-colors.dart';
import '../../../Services/auth-service.dart';
import '../../../Widgets/custombutton.dart';
import '../../../Widgets/snackbar.dart';
import '../../../Widgets/text-form.dart';
import '../forget-password.dart';



class login_tab extends StatefulWidget {
  const login_tab({super.key});

  @override
  State<login_tab> createState() => _login_tabState();
}

class _login_tabState extends State<login_tab> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailController.clear();
    _passwordController.clear();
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
                height: 10.h,
              ),
              GestureDetector(
                onTap: () async {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ForgotPasswordScreen()));
                },
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12.sp,
                      color: AppColors.appcolor),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Padding(
                padding: EdgeInsets.only(left: 25.w, right: 25.w),
                child: Column(
                  children: [
                    custom_button(
                        label: "Login",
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
                                content: "Please enter your password");
                          }
                          _authService.signIn(
                            context,
                            _formKey,
                            _emailController,
                            _passwordController,
                          );
                        }),
                    SizedBox(
                      height: 15.h,
                    ),
                    custom_button_icon(
                      label: "Sign up with Google",
                      backgroundcolor: Colors.white,
                      textcolor: Colors.black,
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