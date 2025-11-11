// lib/View/categories_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../../Constants/app-colors.dart';
import 'category-detail-screen.dart';


class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final List<Map<String, dynamic>> _allCategories = [
    {
      'icon': '🍕',
      'name': 'Pizza',
      'color': Color(0xFFFFF2E7),
      'items': 125,
      'description': 'Cheesy, delicious pizzas'
    },
    {
      'icon': '🍔',
      'name': 'Burgers',
      'color': Color(0xFFE7F3FF),
      'items': 89,
      'description': 'Juicy burgers & sandwiches'
    },
    {
      'icon': '🥗',
      'name': 'Salads',
      'color': Color(0xFFE7FFE7),
      'items': 67,
      'description': 'Fresh & healthy salads'
    },
    {
      'icon': '🍰',
      'name': 'Desserts',
      'color': Color(0xFFFFF7E7),
      'items': 142,
      'description': 'Sweet treats & desserts'
    },
    {
      'icon': '☕',
      'name': 'Coffee',
      'color': Color(0xFFF2E7FF),
      'items': 56,
      'description': 'Coffee & beverages'
    },
    {
      'icon': '🍣',
      'name': 'Sushi',
      'color': Color(0xFFFFE7E7),
      'items': 78,
      'description': 'Japanese sushi & rolls'
    },
    {
      'icon': '🍝',
      'name': 'Pasta',
      'color': Color(0xFFFFF0E7),
      'items': 93,
      'description': 'Italian pasta dishes'
    },
    {
      'icon': '🌮',
      'name': 'Mexican',
      'color': Color(0xFFE7FFFE),
      'items': 64,
      'description': 'Tacos & Mexican food'
    },
    {
      'icon': '🍛',
      'name': 'Indian',
      'color': Color(0xFFFFF7CC),
      'items': 112,
      'description': 'Indian curries & breads'
    },
    {
      'icon': '🥘',
      'name': 'Chinese',
      'color': Color(0xFFE7F8FF),
      'items': 98,
      'description': 'Chinese cuisine'
    },
    {
      'icon': '🥩',
      'name': 'BBQ',
      'color': Color(0xFFFFE7E7),
      'items': 45,
      'description': 'Grilled meats & BBQ'
    },
    {
      'icon': '🍦',
      'name': 'Ice Cream',
      'color': Color(0xFFE7F0FF),
      'items': 76,
      'description': 'Ice cream & frozen treats'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:
      AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.appcolor,
        elevation: 0,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.category_rounded,
              color: Colors.white,
              size: 22.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              'Discover your Food',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.search,
              color: Colors.white,
              size: 22.sp,
            ),
            onPressed: () {

            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          children: [
            // Search Bar
            _buildSearchBar(),
            SizedBox(height: 20.h),

            // Categories Grid
            Expanded(
              child: _buildCategoriesGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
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
                hintText: "Search categories...",
                hintStyle: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.5, end: 0);
  }

  Widget _buildCategoriesGrid() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.8,
      ),
      physics: const BouncingScrollPhysics(),
      itemCount: _allCategories.length,
      itemBuilder: (context, index) {
        final category = _allCategories[index];
        return _buildCategoryCard(category, index);
      },
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> category, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to category details or food items
            _handleCategoryTap(category);
          },
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Icon
                Container(
                  width: 60.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: category['color'],
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Center(
                    child: Text(
                      category['icon'],
                      style: TextStyle(fontSize: 28.sp),
                    ),
                  ),
                ),

                SizedBox(height: 12.h),

                // Category Name
                Text(
                  category['name'],
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                SizedBox(height: 4.h),

                // Category Description
                Text(
                  category['description'],
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                Spacer(),

                // Items Count
                Row(
                  children: [
                    Icon(
                      Icons.restaurant_menu_rounded,
                      size: 14.sp,
                      color: AppColors.appcolor,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${category['items']} items',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.appcolor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms + (index * 100).ms).scale(
      begin: Offset(0.8, 0.8),
      end: Offset(1, 1),
      curve: Curves.elasticOut,
    );
  }

  void _handleCategoryTap(Map<String, dynamic> category) {
    // You can navigate to a category details screen or show foods in this category
    Get.to(() => CategoryDetailsScreen(category: category));

    // Or show a snackbar for now
    // Get.snackbar(
    //   category['name'],
    //   'Browse ${category['items']} delicious items!',
    //   backgroundColor: AppColors.appcolor,
    //   colorText: Colors.white,
    // );
  }
}