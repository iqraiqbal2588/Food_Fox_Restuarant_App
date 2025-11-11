// lib/View/restaurant_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:food_fox/Widgets/custombutton.dart';

import '../../../Constants/app-colors.dart';
import '../../../Constants/app-images.dart';


class RestaurantDetailScreen extends StatefulWidget {
  final Map<String, dynamic> restaurant;

  const RestaurantDetailScreen({
    Key? key,
    required this.restaurant,
  }) : super(key: key);

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  final List<Map<String, dynamic>> _menuItems = [
    {
      'id': '1',
      'name': 'Margherita Pizza',
      'image': AppImages.pizza,
      'price': 12.99,
      'description': 'Classic cheese pizza with fresh basil and tomato sauce',
      'ingredients': ['Mozzarella', 'Tomato Sauce', 'Fresh Basil', 'Olive Oil'],
      'category': 'Pizza',
      'prepTime': '20-25 min',
      'spiceLevel': 0,
    },
    {
      'id': '2',
      'name': 'Pepperoni Pizza',
      'image': AppImages.pizza,
      'price': 14.99,
      'description': 'Pepperoni with extra cheese and signature sauce',
      'ingredients': ['Pepperoni', 'Mozzarella', 'Tomato Sauce', 'Oregano'],
      'category': 'Pizza',
      'prepTime': '25-30 min',
      'spiceLevel': 1,
    },
    {
      'id': '3',
      'name': 'Chicken Burger',
      'image': AppImages.burger,
      'price': 8.99,
      'description': 'Grilled chicken burger with fresh veggies and mayo',
      'ingredients': ['Chicken Patty', 'Lettuce', 'Tomato', 'Mayo', 'Bun'],
      'category': 'Burgers',
      'prepTime': '15-20 min',
      'spiceLevel': 0,
    },
    {
      'id': '4',
      'name': 'Beef Biryani',
      'image': AppImages.biryani,
      'price': 11.99,
      'description': 'Fragrant rice with tender beef and traditional spices',
      'ingredients': ['Basmati Rice', 'Beef', 'Spices', 'Herbs', 'Yogurt'],
      'category': 'Biryani',
      'prepTime': '30-35 min',
      'spiceLevel': 2,
    },
    {
      'id': '5',
      'name': 'Chocolate Brownie',
      'image': AppImages.brownie,
      'price': 5.99,
      'description': 'Rich chocolate brownie with walnut pieces',
      'ingredients': ['Chocolate', 'Flour', 'Walnuts', 'Butter', 'Sugar'],
      'category': 'Desserts',
      'prepTime': '10-15 min',
      'spiceLevel': 0,
    },
  ];

  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Pizza', 'Burgers', 'Biryani', 'Desserts'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // App Bar with Restaurant Image
          _buildAppBar(),

          // Restaurant Details Section
          _buildRestaurantDetails(),

          // Description Section
          _buildDescriptionSection(),

          // Categories Filter
          _buildCategoryFilter(),

