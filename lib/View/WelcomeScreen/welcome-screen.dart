import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_fox/Constants/app-font.dart';
import 'package:food_fox/Constants/app-images.dart';
import 'package:food_fox/View/splash-screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../Constants/app-colors.dart';
import '../../Widgets/custombutton.dart';
import '../Authentication/registration-screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              AppColors.creamycolor.withOpacity(0.3),
              AppColors.creamycolor.withOpacity(0.1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // App Logo/Title with Animation
              _buildAppTitle(),

              SizedBox(height: 30.h),

              // Main Content Card
              _buildMainContentCard(),

              SizedBox(height: 30.h),

              // Terms and Conditions
              _buildTermsText(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppTitle() {
    return Column(
      children: [
        // Animated FoodFox Logo
        Container(
          height: 80.h,
          width: 80.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.appcolor.withOpacity(0.1),
          ),
          child: Center(
            child: Text(
              "🦊",
              style: TextStyle(fontSize: 40.sp),
            ),
          ),
        )
            .animate()
            .scale(duration: 1000.ms, curve: Curves.elasticOut)
            .fadeIn(duration: 800.ms),

        SizedBox(height: 16.h),

        Text(
          "FoodFox",
          style: TextStyle(
            color: AppColors.appcolor,
            fontSize: 32.sp,
            fontWeight: FontWeight.bold,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .slideY(duration: 500.ms, begin: -0.5, end: 0),

        SizedBox(height: 8.h),

        Text(
          "Your Food Adventure Awaits",
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        )
            .animate()
            .fadeIn(duration: 800.ms, delay: 300.ms),
      ],
    );
  }

  Widget _buildMainContentCard() {
    return Animate(
      effects: [
        FadeEffect(duration: 800.ms, delay: 500.ms),
        ScaleEffect(duration: 600.ms, delay: 500.ms, begin: Offset(0.9, 0.9), end: Offset(1, 1)),
      ],
      child: Container(
        width: 340.w,
        padding: EdgeInsets.all(30.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: 2,
              offset: Offset(0, 8.h),
            ),
          ],
          border: Border.all(
            color: AppColors.creamycolor.withOpacity(0.3),
            width: 1.w,
          ),
        ),
        child: Column(
          children: [
            // Illustration
            _buildIllustration(),

            SizedBox(height: 30.h),

            // Welcome Text
            _buildWelcomeText(),

            SizedBox(height: 30.h),

            // Buttons
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      height: 120.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background decorative elements
          Positioned(
            left: 0,
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.appcolor.withOpacity(0.1),
              ),
            )
                .animate()
                .scale(duration: 1200.ms, delay: 700.ms)
                .fadeIn(duration: 800.ms),
          ),

          Positioned(
            right: 0,
            top: 20.h,
            child: Container(
              width: 30.w,
              height: 30.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.creamycolor.withOpacity(0.5),
              ),
            )
                .animate()
                .scale(duration: 1200.ms, delay: 900.ms)
                .fadeIn(duration: 800.ms),
          ),

          // Main illustration
          Container(
            height: 120.h,
            width: 120.w,
            decoration:BoxDecoration(
              color: AppColors.appcolor,
              borderRadius: BorderRadius.circular(25.r), // 👈 Rounded corners
              boxShadow: [
                BoxShadow(
                  color: AppColors.appcolor.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: SvgPicture.asset(
              AppImages.appLogo,
              // Fallback to asset image if SVG not available
              placeholderBuilder: (context) => Image.asset(
                AppImages.influencer,
                height: 100.h,
                width: 100.w,
                fit: BoxFit.contain,
              ),
            ),
          )
              .animate()
              .scale(duration: 800.ms, delay: 600.ms, curve: Curves.elasticOut)
              .shake(duration: 1000.ms, delay: 1500.ms, hz: 3),
        ],
      ),
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      children: [
        Text(
          "Welcome!",
          style: TextStyle(
            color: AppColors.blackColor,
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 800.ms)
            .slideY(duration: 500.ms, delay: 800.ms, begin: 0.3, end: 0),

        SizedBox(height: 12.h),

        Text(
          "Join our community of food lovers\nand discover amazing experiences",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            height: 1.4,
          ),
        )
            .animate()
            .fadeIn(duration: 700.ms, delay: 1000.ms),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Create Account Button
        custom_button(
          label: "Create Account",
          backgroundcolor: AppColors.appcolor,
          textcolor: AppColors.whiteColor,
          function: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => registration_screen(),
              ),
            );
          },
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 1200.ms)
            .slideY(duration: 500.ms, delay: 1200.ms, begin: 1, end: 0),

        SizedBox(height: 16.h),

        // Login Button
        custom_button(
          label: "Login",
          backgroundcolor: AppColors.creamycolor,
          textcolor: AppColors.appcolor,
          function: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => registration_screen(),
              ),
            );
          },
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 1400.ms)
            .slideY(duration: 500.ms, delay: 1400.ms, begin: 1, end: 0),
      ],
    );
  }

  Widget _buildTermsText() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      child: Animate(
        effects: [
          FadeEffect(duration: 800.ms, delay: 1600.ms),
          SlideEffect(duration: 600.ms, delay: 1600.ms, begin: Offset(0, 0.5), end: Offset.zero),
        ],
        child: BodyText(
          'By logging in or registering, you have agreed to our Terms and Conditions and Privacy Policy.',
          color: Colors.grey.shade600,
          // textAlign: TextAlign.center,
          // fontSize: 12.sp,
        ),
      ),
    );
  }
}