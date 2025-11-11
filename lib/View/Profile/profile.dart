// lib/View/account_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:food_fox/Routes/app-routes.dart';
import 'package:food_fox/Widgets/custombutton.dart';
import 'package:get/get.dart';

import '../../Constants/app-colors.dart' show AppColors;


class AccountScreen extends StatefulWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final String _userName = "John Doe";
  final String _userEmail = "john.doe@example.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Header with User Info
              _buildUserHeader(),

              // Personal Details Section
              _buildPersonalDetails(),

              // For You Section
              _buildForYouSection(),

              // General Section
              _buildGeneralSection(),

              // Terms & Policies
              _buildTermsSection(),

              // Logout Button
              _buildLogoutButton(),

              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25.r),
          bottomRight: Radius.circular(25.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // User Avatar
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.appcolor,
                  AppColors.appcolor.withOpacity(0.7),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.appcolor.withOpacity(0.3),
                  blurRadius: 12,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                _userName.split(' ').map((e) => e[0]).join(),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

          SizedBox(height: 16.h),

          // User Name
          Text(
            _userName,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ).animate().fadeIn(duration: 500.ms).slideY(
            begin: 0.5,
            end: 0,
            curve: Curves.easeOut,
          ),

          SizedBox(height: 4.h),

          // User Email
          Text(
            _userEmail,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey.shade600,
            ),
          ).animate().fadeIn(duration: 500.ms).slideY(
            begin: 0.3,
            end: 0,
            curve: Curves.easeOut,
            delay: 100.ms,
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalDetails() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal Details',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(
            begin: -0.3,
            end: 0,
            curve: Curves.easeOut,
          ),

          SizedBox(height: 16.h),

          Row(
            children: [
              // Orders
              Expanded(
                child: _buildDetailCard(
                  icon: Icons.shopping_bag_outlined,
                  title: 'Orders',
                  subtitle: '12 orders',
                  color: Colors.blue,
                  index: 0,
                ),
              ),

              SizedBox(width: 12.w),

              // Favorites
              Expanded(
                child: _buildDetailCard(
                  icon: Icons.favorite_outline,
                  title: 'Favorites',
                  subtitle: '8 items',
                  color: Colors.red,
                  index: 1,
                ),
              ),

              SizedBox(width: 12.w),

              // Address
              Expanded(
                child: _buildDetailCard(
                  icon: Icons.location_on_outlined,
                  title: 'Address',
                  subtitle: '3 saved',
                  color: Colors.green,
                  index: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required int index,
  }) {
    return Container(
      height: 120.h,
      padding: EdgeInsets.all(4.w),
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 20.sp,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 2.h),

          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10.sp,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms + (index * 150).ms).slideY(
      begin: 0.5,
      end: 0,
      curve: Curves.easeOut,
    );
  }

  Widget _buildForYouSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'For You',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(
            begin: -0.3,
            end: 0,
            curve: Curves.easeOut,
          ),

          SizedBox(height: 12.h),

          Container(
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
            child: Column(
              children: [
                _buildListTile(
                  icon: Icons.workspace_premium_outlined,
                  title: 'Become a Pro',
                  subtitle: 'Get exclusive benefits & discounts',
                  color: Colors.amber.shade700,
                  onTap: () {
                    Get.toNamed(AppRoutes.subscriptionscreen);
                  }

                ),

                Divider(color: Colors.grey.shade200, height: 1.h, indent: 60.w),

                _buildListTile(
                  icon: Icons.card_membership_outlined,
                  title: 'Subscription Plan',
                  subtitle: 'Monthly savings on delivery',
                  color: Colors.purple,
                  onTap: () => _showSubscriptionPlans(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'General',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(
            begin: -0.3,
            end: 0,
            curve: Curves.easeOut,
          ),

          SizedBox(height: 12.h),

          Container(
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
            child: Column(
              children: [
                _buildListTile(
                  icon: Icons.help_outline,
                  title: 'Help Center',
                  subtitle: 'Get help with your orders',
                  color: Colors.blue,
                  onTap: () => _openHelpCenter(),
                ),

                Divider(color: Colors.grey.shade200, height: 1.h, indent: 60.w),

                _buildListTile(
                  icon: Icons.business_center_outlined,
                  title: 'FoodFox for Business',
                  subtitle: 'Corporate meal solutions',
                  color: Colors.green,
                  onTap: () => _openBusinessPage(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Terms & Policies',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(
            begin: -0.3,
            end: 0,
            curve: Curves.easeOut,
          ),

          SizedBox(height: 12.h),

          Container(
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
            child: Column(
              children: [
                _buildListTile(
                  icon: Icons.security_outlined,
                  title: 'Privacy Policy',
                  subtitle: 'How we handle your data',
                  color: Colors.grey.shade700,
                  onTap: () => _openPrivacyPolicy(),
                ),

                Divider(color: Colors.grey.shade200, height: 1.h, indent: 60.w),

                _buildListTile(
                  icon: Icons.description_outlined,
                  title: 'Terms of Service',
                  subtitle: 'User agreement & terms',
                  color: Colors.grey.shade700,
                  onTap: () => _openTermsOfService(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,

  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: Container(
        width: 44.w,
        height: 44.h,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(
          icon,
          color: color,
          size: 20.sp,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12.sp,
          color: Colors.grey.shade600,
        ),
      ),
      trailing: Container(
        width: 32.w,
        height: 32.h,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14.sp,
          color: Colors.grey.shade600,
        ),
      ),
      onTap: onTap,

    );
  }

  Widget _buildLogoutButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Container(
        width: double.infinity,
        height: 50.h,
        child: custom_button(
          label: 'Log Out',
          backgroundcolor: AppColors.appcolor,
          textcolor: AppColors.creamycolor,
         function: (){},
        ),
      ).animate().fadeIn(duration: 600.ms).slideY(
        begin: 0.5,
        end: 0,
        curve: Curves.easeOut,
      ),
    );
  }

  void _showProBenefits() {
    Get.snackbar(
      'Pro Benefits',
      'Exclusive discounts and early access to new features!',
      backgroundColor: AppColors.appcolor,
      colorText: Colors.white,
    );
  }

  void _showSubscriptionPlans() {
    Get.snackbar(
      'Subscription Plans',
      'Choose the plan that fits your needs!',
      backgroundColor: Colors.purple,
      colorText: Colors.white,
    );
  }

  void _openHelpCenter() {
    Get.snackbar(
      'Help Center',
      'Opening help center...',
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  void _openBusinessPage() {
    Get.snackbar(
      'Business Solutions',
      'Explore corporate meal plans!',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void _openPrivacyPolicy() {
    Get.snackbar(
      'Privacy Policy',
      'Opening privacy policy...',
      backgroundColor: Colors.grey.shade700,
      colorText: Colors.white,
    );
  }

  void _openTermsOfService() {
    Get.snackbar(
      'Terms of Service',
      'Opening terms and conditions...',
      backgroundColor: Colors.grey.shade700,
      colorText: Colors.white,
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Log Out',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to log out?',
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
              Get.back();
              Get.snackbar(
                'Logged Out',
                'You have been successfully logged out',
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            },
            child: Text(
              'Log Out',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}