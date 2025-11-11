// lib/View/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:food_fox/Constants/app-colors.dart';
import 'package:food_fox/Widgets/custombutton.dart';
import 'package:get/get.dart';
import '../../Constants/app-images.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>>? initialItems;

  const CartScreen({
    Key? key,
    this.initialItems,
  }) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> _cartItems = [];

  @override
  void initState() {
    super.initState();
    // Initialize with provided items or empty list
    _cartItems = widget.initialItems ?? [];
  }

  double get _subtotal {
    return _cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));
  }

  double get _deliveryFee => _cartItems.isNotEmpty ? 2.99 : 0.0;
  double get _tax => _subtotal * 0.08;
  double get _total => _subtotal + _deliveryFee + _tax;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: _cartItems.isEmpty ? _buildEmptyCart() : _buildCartWithItems(),
      bottomNavigationBar: _cartItems.isEmpty ? null : _buildBottomBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.appcolor,
      elevation: 0,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart_rounded,
            color: Colors.white,
            size: 22.sp,
          ),
          SizedBox(width: 8.w),
          Text(
            'My Cart',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
      centerTitle: true,
      actions: [
        if (_cartItems.isNotEmpty)
          Container(
            margin: EdgeInsets.only(right: 8.w),
            child: IconButton(
              icon: Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.white,
                  size: 22.sp,
                ),
              ),
              onPressed: _clearCart,
            ),
          ),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.h),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.2),
                Colors.white.withOpacity(0.1),
                Colors.transparent,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          height: 1.h,
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 150.w,
          height: 150.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.shopping_cart_outlined,
            size: 60.sp,
            color: Colors.grey.shade400,
          ),
        ),
        SizedBox(height: 30.h),
        Text(
          'Your cart is empty',
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade600,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'Add some delicious food to get started!',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.grey.shade500,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 30.h),
        Container(
          width: 200.w,
          height: 50.h,
          child: custom_button(
            label: 'Browse Menu',
            backgroundcolor: AppColors.creamycolor,
            textcolor: AppColors.appcolor,
            function: () {
              Get.back(); // Go back to previous screen
            },
          ),
        ),
      ],
    ).animate().fadeIn(duration: 600.ms).scale(
      begin: Offset(0.9, 0.9),
      end: Offset(1, 1),
    );
  }

  Widget _buildCartWithItems() {
    return Column(
      children: [
        // Cart Items List
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            physics: const BouncingScrollPhysics(),
            itemCount: _cartItems.length,
            itemBuilder: (context, index) {
              return _buildCartItem(_cartItems[index], index);
            },
          ),
        ),

        // Order Summary
        _buildOrderSummary(),
      ],
    );
  }

  Widget _buildCartItem(Map<String, dynamic> item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Food Image
          Container(
            width: 100.w,
            height: 100.h,
            margin: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              color: Colors.grey.shade200,
              image: DecorationImage(
                image: AssetImage(item['image']),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Food Details
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 12.w, right: 12.w, bottom: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Food Name and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item['name'],
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '\$${item['price'].toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.appcolor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 4.h),

                  // Food Description
                  Text(
                    item['description'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 8.h),

                  // Customizations
                  if (item['customizations'] != null && item['customizations'].isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 6.w,
                          runSpacing: 4.h,
                          children: item['customizations'].map<Widget>((customization) {
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppColors.appcolor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                customization,
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: AppColors.appcolor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 8.h),
                      ],
                    ),

                  // Quantity Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Quantity Controls
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            // Decrease Button
                            IconButton(
                              icon: Icon(
                                Icons.remove_rounded,
                                size: 18.sp,
                                color: item['quantity'] > 1 ? AppColors.appcolor : Colors.grey.shade400,
                              ),
                              onPressed: item['quantity'] > 1
                                  ? () => _updateQuantity(item['id'], item['quantity'] - 1)
                                  : null,
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints(
                                minWidth: 36.w,
                                minHeight: 36.h,
                              ),
                            ),

                            // Quantity Display
                            Container(
                              width: 30.w,
                              alignment: Alignment.center,
                              child: Text(
                                item['quantity'].toString(),
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            // Increase Button
                            IconButton(
                              icon: Icon(
                                Icons.add_rounded,
                                size: 18.sp,
                                color: AppColors.appcolor,
                              ),
                              onPressed: () => _updateQuantity(item['id'], item['quantity'] + 1),
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints(
                                minWidth: 36.w,
                                minHeight: 36.h,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Remove Item
                      IconButton(
                        icon: Container(
                          width: 36.w,
                          height: 36.h,
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.delete_outline_rounded,
                            size: 18.sp,
                            color: Colors.red,
                          ),
                        ),
                        onPressed: () => _removeItem(item['id']),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms + (index * 100).ms).slideX(
      begin: 0.5,
      end: 0,
      curve: Curves.easeOut,
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 0,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Order Summary Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order Summary',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${_cartItems.length} ${_cartItems.length == 1 ? 'item' : 'items'}',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Price Breakdown
          _buildPriceRow('Subtotal', _subtotal),
          SizedBox(height: 8.h),
          _buildPriceRow('Delivery Fee', _deliveryFee),
          SizedBox(height: 8.h),
          _buildPriceRow('Tax (8%)', _tax),

          SizedBox(height: 12.h),

          // Divider
          Divider(color: Colors.grey.shade300, height: 1.h),

          SizedBox(height: 12.h),

          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                '\$${_total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.appcolor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.grey.shade600,
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade200, width: 1.h),
        ),
      ),
      child: Row(
        children: [
          // Total Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total Amount',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  '\$${_total.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.appcolor,
                  ),
                ),
              ],
            ),
          ),

          // Checkout Button
          Container(
            width: 160.w,
            height: 50.h,
            child: custom_button(
              backgroundcolor: AppColors.appcolor,
              textcolor: AppColors.creamycolor,
              function: _proceedToCheckout,
              label: 'Checkout',
            ),
          ),
        ],
      ),
    );
  }

  void _updateQuantity(String itemId, int newQuantity) {
    setState(() {
      final index = _cartItems.indexWhere((item) => item['id'] == itemId);
      if (index != -1) {
        if (newQuantity > 0) {
          _cartItems[index]['quantity'] = newQuantity;
        } else {
          _cartItems.removeAt(index);
        }
      }
    });
  }

  void _removeItem(String itemId) {
    setState(() {
      _cartItems.removeWhere((item) => item['id'] == itemId);
    });
  }

  void _clearCart() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Clear Cart',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to remove all items from your cart?',
          style: TextStyle(fontSize: 14.sp),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _cartItems.clear();
              });
              Get.back();
            },
            child: Text(
              'Clear',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _proceedToCheckout() {
    // Navigate to checkout screen
    Get.snackbar(
      'Checkout',
      'Proceeding to checkout with \$${_total.toStringAsFixed(2)}',
      backgroundColor: AppColors.appcolor,
      colorText: Colors.white,
    );
  }
}