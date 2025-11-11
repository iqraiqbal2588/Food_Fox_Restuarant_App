// lib/Widgets/restaurant_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../Constants/app-colors.dart';

class RestaurantCard extends StatelessWidget {
  final String image;
  final String name;
  final String type;
  final double rating;
  final String deliveryTime;
  final bool hasFreeDelivery;
  final VoidCallback onTap;
  final int index;
  final bool showAnimation;
  final double? width;
  final double? height;
  final bool isGridLayout;

  const RestaurantCard({
    Key? key,
    required this.image,
    required this.name,
    required this.type,
    required this.rating,
    required this.deliveryTime,
    this.hasFreeDelivery = true,
    required this.onTap,
    required this.index,
    this.showAnimation = true,
    this.width,
    this.height,
    this.isGridLayout = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardWidth = width ?? (isGridLayout ? 160.w : 280.w);
    final imageHeight = height ?? (isGridLayout ? 120.h : 140.h);
    final infoHeight = isGridLayout ? 80.h : 100.h;

    Widget card = GestureDetector(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        margin: EdgeInsets.only(right: isGridLayout ? 0 : 16.w, bottom: isGridLayout ? 8.h : 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Restaurant Image with Rating
            Container(
              height: imageHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  // Rating Badge
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 3.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 12.sp,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            rating.toString(),
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Restaurant Information
            Container(
              height: infoHeight,
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Restaurant Name and Type
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: isGridLayout ? 13.sp : 15.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        type,
                        style: TextStyle(
                          fontSize: isGridLayout ? 10.sp : 11.sp,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),

                  // Delivery Info
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        size: isGridLayout ? 11.sp : 12.sp,
                        color: Colors.grey.shade500,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          deliveryTime,
                          style: TextStyle(
                            fontSize: isGridLayout ? 10.sp : 11.sp,
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (hasFreeDelivery)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.appcolor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            "FREE",
                            style: TextStyle(
                              fontSize: 8.sp,
                              color: AppColors.appcolor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    // Apply animation if needed
    if (showAnimation) {
      return card.animate().fadeIn(duration: 600.ms + (index * 100).ms).slideX(
        begin: 0.3,
        end: 0,
        curve: Curves.easeOut,
      );
    } else {
      return card;
    }
  }
}