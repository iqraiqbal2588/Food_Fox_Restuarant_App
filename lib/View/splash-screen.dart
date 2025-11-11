import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart' show SpinKitDualRing;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

import '../Constants/app-colors.dart' show AppColors;
import '../Constants/app-images.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appcolor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo
            SizedBox(
              height: 250.h,
              width: 250.w,
              child: SvgPicture.asset(AppImages.appLogo),
            ),

            SizedBox(height: 30.h),

            // Animated "FoodFox" text
            AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(
                  'FoodFox',
                  textStyle: TextStyle(
                    fontSize: 36.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                  speed: const Duration(milliseconds: 150),
                ),
              ],
              totalRepeatCount: 1,
              pause: const Duration(milliseconds: 500),
              displayFullTextOnTap: true,
              stopPauseOnTap: true,
            ),

            SizedBox(height: 80.h),

            const SpinKitDualRing(
              color: Colors.white,
              size: 32.0,
            ),
          ],
        ),
      ),
    );
  }
}
