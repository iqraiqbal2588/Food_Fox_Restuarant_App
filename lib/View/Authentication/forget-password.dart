import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../Constants/app-colors.dart';
import '../../Constants/app-images.dart';
import 'Auth_Tab/forget-password-tab.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  void initState() {
    super.initState();
    _tabController = TabController(length: 1, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appcolor,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(height: 80.h),
              // Animated SVG Logo with more effects
              Center(
                child: Container(
                  height: 120.h,
                  width: 240.w,
                  child: SvgPicture.asset(AppImages.appLogo)
                      .animate()
                      .slideY(
                    duration: 1000.ms,
                    begin: 1.5, // Start from further below
                    end: 0.0,
                    curve: Curves.elasticOut,
                  )
                      .fadeIn(duration: 800.ms)
                      .scale(
                    duration: 900.ms,
                    begin: Offset(0.5, 0.5),
                    end: Offset(1, 1),
                    curve: Curves.bounceOut,
                  )
                      .then(delay: 500.ms) // Wait before next animation
                      .shake(
                    duration: 800.ms,
                    hz: 4,
                    curve: Curves.elasticOut,
                  ),
                ),
              ),

            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 200.h),
            child: Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  SizedBox(height: 10.h),
                  SizedBox(
                    width: 50.w,
                    child: Divider(
                      color: AppColors.whiteColor,
                      thickness: 5.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  TabBar(
                    controller: _tabController,
                    labelColor: AppColors.appcolor,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: AppColors.appcolor,
                    indicatorSize: TabBarIndicatorSize.label,
                    labelStyle:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                    unselectedLabelStyle:
                    TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                    indicatorPadding: EdgeInsets.only(left: 7.w, right: 7.w),
                    dividerHeight: 0,
                    tabs: [
                      Tab(text: 'Forgot Password'.tr()),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [forgot_password_tab()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}