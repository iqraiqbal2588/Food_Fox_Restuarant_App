// lib/View/category_details_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../Constants/app-colors.dart';

class CategoryDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> category;

  const CategoryDetailsScreen({Key? key, required this.category}) : super(key: key);

  @override
  State<CategoryDetailsScreen> createState() => _CategoryDetailsScreenState();
}

class _CategoryDetailsScreenState extends State<CategoryDetailsScreen> {
  final List<Map<String, dynamic>> _foodItems = [
    {
      'name': 'Margherita Pizza',
      'price': '\$12.99',
      'image': 'assets/images/pizza_margherita.jpg',
      'rating': 4.8,
      'prepTime': '20-25 min',
    },
    {
      'name': 'Pepperoni Pizza',
      'price': '\$14.99',
      'image': 'assets/images/pizza_pepperoni.jpg',
      'rating': 4.7,
      'prepTime': '25-30 min',
    },
    // Add more food items...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.black, size: 20.sp),
          onPressed: () => Get.back(),
        ),
        title: Text(
          widget.category['name'],
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),

            // Category Header
            _buildCategoryHeader(),

            SizedBox(height: 30.h),

            // Food Items
            _buildFoodItemsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: widget.category['color'],
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: Center(
              child: Text(
                widget.category['icon'],
                style: TextStyle(fontSize: 40.sp),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.category['name'],
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  widget.category['description'],
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '${widget.category['items']} delicious items',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.appcolor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItemsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular Items',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 16.h),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _foodItems.length,
          itemBuilder: (context, index) {
            final food = _foodItems[index];
            return _buildFoodItemCard(food, index);
          },
        ),
      ],
    );
  }

  Widget _buildFoodItemCard(Map<String, dynamic> food, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(16.w),
        leading: Container(
          width: 60.w,
          height: 60.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: Colors.grey.shade200,
          ),
          child: Icon(Icons.fastfood_rounded, color: Colors.grey.shade400, size: 30.sp),
        ),
        title: Text(
          food['name'],
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4.h),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 14.sp),
                SizedBox(width: 4.w),
                Text(
                  food['rating'].toString(),
                  style: TextStyle(fontSize: 12.sp),
                ),
                SizedBox(width: 8.w),
                Icon(Icons.access_time, size: 14.sp, color: Colors.grey.shade500),
                SizedBox(width: 4.w),
                Text(
                  food['prepTime'],
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
        trailing: Text(
          food['price'],
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.appcolor,
          ),
        ),
      ),
    );
  }
}