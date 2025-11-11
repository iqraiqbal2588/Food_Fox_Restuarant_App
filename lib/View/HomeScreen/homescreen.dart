import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_fox/Constants/app-images.dart';
import 'package:food_fox/Routes/app-routes.dart';
import 'package:get/get.dart';
import '../../Constants/app-colors.dart';
import '../../Widgets/custom-restuarant-container.dart' show RestaurantCard;
import '../Offer-Diolgue-Box/offer-dilogue-box.dart';
import 'TrendingRestaurant/restuarant-detail-screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override

  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        builder: (_) => const SpecialOfferDialog(),
      );
    });
  }

  final List<Map<String, dynamic>> _categories = [
    {'icon': '🍕', 'name': 'Pizza', 'color': Color(0xFFFFF2E7)},
    {'icon': '🍔', 'name': 'Burger', 'color': Color(0xFFE7F3FF)},
    {'icon': '🥗', 'name': 'Salad', 'color': Color(0xFFE7FFE7)},
    {'icon': '🍰', 'name': 'Dessert', 'color': Color(0xFFFFF7E7)},
    {'icon': '☕', 'name': 'Coffee', 'color': Color(0xFFF2E7FF)},
    {'icon': '🍣', 'name': 'Sushi', 'color': Color(0xFFFFE7E7)},
  ];

  final List<Map<String, dynamic>> _trendingRestaurants = [
    {
      'name': 'Pizza Palace',
      'image': AppImages.pizza,
      'rating': 4.8,
      'type': 'Italian • Pizza',
      'deliveryTime': '25-30 min',
    },
    {
      'name': 'Burger Lab',
      'image': AppImages.burger,
      'rating': 4.6,
      'type': 'American • Burgers',
      'deliveryTime': '20-25 min',
    },
    {
      'name': 'Biryani Master',
      'image': AppImages.biryani,
      'rating': 4.9,
      'type': 'desi • biryani',
      'deliveryTime': '30-35 min',
    },
  ];

  final List<Map<String, dynamic>> _popularRestaurants = [
    {
      'name': 'Sushi Master',
      'image': AppImages.biryani,
      'rating': 4.7,
      'type': 'Japanese • Sushi',
      'deliveryTime': '30-35 min',
    },
    {
      'name': 'Burger King',
      'image': AppImages.burger,
      'rating': 4.3,
      'type': 'American • Fast Food',
      'deliveryTime': '20-25 min',
    },
    {
      'name': 'Pizza Hut',
      'image': AppImages.pizza,
      'rating': 4.5,
      'type': 'Italian • Pizza',
      'deliveryTime': '25-30 min',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.only(bottom: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeaderSection(),

              // Search Bar
              _buildSearchBar(),

              // Categories Section
              _buildCategoriesSection(),

              // Trending Restaurants
              _buildTrendingRestaurants(),

              // Popular Restaurants
              _buildPopularRestaurants(),

              // Special Offers
              _buildSpecialOffers(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good Morning! 👋",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.5),
                SizedBox(height: 4.h),
                Text(
                  "What would you like to eat?",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.5),
              ],
            ),
          ),
          SizedBox(width: 16.w),

          Container(
            width: 55.w,
            height: 55.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.appcolor,
              border: Border.all(color: AppColors.appcolor.withOpacity(0.3)),
            ),
            child: SvgPicture.asset(AppImages.appLogo),
          ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.5),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      height: 50.h,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          SizedBox(width: 16.w),
          Icon(Icons.search, color: Colors.grey.shade500, size: 22.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search for food or restaurants...",
                hintStyle: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 15.h),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            width: 40.w,
            height: 40.h,
            margin: EdgeInsets.only(right: 8.w),
            decoration: BoxDecoration(
              color: AppColors.appcolor,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Icons.tune, color: Colors.white, size: 20.sp),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.5);
  }

  Widget _buildCategoriesSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Categories",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.categoryscreen);
                },
                child: Text(
                  "See All",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.appcolor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ).animate().fadeIn(duration: 600.ms),
          SizedBox(height: 16.h),
          SizedBox(
            height: 100.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Container(
                  width: 80.w,
                  margin: EdgeInsets.only(right: 12.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 70.w,
                        height: 70.h,
                        decoration: BoxDecoration(
                          color: category['color'],
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Center(
                          child: Text(
                            category['icon'],
                            style: TextStyle(fontSize: 28.sp),
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        category['name'],
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 800.ms + (index * 100).ms);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingRestaurants() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Trending Restaurants",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.trendingrestuarants);
                },
                child: Text(
                  "View All",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.appcolor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ).animate().fadeIn(duration: 600.ms),
          SizedBox(height: 10.h),
          SizedBox(
            height: 240.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _trendingRestaurants.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final restaurant = _trendingRestaurants[index];

                return
                  RestaurantCard(
                  image: restaurant['image'],
                  name: restaurant['name'],
                  type: restaurant['type'],
                  rating: restaurant['rating'],
                  deliveryTime: restaurant['deliveryTime'],
                  hasFreeDelivery: true,
                  onTap: () {
                    Get.to(() => RestaurantDetailScreen(
                      restaurant: restaurant,
                    ));
                  },
                  index: index,
                  showAnimation: true,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularRestaurants() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h), // Fixed padding
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Popular Restaurants",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.snackbar(
                    'Popular Restaurants',
                    'Opening all popular restaurants',
                    backgroundColor: AppColors.appcolor,
                    colorText: Colors.white,
                  );
                },
                child: Text(
                  "View All",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.appcolor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ).animate().fadeIn(duration: 600.ms),
          SizedBox(height: 10.h),
          // Use Column with ListView.builder with shrinkWrap for vertical list
          Column(
            children: List.generate(_popularRestaurants.length, (index) {
              final restaurant = _popularRestaurants[index];
              return Padding(
                padding: EdgeInsets.only(bottom: 16.h), // Consistent bottom padding
                child:
                RestaurantCard(
                  image: restaurant['image'],
                  name: restaurant['name'],
                  type: restaurant['type'],
                  rating: restaurant['rating'],
                  deliveryTime: restaurant['deliveryTime'],
                  hasFreeDelivery: false,
                  onTap: () {
                    Get.to(() => RestaurantDetailScreen(restaurant: restaurant));
                  },
                  index: index,
                  showAnimation: false,
                  width: double.infinity, // Full width for vertical layout
                  height: 180.h, // Custom height
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialOffers() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: AppColors.appcolor,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.appcolor.withOpacity(0.4),
              blurRadius: 20,
              spreadRadius: 3,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.w,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_offer_outlined,
                          color: Colors.white,
                          size: 14.sp,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          "50% OFF",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Title
                  Text(
                    "Special Offer! 🎉",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  // Description
                  Text(
                    "Get 50% off on your first order. Use code: FOODFOX50",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colors.white.withOpacity(0.95),
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 20.h),

                  // Button with icon
                  Container(
                    width: 140.w,
                    height: 44.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          spreadRadius: 0,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          // Handle order now
                          print("Order Now tapped");
                        },
                        borderRadius: BorderRadius.circular(12.r),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Order Now",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.appcolor,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColors.appcolor,
                              size: 16.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 20.w),

            // Illustration with container
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.15),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 2.w,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Animated floating effect
                  Positioned(
                    child: Container(
                      width: 80.w,
                      height: 80.h,
                      child: Icon(
                        Icons.delivery_dining_rounded,
                        color: Colors.white,
                        size: 60.sp,
                      ),
                    ).animate(
                      onPlay: (controller) => controller.repeat(reverse: true),
                    ).moveY(
                      duration: 2000.ms,
                      begin: -5,
                      end: 5,
                      curve: Curves.easeInOut,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 1000.ms).slideY(
        begin: 0.5,
        end: 0,
        curve: Curves.easeOutCubic,
      ),
    );
  }
}