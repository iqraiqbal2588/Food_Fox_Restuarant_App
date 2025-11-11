import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../Constants/app-colors.dart';
import '../../Constants/app-images.dart';

class SpecialOfferDialog extends StatelessWidget {
  const SpecialOfferDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28.r),
      ),
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.appcolor,
              AppColors.appcolor.withOpacity(0.9),
              const Color(0xFFFF6B35),
            ],
          ),
          borderRadius: BorderRadius.circular(28.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.appcolor.withOpacity(0.5),
              blurRadius: 30,
              spreadRadius: 5,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // HEADER
            Stack(
              clipBehavior: Clip.none,
              children: [

                Align(
                  alignment: Alignment.topCenter,
                  child: Transform.translate(
                    offset: Offset(0, -40.h), // moves it upward safely
                    child: Container(
                      width: 80.w,
                      height: 80.h,
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: AppColors.appcolor,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.8),
                          width: 3.w,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15,
                            spreadRadius: 2,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(AppImages.appLogo),
                      ),
                    ).animate().scale(duration: 800.ms, curve: Curves.elasticOut),
                  ),


                // Close Button
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    width: 36.w,
                    height: 36.h,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close_rounded,
                          color: Colors.white, size: 20.sp),
                      padding: EdgeInsets.zero,
                    ),
                  ).animate().fadeIn(duration: 500.ms),
                ),
              ],
            ),



            // OFFER BADGE
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: Colors.white.withOpacity(0.4),
                  width: 1.5.w,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_offer_outlined, color: Colors.white, size: 16.sp),
                  SizedBox(width: 6.w),
                  Text(
                    "50% OFF",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ).animate()
                .fadeIn(delay: 600.ms)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOutCubic),

            SizedBox(height: 10.h),

            // TITLE
            Text(
              "Special Offer! 🎉",
              style: TextStyle(
                fontSize: 26.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ).animate()
                .fadeIn(duration: 600.ms)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOutCubic),

            SizedBox(height: 12.h),

            // DESCRIPTION
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.star_rounded, color: Colors.yellow, size: 16.sp),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    "Get 50% off on your first order now!",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.white.withOpacity(0.95),
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ).animate().fadeIn(delay: 200.ms),



            // FOOD ICONS


            SizedBox(height: 24.h),

            // ORDER BUTTON
            Container(
              width: double.infinity,
              height: 54.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to order screen
                  },
                  borderRadius: BorderRadius.circular(16.r),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Order Now",
                        style: TextStyle(
                          color: AppColors.appcolor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(Icons.arrow_forward_rounded,
                          color: AppColors.appcolor, size: 20.sp),
                    ],
                  ),
                ),
              ),
            ).animate()
                .fadeIn(delay: 600.ms)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOutCubic),
          ],
        ),
      ).animate().scale(
        duration: 600.ms,
        curve: Curves.fastOutSlowIn,
      ),
    );
  }

  // Helper for animated SVG icons
  Widget _buildCreamySvgContainer(String svgPath, int delay) {
    return Container(
      width: 50.w,
      height: 50.h,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.6),
          width: 2.w,
        ),
      ),
      child: SvgPicture.asset(
        svgPath,
        color: AppColors.appcolor,
        fit: BoxFit.contain,
      ),
    ).animate()
        .scale(delay: delay.ms, duration: 500.ms, curve: Curves.elasticOut)
        .then()
        .shake(duration: 2000.ms, hz: 1, delay: Duration(milliseconds: delay + 500));
  }
}
