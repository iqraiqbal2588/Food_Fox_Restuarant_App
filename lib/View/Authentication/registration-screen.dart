import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_fox/Constants/app-images.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../Constants/app-colors.dart';
import 'Auth_Tab/login-tab.dart';
import 'Auth_Tab/signup-tab.dart';

class registration_screen extends StatefulWidget {
  final String? page;

  const registration_screen({super.key, this.page});

  @override
  State<registration_screen> createState() => _registration_screenState();
}

class _registration_screenState extends State<registration_screen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appcolor,
      body: Stack(
        children: [
          // Animated Background Elements
          _buildAnimatedBackground(),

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

          // Main Content sliding up
          Padding(
            padding: EdgeInsets.only(top: 220.h), // Adjusted for larger logo
            child: Animate(
              effects: [
                SlideEffect(
                  duration: 1200.ms,
                  delay: 400.ms,
                  begin: Offset(0, 1.0),
                  end: Offset(0, 0.0),
                  curve: Curves.easeOutBack,
                ),
                FadeEffect(
                  duration: 1000.ms,
                  delay: 400.ms,
                ),
              ],
              child: Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35.r),
                    topRight: Radius.circular(35.r),
                  ),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                      offset: Offset(0, -5.h),
                    ),
                  ],
                ),
                child: _buildContent(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return Stack(
      children: [
        // Floating circles in background
        Positioned(
          top: 50.h,
          left: -30.w,
          child: Animate(
            effects: [
              ScaleEffect(
                duration: 2000.ms,
                curve: Curves.easeOut,
              ),
              FadeEffect(
                duration: 1500.ms,
              ),
            ],
            child: Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
        ),
        Positioned(
          top: 100.h,
          right: -20.w,
          child: Animate(
            effects: [
              ScaleEffect(
                duration: 1800.ms,
                delay: 300.ms,
                curve: Curves.easeOut,
              ),
              FadeEffect(
                duration: 1200.ms,
                delay: 300.ms,
              ),
            ],
            child: Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        SizedBox(height: 20.h),

        // Animated handle bar
        Animate(
          effects: [
            ScaleEffect(
              duration: 600.ms,
              delay: 800.ms,
              begin: Offset(0.0, 1.0),
              end: Offset(1.0, 1.0),
            ),
            FadeEffect(
              duration: 500.ms,
              delay: 800.ms,
            ),
          ],
          child: Container(
            width: 60.w,
            height: 6.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3.r),
            ),
          ),
        ),

        SizedBox(height: 20.h),

        // Animated TabBar
        _buildAnimatedTabBar(),

        // Animated TabBarView
        Expanded(
          child: _buildAnimatedTabView(),
        ),
      ],
    );
  }

  Widget _buildAnimatedTabBar() {
    return Animate(
      effects: [
        FadeEffect(
          duration: 700.ms,
          delay: 1000.ms,
        ),
        SlideEffect(
          duration: 600.ms,
          delay: 1000.ms,
          begin: Offset(0, 0.8),
          end: Offset(0, 0.0),
          curve: Curves.easeOutBack,
        ),
      ],
      child: widget.page == "Create"
          ? TabBar(
        controller: _tabController,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.appcolor,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorWeight: 3.h,
        labelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 16.sp,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
        indicatorPadding: EdgeInsets.symmetric(horizontal: 10.w),
        tabs: [
          Tab(text: 'Create Account'),
          Tab(text: 'Login'),
        ],
      )
          : TabBar(
        controller: _tabController,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        indicatorColor: AppColors.appcolor,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorWeight: 3.h,
        labelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 16.sp,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
        indicatorPadding: EdgeInsets.symmetric(horizontal: 10.w),
        tabs: [
          Tab(text: 'Login'),
          Tab(text: 'Create Account'),
        ],
      ),
    );
  }

  Widget _buildAnimatedTabView() {
    return Animate(
      effects: [
        FadeEffect(
          duration: 900.ms,
          delay: 1200.ms,
        ),
        SlideEffect(
          duration: 700.ms,
          delay: 1200.ms,
          begin: Offset(0, 0.5),
          end: Offset(0, 0.0),
          curve: Curves.easeOutCubic,
        ),
      ],
      child: widget.page == "Create"
          ? TabBarView(
        controller: _tabController,
        children: [
          create_account_tab(),
          login_tab(),
        ],
      )
          : TabBarView(
        controller: _tabController,
        children: [
          login_tab(),
          create_account_tab(),
        ],
      ),
    );
  }
}