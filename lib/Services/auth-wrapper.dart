import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:food_fox/View/BottomNavBar/buttom-nav-bar.dart';

import '../View/Authentication/registration-screen.dart';
import '../View/HomeScreen/homescreen.dart';
import '../View/OnBoardingScreen/onboardingscreens.dart';
import '../View/splash-screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }

        User? user = authSnapshot.data;

        if (user == null) {
          return OnBoardingScreen();
        }

        return FutureBuilder<DocumentSnapshot>(
          future: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get(),
          builder: (context, fireSnapshot) {
            if (fireSnapshot.connectionState == ConnectionState.waiting) {
              return const SplashScreen();
            }

            if (fireSnapshot.hasError) {
              return Center(child: Text("Error loading user data"));
            }

            if (!fireSnapshot.hasData || !fireSnapshot.data!.exists) {
              return registration_screen();
            }

            return MainScreen();
          },
        );
      },
    );
  }
}
