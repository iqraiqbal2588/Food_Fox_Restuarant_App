import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Constants/app-colors.dart';

class PremiumBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const PremiumBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, -12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Floating active indicator
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.fastOutSlowIn,
            left: MediaQuery.of(context).size.width / 4 * currentIndex + MediaQuery.of(context).size.width / 8 - 20.w,
            bottom: 70.h,
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.appcolor,
                borderRadius: BorderRadius.circular(2.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.appcolor.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ),

          Row(
            children: [
              _buildPremiumNavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_filled,
                label: 'Home',
                index: 0,
              ),
              _buildPremiumNavItem(
                icon: Icons.search_outlined,
                activeIcon: Icons.search,
                label: 'Discover',
                index: 1,
              ),
              _buildPremiumNavItem(
                icon: Icons.coffee_outlined,
                activeIcon: Icons.coffee,
                label: 'Top Picks',
                index: 2,
              ),
              _buildPremiumNavItem(
                icon: Icons.person_outlined,
                activeIcon: Icons.person,
                label: 'Account',
                index: 3,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    bool isActive = currentIndex == index;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTap(index),
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            height: 88.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Premium icon design
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? AppColors.appcolor.withOpacity(0.08) : Colors.transparent,
                  ),
                  child: Icon(
                    isActive ? activeIcon : icon,
                    size: 24.sp,
                    color: isActive ? AppColors.appcolor : Colors.grey.shade500,
                  ),
                ),

                //SizedBox(height: 6.h),

                // Premium label
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive ? AppColors.appcolor : Colors.grey.shade600,
                    letterSpacing: 0.1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}