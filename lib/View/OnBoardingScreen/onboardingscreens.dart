import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_fox/Constants/app-colors.dart';
import 'package:food_fox/View/WelcomeScreen/welcome-screen.dart';
import 'package:food_fox/View/splash-screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart' hide ScaleEffect, SlideEffect;
import 'package:flutter_animate/flutter_animate.dart';

import '../../Constants/app-images.dart';
import '../../Widgets/animated-text-widget.dart';

class OnBoardingScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: PageView(
        controller: controller,
        onPageChanged: (index) {
          setState(() => isLastPage = index == 2);
        },
        children: const [
          AnimatedOnboardingPage(
            urlImage: AppImages.onboarding,
            title: "🍕 Discover Delicious Moments!",
            subtitle: 'Find trending dishes, local favorites, and hidden gems — all personalized just for you. 😋',
            primaryColor: Color(0xFFFF6B6B),
            secondaryColor: Color(0xFFFFA726),
            imageScale: 1.1,
          ),
          AnimatedOnboardingPage(
            urlImage: AppImages.influencer,
            title: '👩‍🍳 Follow Your Favorite Foodies!',
            subtitle: 'See what influencers are eating, watch tasty reels, and order straight from their posts. 🔥',
            primaryColor: Color(0xFF4ECDC4),
            secondaryColor: Color(0xFF556270),
            imageScale: 1.15,
          ),
          AnimatedOnboardingPage(
            urlImage: AppImages.deliveryboy,
            title: '🎉 Eat with Fastest Delivery',
            subtitle: 'Get rewards for every bite! Collect points, unlock deals, and level up your food journey. 🥇',
            primaryColor: Color(0xFFA166AB),
            secondaryColor: Color(0xFFF7D488),
            imageScale: 1.2,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 30.h),
        height: 80.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Skip button with animation
            Animate(
              effects: [FadeEffect(duration: 800.ms), ScaleEffect(duration: 600.ms)],
              child: TextButton(
                style: ButtonStyle(
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  padding: MaterialStateProperty.all(EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => WelcomeScreen()),
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkgrey.withOpacity(0.7),
                  ),
                ),
              ),
            ),

            // Dots indicator
            Center(
              child: SmoothPageIndicator(
                controller: controller,
                count: 3,
                effect: ExpandingDotsEffect(
                  spacing: 6.w,
                  dotHeight: 8.h,
                  dotWidth: 8.w,
                  dotColor: Colors.grey.shade300,
                  activeDotColor: AppColors.appcolor,
                  expansionFactor: 3,
                ),
                onDotClicked: (index) => controller.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.ease,
                ),
              ),
            ),

            // Next/Done button
            Animate(
              effects: [ScaleEffect(duration: 400.ms), ShakeEffect(duration: 600.ms)],
              child: GestureDetector(
                onTap: isLastPage
                    ? () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => WelcomeScreen()),
                  );
                }
                    : () => controller.nextPage(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.ease,
                ),
                child: Container(
                  height: 56.h,
                  width: 56.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.appcolor, AppColors.appcolor.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.appcolor.withOpacity(0.3),
                        blurRadius: 10,
                        offset: Offset(0, 4.h),
                      ),
                    ],
                  ),
                  child: Icon(
                    isLastPage ? Icons.done : Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 20.sp,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedOnboardingPage extends StatefulWidget {
  final String urlImage;
  final String title;
  final String subtitle;
  final Color primaryColor;
  final Color secondaryColor;
  final double imageScale;

  const AnimatedOnboardingPage({
    Key? key,
    required this.urlImage,
    required this.title,
    required this.subtitle,
    required this.primaryColor,
    required this.secondaryColor,
    this.imageScale = 1.0,
  }) : super(key: key);

  @override
  State<AnimatedOnboardingPage> createState() => _AnimatedOnboardingPageState();
}

class _AnimatedOnboardingPageState extends State<AnimatedOnboardingPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _animate = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );
    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        _animate = true;
      });
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Colors.grey.shade50],
        ),
      ),
      child: Column(
        children: [
          // Animated background shapes
          SizedBox(
            height: 400.h, // Increased height for larger image
            child: Stack(
              children: [
                // Background animated circles
                Positioned(
                  top: 80.h,
                  left: -60.w,
                  child: Container(
                    width: 250.w,
                    height: 250.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.primaryColor.withOpacity(0.1),
                    ),
                  ).animate(
                    autoPlay: true,
                    delay: 200.ms,
                  ).scale(duration: 1500.ms, curve: Curves.elasticOut),
                ),
                Positioned(
                  top: 120.h,
                  right: -40.w,
                  child: Container(
                    width: 180.w,
                    height: 180.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.secondaryColor.withOpacity(0.1),
                    ),
                  ).animate(
                    autoPlay: true,
                    delay: 400.ms,
                  ).scale(duration: 1500.ms, curve: Curves.elasticOut),
                ),

                // Main image with floating animation
                Center(
                  child: Container(
                    height: 350.h, // Increased container height
                    width: 350.w,  // Increased container width
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Background glow with rounded corners
                        Container(
                          width: 280.w,
                          height: 280.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40.r), // Rounded corners
                            color: widget.primaryColor.withOpacity(0.15),
                            boxShadow: [
                              BoxShadow(
                                color: widget.primaryColor.withOpacity(0.25),
                                blurRadius: 40,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                        ).animate(autoPlay: true).scale(duration: 2000.ms, curve: Curves.easeOut),

                        // Floating container with rounded corners and shadow
                        Container(
                          width: 280.w * widget.imageScale,
                          height: 280.h * widget.imageScale,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(35.r), // Rounded corners
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 20,
                                spreadRadius: 2,
                                offset: Offset(0, 10.h),
                              ),
                              BoxShadow(
                                color: widget.primaryColor.withOpacity(0.15),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(35.r), // Rounded corners for image
                            child: Image.asset(
                              widget.urlImage,
                              height: 300.h * widget.imageScale,
                              width: 300.w * widget.imageScale,
                              fit: BoxFit.cover, // Changed to cover for better image display
                            ),
                          ),
                        )
                            .animate(
                          autoPlay: true,
                          delay: 300.ms,
                        )
                            .fadeIn(duration: 800.ms)
                            .scale(duration: 1000.ms, curve: Curves.elasticOut)
                            .then(delay: 500.ms)
                            .shake(duration: 1000.ms, hz: 2)
                            .then(delay: 200.ms)
                            .moveY(duration: 2000.ms, begin: 0, end: -10.h, curve: Curves.easeInOut)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30.h),

          // Animated title
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: AnimatedTextWidget(
              text: widget.title,
              textStyle: TextStyle(
                fontSize: 32.sp, // Slightly larger font
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                height: 1.3,
              ),
              delay: 600.ms,
            ),
          ),

          SizedBox(height: 20.h),

          // Animated subtitle
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: AnimatedTextWidget(
              text: widget.subtitle,
              textStyle: TextStyle(
                fontSize: 18.sp, // Slightly larger font
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
              delay: 900.ms,
            ),
          ),

          SizedBox(height: 40.h),

          // Additional animated elements - Food themed icons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFoodIcon(Icons.local_pizza, 0),
              _buildFoodIcon(Icons.emoji_food_beverage, 1),
              _buildFoodIcon(Icons.cake, 2),
              _buildFoodIcon(Icons.restaurant, 3),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFoodIcon(IconData icon, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: widget.primaryColor.withOpacity(0.1),
        border: Border.all(
          color: widget.primaryColor.withOpacity(0.3),
          width: 1.w,
        ),
      ),
      child: Icon(
        icon,
        size: 22.sp,
        color: widget.primaryColor,
      ),
    )
        .animate(
      autoPlay: true,
      delay: 1200.ms + (index * 300).ms,
    )
        .scale(duration: 600.ms, curve: Curves.elasticOut)
        .then()
        .fade(duration: 400.ms)
        .then()
        .shake(duration: 800.ms, hz: 3);
  }
}
