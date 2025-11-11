import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_fox/View/splash-screen.dart';
import 'package:get/get.dart';


import 'package:xor_encryption/xor_encryption.dart';

import '../Constants/app-colors.dart';
import '../Model/user-model.dart';
import '../View/BottomNavBar/buttom-nav-bar.dart';



class AuthService {
  String secret = 'GcyGHmMaeqRQQhfLlboKq296592F4wFFOY'; // Replace with your secret key
  String encrypted = '';
  String decrypted = '';
  final FirebaseAuth _auth = FirebaseAuth.instance;



  String encryptPassword(String password) {
    return XorCipher().encryptData(password, secret);
  }

  Future<void> signIn(BuildContext context,
      GlobalKey<FormState> formKey,
      TextEditingController emailController,
      TextEditingController passwordController,) async {
    if (formKey.currentState!.validate()) {
      try {
        showDialog(
          context: context,
          builder: (context) =>
          const CupertinoAlertDialog(
            title: Center(
              child: CircularProgressIndicator(
                color: AppColors.appcolor,
              ),
            ),
          ),
        );

        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainScreen()),);


        Get.snackbar(
          "Success",
          "Successfully Logged In",
          backgroundColor: AppColors.appcolor, // Use a static color
          colorText: Colors.white,
        );



      } on FirebaseAuthException catch (e) {
        Navigator.of(context).pop();
        handleLoginError(e, context, emailController, passwordController);
      }
    } else {
      // Show validation error message
      showDialog(
        context: context,
        builder: (context) =>
            CupertinoAlertDialog(
              title: Text(
                "Validation Error",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 11.sp,
                ),
              ),
              content: Text(
                "Please fill in all the required fields.",
                style: TextStyle(
                  color: AppColors.appcolor,
                  fontSize: 11.sp,
                ),
              ),
              actions: <Widget>[
                CupertinoDialogAction(
                  child: const Text(
                    "Ok",
                    style: TextStyle(color: AppColors.appcolor),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
      );
    }
  }

  Future<void> handleLoginError(FirebaseAuthException e,
      BuildContext context,
      TextEditingController emailController,
      TextEditingController passwordController,) async {
    String messageToDisplay;
    switch (e.code) {
      case 'user-not-found':
        messageToDisplay = 'No user found for that email.';
        emailController.clear();
        passwordController.clear();
        break;

      case 'invalid-email':
        messageToDisplay = 'The email you entered is invalid.';
        emailController.clear();
        break;

      case 'wrong-password':
        messageToDisplay = 'Wrong password provided for that user.';
        passwordController.clear();
        break;

      default:
        messageToDisplay =
        'Login failed. Please check your credentials and try again.';
        break;
    }

    showDialog(
      context: context,
      builder: (context) =>
          CupertinoAlertDialog(
            title: Text(
              "Log In Failed",
              style: TextStyle(
                color: Colors.black,
                fontSize: 11.sp,
              ),
            ),
            content: Text(
              messageToDisplay,
              style: TextStyle(
                color: AppColors.appcolor,
                fontSize: 11.sp,
              ),
            ),
            actions: <Widget>[
              CupertinoDialogAction(
                child: Text(
                  "Ok",
                  style: TextStyle(
                    color: AppColors.appcolor,
                    fontSize: 11.sp,
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
    );
  }


  Future<void> signUp(BuildContext context,
      GlobalKey<FormState> formKey,
      TextEditingController emailController,
      TextEditingController passwordController,
      TextEditingController nameController) async {
    if (formKey.currentState!.validate()) {
      try {
        showDialog(
          context: context,
          builder: (context) {
            return const CupertinoAlertDialog(
              title: Center(
                child: CircularProgressIndicator(
                  color: AppColors.appcolor,
                ),
              ),
            );
          },
        );

        UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text);

        UserModel user = UserModel(
          id: userCredential.user!.uid,
          name: nameController.text,
          email: emailController.text,
          password: passwordController.text,
          // You can add other fields like profile, about, etc. if needed
        );

        // Save user data to Firestore
        await FirebaseFirestore.instance.collection('users').doc(user.id).set(user.toMap());

        Navigator.of(context).pop(); // Close the loading dialog

        Get.snackbar(
          "Success",
          "Your Account Is Created, You Can LogIn Now",
          backgroundColor: AppColors.appcolor, // Use a static color
          colorText: Colors.white,
        );

        // Show success dialog
        showDialog(
          context: context,
          builder: (context) => CupertinoAlertDialog(
            title: const Text(
              "Sign Up Succeeded",
              style: TextStyle(color: Colors.black),
            ),
            content: const Text(
              "Your Account Is Created, You Can LogIn Now",
              style: TextStyle(color: AppColors.appcolor),
            ),
            actions: <Widget>[
              CupertinoDialogAction(
                child: const Text(
                  "Ok",
                  style: TextStyle(color: Colors.black),
                ),
                onPressed: () {
                  Navigator.pop(context); // Close the success dialog
                  Navigator.pop(context); // Close the sign up dialog
                  // Navigate to home screen or wherever you want
                },
              ),
            ],
          ),
        );
      } on FirebaseAuthException catch (e) {
        handleSignError(e, context);
      }
    } else {
      // Show validation error message
      showDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text(
            "Validation Error",
            style: TextStyle(color: Colors.black),
          ),
          content: const Text(
            "Please fill in all the required fields.",
            style: TextStyle(color: AppColors.appcolor),
          ),
          actions: <Widget>[
            CupertinoDialogAction(
              child: const Text(
                "Ok",
                style: TextStyle(color: Colors.black),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      );
    }
  } Future<void>  handleSignError (FirebaseAuthException e,
      BuildContext context,) async {
    String messageToDisplay;
    switch (e.code) {
      case "email-already-in-use":
        messageToDisplay = "This Email is already in use";
        break;

      case "invalid-email":
        messageToDisplay = "This Email you entered is Invalid";
        break;

      case "operation-not-allowed":
        messageToDisplay = "This operation is not allowed";
        break;

      case "weak-password":
        messageToDisplay = "The password you entered is too weak";
        break;

      default:
        messageToDisplay = "An Unknown Error Occurred";
        break;
    }
    showDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
            title: const Text(
              "Sign Up Failed",
              style: TextStyle(color: Colors.black),
            ),
            content: Text(messageToDisplay,
                style: const TextStyle(color: AppColors.appcolor)),
            actions: <Widget>[
              CupertinoDialogAction(
                child: const Text(
                  "Ok",
                  style: TextStyle(color: Colors.black),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
              )
            ]));
  }


}