          // Menu Items
          _buildMenuItems(),
        ],
      ),

      // Floating Action Button for Cart
      floatingActionButton: _buildFloatingCartButton(),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 300.h,
      collapsedHeight: 80.h,
      pinned: true,
      floating: false,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Container(
        margin: EdgeInsets.only(left: 16.w, top: 8.h),
        child: CircleAvatar(
          backgroundColor: Colors.black.withOpacity(0.3),
          child: IconButton(
            icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.white, size: 18.sp),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 16.w, top: 8.h),
          child: CircleAvatar(
            backgroundColor: Colors.black.withOpacity(0.3),
            child: IconButton(
              icon: Icon(Icons.favorite_border_rounded, color: Colors.white, size: 20.sp),
              onPressed: _toggleFavorite,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(widget.restaurant['image']),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.6),
                  Colors.transparent,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildRestaurantDetails() {
    return SliverToBoxAdapter(
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Restaurant Name and Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.restaurant['name'],
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.3),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: Colors.amber.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star_rounded, color: Colors.amber, size: 16.sp),
                      SizedBox(width: 4.w),
                      Text(
                        widget.restaurant['rating'].toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.amber.shade800,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.3),
              ],
            ),

            SizedBox(height: 8.h),

            // Restaurant Type and Delivery Info
            Row(
              children: [
                Icon(Icons.restaurant_menu_rounded, size: 16.sp, color: Colors.grey.shade600),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    widget.restaurant['type'],
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
                Icon(Icons.access_time_rounded, size: 16.sp, color: Colors.grey.shade600),
                SizedBox(width: 4.w),
                Text(
                  widget.restaurant['deliveryTime'],
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3),

            SizedBox(height: 12.h),

            // Free Delivery Badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.appcolor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_shipping_rounded, size: 14.sp, color: AppColors.appcolor),
                  SizedBox(width: 6.w),
                  Text(
                    "FREE DELIVERY",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.appcolor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 800.ms).scale(),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildDescriptionSection() {
    return SliverToBoxAdapter(
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "About Us",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.3),

            SizedBox(height: 12.h),

            Text(
              "Welcome to ${widget.restaurant['name']}, where we serve the most delicious and authentic dishes made with fresh ingredients and traditional recipes. Our chefs are passionate about creating memorable dining experiences for every customer.",
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),

            SizedBox(height: 16.h),

            // Cuisine Tags
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                _buildCuisineTag("Italian Cuisine"),
                _buildCuisineTag("Fresh Ingredients"),
                _buildCuisineTag("Family Friendly"),
                _buildCuisineTag("Vegetarian Options"),
                _buildCuisineTag("Spicy Dishes"),
                _buildCuisineTag("Desserts"),
              ],
            ).animate().fadeIn(duration: 1000.ms).slideY(begin: 0.5),
          ],
        ),
      ),
    );
  }

  Widget _buildCuisineTag(String tag) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.appcolor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.appcolor.withOpacity(0.3)),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 12.sp,
          color: AppColors.appcolor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildCategoryFilter() {
    return SliverToBoxAdapter(
      child: Container(
        height: 60.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _categories.length,
          itemBuilder: (context, index) {
            final category = _categories[index];
            bool isSelected = _selectedCategory == category;

            return Container(
              margin: EdgeInsets.only(right: 8.w),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedCategory = category;
                    });
                  },
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.appcolor : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected ? AppColors.appcolor : Colors.grey.shade300,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ).animate().fadeIn(duration: 400.ms + (index * 100).ms).slideX(begin: 0.5);
          },
        ),
      ),
    );
  }

  SliverList _buildMenuItems() {
    final filteredItems = _selectedCategory == 'All'
        ? _menuItems
        : _menuItems.where((item) => item['category'] == _selectedCategory).toList();

    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          final menuItem = filteredItems[index];
          return _buildMenuItemCard(menuItem, index);
        },
        childCount: filteredItems.length,
      ),
    );
  }

  Widget _buildMenuItemCard(Map<String, dynamic> menuItem, int index) {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 8.h),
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
          onTap: () => _showMenuItemDetails(menuItem),
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Food Image
                Container(
                  width: 80.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    image: DecorationImage(
                      image: AssetImage(menuItem['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(width: 16.w),

                // Food Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and Price
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              menuItem['name'],
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '\Rs${menuItem['price']}',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.appcolor,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 4.h),

                      // Description
                      Text(
                        menuItem['description'],
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey.shade600,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 8.h),

                      // Ingredients and Prep Time
                      Row(
                        children: [
                          Icon(Icons.access_time_rounded, size: 12.sp, color: Colors.grey.shade500),
                          SizedBox(width: 4.w),
                          Text(
                            menuItem['prepTime'],
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Icon(Icons.eco_rounded, size: 12.sp, color: Colors.grey.shade500),
                          SizedBox(width: 4.w),
                          Text(
                            '${menuItem['ingredients'].length} ingredients',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 8.h),

                      // Add to Cart Button
                      Container(
                        width: double.infinity,
                        height: 36.h,
                        child: custom_button(
                          label: 'Add to Cart',
                          backgroundcolor: AppColors.appcolor,
                          textcolor: AppColors.creamycolor,
                          function: ()
                          {},
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms + (index * 150).ms).slideX(
      begin: 0.5,
      end: 0,
      curve: Curves.easeOut,
    );
  }

  Widget _buildFloatingCartButton() {
    return FloatingActionButton(
      onPressed: _openCart,
      backgroundColor: AppColors.appcolor,
      foregroundColor: Colors.white,
      elevation: 4,
      child: Stack(
        children: [
          Icon(Icons.shopping_cart_rounded, size: 24.sp),
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Text(
                '3',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().scale(duration: 800.ms).fadeIn(duration: 800.ms);
  }

  void _toggleFavorite() {
    // Implement favorite functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to favorites!'),
        backgroundColor: AppColors.appcolor,
      ),
    );
  }

  void _addToCart(Map<String, dynamic> menuItem) {
    // Implement add to cart functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${menuItem['name']} added to cart!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showMenuItemDetails(Map<String, dynamic> menuItem) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildMenuItemDetailSheet(menuItem),
    );
  }

  Widget _buildMenuItemDetailSheet(Map<String, dynamic> menuItem) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 60.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              // Add detailed item view here
              Text(
                menuItem['name'],
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openCart() {
    // Navigate to cart screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening cart...'),
        backgroundColor: AppColors.appcolor,
      ),
    );
  }
}