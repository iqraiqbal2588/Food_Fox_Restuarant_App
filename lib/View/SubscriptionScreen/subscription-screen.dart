// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:get/get.dart';
//
// class SubscriptionPlanScreen extends StatefulWidget {
//   const SubscriptionPlanScreen({Key? key}) : super(key: key);
//
//   @override
//   State<SubscriptionPlanScreen> createState() => _SubscriptionPlanScreenState();
// }
//
// class _SubscriptionPlanScreenState extends State<SubscriptionPlanScreen> {
//   int _selectedPlan = 1; // 0=Basic, 1=Premium, 2=Pro
//   final bool _isYearly = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Header
//             _buildHeader(),
//
//             Expanded(
//               child: SingleChildScrollView(
//                 physics: const BouncingScrollPhysics(),
//                 padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
//                 child: Column(
//                   children: [
//                     // Hero Section
//                     _buildHeroSection(),
//
//                     SizedBox(height: 30.h),
//
//                     // Toggle Switch
//                     _buildPlanToggle(),
//
//                     SizedBox(height: 30.h),
//
//                     // Plans Grid
//                     _buildPlansGrid(),
//
//                     SizedBox(height: 30.h),
//
//                     // Features Comparison
//                     _buildFeaturesComparison(),
//
//                     SizedBox(height: 40.h),
//
//                     // FAQ Section
//                     _buildFAQSection(),
//                   ],
//                 ),
//               ),
//             ),
//
//             // Bottom Button
//             _buildBottomButton(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: () => Get.back(),
//             child: Container(
//               width: 40.w,
//               height: 40.h,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(Icons.arrow_back_rounded, color: Colors.grey.shade700, size: 20.sp),
//             ),
//           ),
//           SizedBox(width: 16.w),
//           Text(
//             'Subscription Plans',
//             style: GoogleFonts.poppins(
//               fontSize: 20.sp,
//               fontWeight: FontWeight.w700,
//               color: Colors.black87,
//             ),
//           ),
//           Spacer(),
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//             decoration: BoxDecoration(
//               color: Colors.red.shade50,
//               borderRadius: BorderRadius.circular(12.r),
//               border: Border.all(color: Colors.red.shade100),
//             ),
//             child: Text(
//               'Save 40%',
//               style: GoogleFonts.poppins(
//                 fontSize: 12.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.red.shade600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.5, end: 0);
//   }
//
//   Widget _buildHeroSection() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(24.w),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             Colors.red.shade500,
//             Colors.orange.shade500,
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(24.r),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.red.shade300.withOpacity(0.4),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: EdgeInsets.all(12.w),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.2),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 24.sp),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Text(
//                   'Unlock Premium Benefits',
//                   style: GoogleFonts.poppins(
//                     fontSize: 18.sp,
//                     fontWeight: FontWeight.w700,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 16.h),
//           Text(
//             'Get FREE delivery on orders above ₹1000, exclusive discounts, priority support and much more!',
//             style: GoogleFonts.poppins(
//               fontSize: 14.sp,
//               color: Colors.white.withOpacity(0.9),
//               height: 1.5,
//             ),
//           ),
//           SizedBox(height: 16.h),
//           Row(
//             children: [
//               Icon(Icons.check_circle_rounded, color: Colors.white, size: 16.sp),
//               SizedBox(width: 8.w),
//               Text('Free Delivery', style: GoogleFonts.poppins(color: Colors.white, fontSize: 13.sp)),
//               SizedBox(width: 16.w),
//               Icon(Icons.check_circle_rounded, color: Colors.white, size: 16.sp),
//               SizedBox(width: 8.w),
//               Text('Exclusive Offers', style: GoogleFonts.poppins(color: Colors.white, fontSize: 13.sp)),
//             ],
//           ),
//         ],
//       ),
//     ).animate().fadeIn(delay: 300.ms).scale(begin: 0.9, end: 1);
//   }
//
//   Widget _buildPlanToggle() {
//     return Container(
//       padding: EdgeInsets.all(8.w),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Expanded(
//             child: GestureDetector(
//               onTap: () => setState(() {}),
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
//                 decoration: BoxDecoration(
//                   color: !_isYearly ? Colors.white : Colors.transparent,
//                   borderRadius: BorderRadius.circular(12.r),
//                   boxShadow: !_isYearly ? [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ] : null,
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       'Monthly',
//                       style: GoogleFonts.poppins(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: !_isYearly ? Colors.black87 : Colors.grey.shade600,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       'Pay as you go',
//                       style: GoogleFonts.poppins(
//                         fontSize: 10.sp,
//                         color: !_isYearly ? Colors.grey.shade600 : Colors.grey.shade500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: GestureDetector(
//               onTap: () => setState(() {}),
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
//                 decoration: BoxDecoration(
//                   color: _isYearly ? Colors.white : Colors.transparent,
//                   borderRadius: BorderRadius.circular(12.r),
//                   boxShadow: _isYearly ? [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ] : null,
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       'Yearly',
//                       style: GoogleFonts.poppins(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: _isYearly ? Colors.black87 : Colors.grey.shade600,
//                       ),
//                     ),
//                     SizedBox(height: 4.h),
//                     Text(
//                       'Save 40%',
//                       style: GoogleFonts.poppins(
//                         fontSize: 10.sp,
//                         color: _isYearly ? Colors.red.shade600 : Colors.grey.shade500,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5, end: 0);
//   }
//
//   Widget _buildPlansGrid() {
//     final plans = [
//       {
//         'title': 'Basic',
//         'subtitle': 'For occasional foodies',
//         'monthlyPrice': 'Free',
//         'yearlyPrice': 'Free',
//         'originalPrice': '',
//         'features': [
//           'Free delivery on orders above ₹500',
//           'Basic customer support',
//           '5% discount on selected restaurants',
//         ],
//         'color': Colors.blue.shade500,
//         'icon': Icons.fastfood_rounded,
//       },
//       {
//         'title': 'Premium',
//         'subtitle': 'Most Popular',
//         'monthlyPrice': '₹199',
//         'yearlyPrice': '₹1,399',
//         'originalPrice': '₹2,388',
//         'features': [
//           'FREE delivery on orders above ₹1000',
//           'Priority customer support',
//           '15% discount on all restaurants',
//           'Early access to new features',
//           'No surge pricing',
//         ],
//         'color': Colors.orange.shade500,
//         'icon': Icons.star_rounded,
//         'isPopular': true,
//       },
//       {
//         'title': 'Pro',
//         'subtitle': 'For food enthusiasts',
//         'monthlyPrice': '₹399',
//         'yearlyPrice': '₹2,799',
//         'originalPrice': '₹4,788',
//         'features': [
//           'FREE delivery on all orders',
//           '24/7 priority support',
//           '20% discount on all orders',
//           'Exclusive restaurant access',
//           'Personal food concierge',
//           'Gourmet meal planning',
//         ],
//         'color': Colors.purple.shade500,
//         'icon': Icons.diamond_rounded,
//       },
//     ];
//
//     return Column(
//       children: [
//         ...List.generate(plans.length, (index) {
//           final plan = plans[index];
//           final isSelected = _selectedPlan == index;
//
//           return Container(
//             width: double.infinity,
//             margin: EdgeInsets.only(bottom: 16.h),
//             padding: EdgeInsets.all(20.w),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20.r),
//               border: Border.all(
//                 color: isSelected ? plan['color'] as Color : Colors.grey.shade200,
//                 width: isSelected ? 2 : 1,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(isSelected ? 0.1 : 0.05),
//                   blurRadius: isSelected ? 15 : 8,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           padding: EdgeInsets.all(8.w),
//                           decoration: BoxDecoration(
//                             color: plan['color'] as Color,
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(plan['icon'] as IconData, color: Colors.white, size: 18.sp),
//                         ),
//                         SizedBox(width: 12.w),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               plan['title'] as String,
//                               style: GoogleFonts.poppins(
//                                 fontSize: 18.sp,
//                                 fontWeight: FontWeight.w700,
//                                 color: Colors.black87,
//                               ),
//                             ),
//                             Text(
//                               plan['subtitle'] as String,
//                               style: GoogleFonts.poppins(
//                                 fontSize: 12.sp,
//                                 color: Colors.grey.shade600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     if (plan['isPopular'] != null && plan['isPopular'] as bool)
//                       Container(
//                         padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.orange.shade500, Colors.red.shade500],
//                           ),
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         child: Text(
//                           'POPULAR',
//                           style: GoogleFonts.poppins(
//                             fontSize: 10.sp,
//                             color: Colors.white,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//
//                 SizedBox(height: 16.h),
//
//                 // Price
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           _isYearly ? plan['yearlyPrice'] as String : plan['monthlyPrice'] as String,
//                           style: GoogleFonts.poppins(
//                             fontSize: 28.sp,
//                             fontWeight: FontWeight.w800,
//                             color: plan['color'] as Color,
//                           ),
//                         ),
//                         SizedBox(width: 4.w),
//                         Text(
//                           _isYearly ? '/year' : '/month',
//                           style: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             color: Colors.grey.shade600,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                     if (_isYearly && (plan['originalPrice'] as String).isNotEmpty)
//                       Text(
//                         plan['originalPrice'] as String,
//                         style: GoogleFonts.poppins(
//                           fontSize: 14.sp,
//                           color: Colors.grey.shade500,
//                           decoration: TextDecoration.lineThrough,
//                         ),
//                       ),
//                   ],
//                 ),
//
//                 SizedBox(height: 16.h),
//
//                 // Features
//                 ...List.generate(plan['features'] as List<String>, (featureIndex) {
//                   return Padding(
//                     padding: EdgeInsets.only(bottom: 8.h),
//                     child: Row(
//                       children: [
//                         Icon(Icons.check_circle_rounded, color: Colors.green.shade500, size: 16.sp),
//                         SizedBox(width: 8.w),
//                         Expanded(
//                           child: Text(
//                             plan['features'][featureIndex] as String,
//                             style: GoogleFonts.poppins(
//                               fontSize: 13.sp,
//                               color: Colors.grey.shade700,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//
//                 SizedBox(height: 20.h),
//
//                 // Select Button
//                 Container(
//                   width: double.infinity,
//                   height: 50.h,
//                   decoration: BoxDecoration(
//                     gradient: isSelected ? LinearGradient(
//                       colors: [plan['color'] as Color, (plan['color'] as Color).withOpacity(0.8)],
//                     ) : null,
//                     color: isSelected ? null : Colors.grey.shade100,
//                     borderRadius: BorderRadius.circular(12.r),
//                     border: Border.all(
//                       color: isSelected ? Colors.transparent : Colors.grey.shade300,
//                     ),
//                   ),
//                   child: Material(
//                     color: Colors.transparent,
//                     child: InkWell(
//                       onTap: () => setState(() => _selectedPlan = index),
//                       borderRadius: BorderRadius.circular(12.r),
//                       child: Center(
//                         child: Text(
//                           isSelected ? 'Selected' : 'Select Plan',
//                           style: GoogleFonts.poppins(
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.w600,
//                             color: isSelected ? Colors.white : Colors.grey.shade700,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ).animate().fadeIn(delay: (700 + (index * 200)).ms).slideY(begin: 0.5, end: 0);
//         }),
//       ],
//     );
//   }
//
//   Widget _buildFeaturesComparison() {
//     final features = [
//       {'feature': 'Free Delivery', 'basic': '₹500+', 'premium': '₹1000+', 'pro': 'All Orders'},
//       {'feature': 'Discount', 'basic': '5%', 'premium': '15%', 'pro': '20%'},
//       {'feature': 'Support', 'basic': 'Basic', 'premium': 'Priority', 'pro': '24/7 VIP'},
//       {'feature': 'Surge Pricing', 'basic': 'Yes', 'premium': 'No', 'pro': 'No'},
//       {'feature': 'Exclusive Access', 'basic': 'No', 'premium': 'Limited', 'pro': 'Full'},
//     ];
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Plan Comparison',
//           style: GoogleFonts.poppins(
//             fontSize: 18.sp,
//             fontWeight: FontWeight.w700,
//             color: Colors.black87,
//           ),
//         ),
//         SizedBox(height: 16.h),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16.r),
//             border: Border.all(color: Colors.grey.shade200),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 8,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               // Header
//               Container(
//                 padding: EdgeInsets.all(16.w),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade50,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(16.r),
//                     topRight: Radius.circular(16.r),
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       flex: 2,
//                       child: Text(
//                         'Features',
//                         style: GoogleFonts.poppins(
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: Center(
//                         child: Text(
//                           'Basic',
//                           style: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.blue.shade600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: Center(
//                         child: Text(
//                           'Premium',
//                           style: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.orange.shade600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: Center(
//                         child: Text(
//                           'Pro',
//                           style: GoogleFonts.poppins(
//                             fontSize: 12.sp,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.purple.shade600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Features List
//               ...List.generate(features.length, (index) {
//                 final feature = features[index];
//                 return Container(
//                   padding: EdgeInsets.all(16.w),
//                   decoration: BoxDecoration(
//                     border: Border(
//                       bottom: BorderSide(color: Colors.grey.shade100, width: 1),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         flex: 2,
//                         child: Text(
//                           feature['feature']!,
//                           style: GoogleFonts.poppins(
//                             fontSize: 13.sp,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.grey.shade700,
//                           ),
//                         ),
//                       ),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             feature['basic']!,
//                             style: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               color: Colors.blue.shade600,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             feature['premium']!,
//                             style: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               color: Colors.orange.shade600,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             feature['pro']!,
//                             style: GoogleFonts.poppins(
//                               fontSize: 12.sp,
//                               color: Colors.purple.shade600,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               }),
//             ],
//           ),
//         ),
//       ],
//     ).animate().fadeIn(delay: 1300.ms).slideY(begin: 0.5, end: 0);
//   }
//
//   Widget _buildFAQSection() {
//     final faqs = [
//       {
//         'question': 'Can I cancel my subscription anytime?',
//         'answer': 'Yes, you can cancel your subscription anytime. No questions asked.'
//       },
//       {
//         'question': 'Do the discounts apply to all restaurants?',
//         'answer': 'Premium and Pro plans offer discounts across all partner restaurants.'
//       },
//       {
//         'question': 'Is there a free trial?',
//         'answer': 'We offer a 7-day free trial for Premium and Pro plans.'
//       },
//       {
//         'question': 'How does free delivery work?',
//         'answer': 'Free delivery is automatically applied at checkout for eligible orders.'
//       },
//     ];
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Frequently Asked Questions',
//           style: GoogleFonts.poppins(
//             fontSize: 18.sp,
//             fontWeight: FontWeight.w700,
//             color: Colors.black87,
//           ),
//         ),
//         SizedBox(height: 16.h),
//         ...List.generate(faqs.length, (index) {
//           return Container(
//             margin: EdgeInsets.only(bottom: 12.h),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12.r),
//               border: Border.all(color: Colors.grey.shade200),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.03),
//                   blurRadius: 4,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: ExpansionTile(
//               tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//               title: Text(
//                 faqs[index]['question']!,
//                 style: GoogleFonts.poppins(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.black87,
//                 ),
//               ),
//               children: [
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                   child: Text(
//                     faqs[index]['answer']!,
//                     style: GoogleFonts.poppins(
//                       fontSize: 13.sp,
//                       color: Colors.grey.shade600,
//                       height: 1.5,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }),
//       ],
//     ).animate().fadeIn(delay: 1500.ms).slideY(begin: 0.5, end: 0);
//   }
//
//   Widget _buildBottomButton() {
//     final plans = ['Basic', 'Premium', 'Pro'];
//     final prices = _isYearly ? ['Free', '₹1,399/year', '₹2,799/year'] : ['Free', '₹199/month', '₹399/month'];
//
//     return SafeArea(
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           border: Border(
//             top: BorderSide(color: Colors.grey.shade200, width: 1),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 10,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     plans[_selectedPlan],
//                     style: GoogleFonts.poppins(
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   Text(
//                     prices[_selectedPlan],
//                     style: GoogleFonts.poppins(
//                       fontSize: 14.sp,
//                       color: Colors.grey.shade600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(
//               width: 180.w,
//               height: 50.h,
//               child: Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Colors.red.shade500, Colors.orange.shade500],
//                   ),
//                   borderRadius: BorderRadius.circular(25.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.red.shade300.withOpacity(0.5),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Material(
//                   color: Colors.transparent,
//                   child: InkWell(
//                     onTap: () {
//                       // Handle subscription
//                       Get.snackbar(
//                         'Success',
//                         '${plans[_selectedPlan]} plan selected!',
//                         backgroundColor: Colors.green.shade500,
//                         colorText: Colors.white,
//                       );
//                     },
//                     borderRadius: BorderRadius.circular(25.r),
//                     child: Center(
//                       child: Text(
//                         'Subscribe Now',
//                         style: GoogleFonts.poppins(
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ).animate(onPlay: (controller) => controller.repeat(reverse: true))
//                   .scale(duration: 2000.ms, begin: 0.98, end: 1.02),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }