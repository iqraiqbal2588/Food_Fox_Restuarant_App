// lib/View/all_restaurants_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:food_fox/View/HomeScreen/TrendingRestaurant/restuarant-detail-screen.dart';
import '../../../Constants/app-colors.dart';
import '../../../Constants/app-images.dart';

class AllRestaurantsScreen extends StatefulWidget {
  const AllRestaurantsScreen({Key? key}) : super(key: key);

  @override
  State<AllRestaurantsScreen> createState() => _AllRestaurantsScreenState();
}

class _AllRestaurantsScreenState extends State<AllRestaurantsScreen> {
  final List<Map<String, dynamic>> _allRestaurants = [
    {
      'name': 'Pizza Palace',
      'image': AppImages.pizza,
      'rating': 4.8,
      'type': 'Italian • Pizza',
      'deliveryTime': '25-30 min',
      'distance': '1.2 km',
      'isOpen': true,
    },
    {
      'name': 'Burger Lab',
      'image': AppImages.burger,
      'rating': 4.6,
      'type': 'American • Burgers',
      'deliveryTime': '20-25 min',
      'distance': '0.8 km',
      'isOpen': true,
    },
    {
      'name': 'Biryani Master',
      'image': AppImages.biryani,
      'rating': 4.9,
      'type': 'Desi • Biryani',
      'deliveryTime': '30-35 min',
      'distance': '2.1 km',
      'isOpen': true,
    },
    {
      'name': 'Thai Fusion',
      'image': AppImages.pasta,
      'rating': 4.5,
      'type': 'Thai • Asian',
      'deliveryTime': '40-45 min',
      'distance': '4.2 km',
      'isOpen': true,
    },
    {
      'name': 'Chinese Cusine',
      'image': AppImages.chinese,
      'rating': 4.4,
      'type': 'Chinese • Asian',
      'deliveryTime': '25-30 min',
      'distance': '1.8 km',
      'isOpen': true,
    },
    {
      'name': 'Cafe Delight',
      'image': AppImages.coffee,
      'rating': 4.3,
      'type': 'Cafe • Breakfast',
      'deliveryTime': '15-20 min',
      'distance': '0.5 km',
      'isOpen': true,
    },
    {
      'name': 'Dessert Heaven',
      'image': AppImages.brownie,
      'rating': 4.8,
      'type': 'Desserts • Bakery',
      'deliveryTime': '20-25 min',
      'distance': '1.1 km',
      'isOpen': true,
    },
  ];

  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Nearby', 'Popular', 'Fast Delivery'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // Filter Chips
          _buildFilterChips(),

          // Restaurants List
          Expanded(
            child: _buildRestaurantsList(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Container(
          width: 36.w,
          height: 36.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back_ios_rounded,
            color: Colors.black,
            size: 18.sp,
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'All Restaurants',
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_rounded,
              color: Colors.black,
              size: 20.sp,
            ),
          ),
          onPressed: _searchRestaurants,
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    return Container(
      height: 60.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          bool isSelected = _selectedFilter == filter;

          return Container(
            margin: EdgeInsets.only(right: 8.w),
            child: FilterChip(
              selected: isSelected,
              label: Text(
                filter,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                ),
              ),
              backgroundColor: Colors.grey.shade100,
              selectedColor: AppColors.appcolor,
              checkmarkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
            ),
          ).animate().fadeIn(duration: 400.ms + (index * 100).ms).slideX(
            begin: 0.5,
            end: 0,
          );
        },
      ),
    );
  }

  Widget _buildRestaurantsList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      physics: const BouncingScrollPhysics(),
      itemCount: _allRestaurants.length,
      itemBuilder: (context, index) {
        final restaurant = _allRestaurants[index];
        return _buildRestaurantCard(restaurant, index);
      },
    );
  }

  Widget _buildRestaurantCard(Map<String, dynamic> restaurant, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to restaurant detail screen with restaurant data
            _openRestaurantDetail(restaurant);
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Restaurant Image
              Container(
                width: 100.w,
                height: 120.h,
                margin: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  image: DecorationImage(
                    image: AssetImage(restaurant['image']),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    // Status Badge
                    Positioned(
                      top: 8.w,
                      left: 8.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: restaurant['isOpen']
                              ? Colors.green
                              : Colors.red,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          restaurant['isOpen'] ? 'OPEN' : 'CLOSED',
                          style: TextStyle(
                            fontSize: 8.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Restaurant Details
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 16.w,
                    right: 16.w,
                    bottom: 16.w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and Rating
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              restaurant['name'],
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber,
                                  size: 14.sp,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  restaurant['rating'].toString(),
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.amber.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 4.h),

                      // Restaurant Type
                      Text(
                        restaurant['type'],
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 8.h),

                      // Delivery Info and Distance
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 14.sp,
                            color: Colors.grey.shade500,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            restaurant['deliveryTime'],
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Icon(
                            Icons.location_on_rounded,
                            size: 14.sp,
                            color: Colors.grey.shade500,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            restaurant['distance'],
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8.h),

                      // Free Delivery Badge
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.appcolor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          "FREE DELIVERY",
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: AppColors.appcolor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms + (index * 100).ms).slideX(
      begin: 0.5,
      end: 0,
      curve: Curves.easeOut,
    );
  }

  void _searchRestaurants() {
    // Implement search functionality
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Search Restaurants'),
        content: TextField(
          decoration: InputDecoration(
            hintText: 'Search for restaurants...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Search'),
          ),
        ],
      ),
    );
  }

  void _openRestaurantDetail(Map<String, dynamic> restaurant) {
    // Navigate to restaurant detail screen with restaurant data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantDetailScreen(
          restaurant: restaurant, // Pass the restaurant data here
        ),
      ),
    );
  }
}