import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

// ✅ Import your Food Vlogger Profile Screen
import '../FoodVloggerProfile/food-vlogger-profile.dart';

class TopPicks extends StatefulWidget {
  const TopPicks({Key? key}) : super(key: key);

  @override
  State<TopPicks> createState() => _TopPicksState();
}

class _TopPicksState extends State<TopPicks> with SingleTickerProviderStateMixin {
  final PageController pageController = PageController();
  int currentPage = 0;
  bool isPaused = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  Map<String, dynamic> _generateReelData(int index) {
    final foodTypes = [
      "Italian",
      "Mexican",
      "Asian",
      "Dessert",
      "Healthy",
      "Street Food",
      "BBQ",
      "Seafood",
      "Vegan",
      "Fusion"
    ];
    final difficulties = ["Easy", "Medium", "Hard"];
    final captions = [
      "Exploring the world of flavors one dish at a time 🍽️✨ #Foodie #Delicious",
      "Cooking up something special today! 🧑‍🍳🔥 #HomeChef #FoodLover",
      "The secret to perfect flavor is in the details 🌶️👌 #CookingTips #Food",
      "From my kitchen to yours! Hope you enjoy this recipe 🍳❤️ #HomeCooking",
      "This dish will transport you to food heaven! 🚀🍛 #FoodTravel #Recipes",
      "Simple ingredients, extraordinary taste! 🥗💫 #HealthyEating #Food"
    ];

    return {
      "username": "foodie_${index % 1000}",
      "caption": captions[index % captions.length],
      "isLiked": false,
      "isSaved": false,
      "isMuted": false,
      "commentsCount": 128 + (index % 50) * 12,
      "likesCount": 2450 + (index % 100) * 156,
      "foodType": foodTypes[index % foodTypes.length],
      "prepTime": "${15 + (index % 30)} min",
      "difficulty": difficulties[index % difficulties.length],
      "imageId": 200 + (index % 800),
    };
  }

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeIn));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    pageController.dispose();
    super.dispose();
  }

  void _likeAnimation(int index) => setState(() {});
  void _saveAnimation(int index) => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _fadeAnimation.value,
              child: PageView.builder(
                controller: pageController,
                scrollDirection: Axis.vertical,
                itemCount: 1000,
                onPageChanged: (page) {
                  setState(() {
                    currentPage = page;
                    isPaused = false;
                    _animationController.forward(from: 0.0);
                  });
                },
                itemBuilder: (context, index) {
                  final reelData = _generateReelData(index);
                  return _buildReelItem(reelData, index);
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildReelItem(Map<String, dynamic> reelData, int index) {
    return GestureDetector(
      onTap: () => setState(() => isPaused = !isPaused),
      onDoubleTap: () => _showHeartAnimation(context),
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: Colors.black,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    "https://picsum.photos/id/${reelData["imageId"]}/500/900",
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.grey.shade900,
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                                : null,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                        stops: [0.0, 0.6, 1.0],
                      ),
                    ),
                  ),
                  if (isPaused)
                    Container(
                      color: Colors.black.withOpacity(0.5),
                      child: Center(
                        child: Icon(Icons.play_circle_fill_rounded,
                            size: 80.w, color: Colors.white.withOpacity(0.9)),
                      ),
                    ),
                ],
              ),
            ),
          ),
          _buildRightSideActions(reelData),
          _buildBottomContent(reelData),
        ],
      ),
    );
  }

  Widget _buildRightSideActions(Map<String, dynamic> reelData) {
    return Positioned(
      right: 16.w,
      bottom: 40.h,
      child: Column(
        children: [
          _buildActionButton(
            icon: Iconsax.profile_circle,
            label: '',
            onTap: () => _viewProfile(reelData["username"]),
            isProfile: true,
          ),
          SizedBox(height: 20.h),
          _buildActionButton(
            icon: Iconsax.heart,
            label: _formatCount(reelData["likesCount"]),
            onTap: () => _likeAnimation(currentPage),
          ),
          SizedBox(height: 20.h),
          _buildActionButton(
            icon: Iconsax.message,
            label: _formatCount(reelData["commentsCount"]),
            onTap: () => _openComments(),
          ),
          SizedBox(height: 20.h),
          _buildActionButton(
            icon: Iconsax.bookmark,
            label: 'Save',
            onTap: () => _saveAnimation(currentPage),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isProfile = false,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: isProfile ? 22.sp : 20.sp),
          ),
        ),
        if (label.isNotEmpty) ...[
          SizedBox(height: 6.h),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10.sp,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ]
      ],
    );
  }

  Widget _buildBottomContent(Map<String, dynamic> reelData) {
    return Positioned(
      left: 16.w,
      bottom: 40.h,
      right: 100.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "@${reelData["username"]}",
            style: GoogleFonts.poppins(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 8.h),
          Text(
            reelData["caption"],
            style: GoogleFonts.poppins(
              fontSize: 14.sp,
              color: Colors.white.withOpacity(0.95),
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 16.h),
          GestureDetector(
            onTap: () => _tryRecipe(reelData),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: Colors.red.shade500,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.restaurant_menu_rounded,
                      color: Colors.white, size: 16.sp),
                  SizedBox(width: 6.w),
                  Text(
                    'Order Now',
                    style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showHeartAnimation(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => Center(
        child: Icon(Icons.favorite_rounded,
            size: 100.w, color: Colors.white.withOpacity(0.9)),
      ),
    );
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  // ✅ Navigation to FoodVloggerProfileScreen
  void _viewProfile(String username) {
    Get.to(
          () => FoodVloggerProfileScreen(username: username),
      transition: Transition.cupertino,
      duration: const Duration(milliseconds: 400),
    );
  }

  // ✅ Comment Bottom Sheet (Light Version)

  void _openComments() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.88,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, scrollController) => _buildProCommentsSheet(scrollController),
      ),
    );
  }

  Widget _buildProCommentsSheet(ScrollController scrollController) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 25,
            spreadRadius: 2,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Column(
        children: [
          // 🔹 Enhanced Drag Handle with Animation
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Container(
              width: 60.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4.r),
                gradient: LinearGradient(
                  colors: [
                    Colors.grey.shade500,
                    Colors.grey.shade400,
                    Colors.grey.shade300,
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 400.ms).scaleXY(begin: 0.8, end: 1),
          ),

          // 🔹 Enhanced Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'Comments',
                      style: GoogleFonts.poppins(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colors.red.shade100),
                      ),
                      child: Text(
                        '128',
                        style: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.red.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(Icons.close_rounded, color: Colors.grey.shade700, size: 22.sp),
                    onPressed: () => Get.back(),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.5, end: 0),
          ),

          Divider(thickness: 1, height: 1, color: Colors.grey.shade200),

          // 🔹 Comments List with Enhanced Animations
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              itemCount: 15,
              itemBuilder: (context, index) {
                return _buildCommentCard(index)
                    .animate()
                    .fadeIn(delay: (index * 100).ms, duration: 500.ms)
                    .slideX(begin: 0.5, end: 0, curve: Curves.easeOutCubic);
              },
            ),
          ),

          // 🔹 Enhanced Comment Input Bar
          SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade200, width: 1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // User Avatar with Animation
                  Container(
                    width: 42.w,
                    height: 42.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.red.shade200, width: 2.w),
                    ),
                    child: CircleAvatar(
                      radius: 18.r,
                      backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=1"),
                    ),
                  ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

                  SizedBox(width: 12.w),

                  // Enhanced Input Field
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(25.r),
                        border: Border.all(color: Colors.grey.shade300, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: InputDecoration(
                                hintText: "Share your thoughts...",
                                hintStyle: GoogleFonts.poppins(
                                  color: Colors.grey.shade500,
                                  fontSize: 14.sp,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                              ),
                              maxLines: 1,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          // Emoji Button with Animation
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.all(6.w),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade50,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.emoji_emotions_outlined,
                                color: Colors.orange.shade600,
                                size: 20.sp,
                              ),
                            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                                .scale(duration: 2000.ms, ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 12.w),

                  // Enhanced Send Button
                  Container(
                    width: 46.w,
                    height: 46.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.red.shade500,
                          Colors.red.shade400,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(23.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.shade300.withOpacity(0.5),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(23.r),
                        child: Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentCard(int index) {
    final isLiked = index % 3 == 0; // Some comments are pre-liked
    final likeCount = 20 + index;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Enhanced Avatar with Badge
          Stack(
            children: [
              Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: index % 2 == 0 ? Colors.red.shade200 : Colors.blue.shade200,
                    width: 2.w,
                  ),
                ),
                child: CircleAvatar(
                  radius: 20.r,
                  backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=${index + 5}"),
                ),
              ),
              // Online indicator badge
              if (index % 4 == 0)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 12.w,
                    height: 12.h,
                    decoration: BoxDecoration(
                      color: Colors.green.shade500,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5.w),
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(width: 12.w),

          // Enhanced Comment Content
          Expanded(
            child: Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
                border: Border.all(color: Colors.grey.shade100, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with username and time
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Foodie_${index + 1}",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          if (index % 5 == 0) // Verified badge for some users
                            Icon(Icons.verified_rounded, color: Colors.blue.shade500, size: 14.sp),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.star_rounded, color: Colors.amber.shade500, size: 14.sp),
                          SizedBox(width: 2.w),
                          Text(
                            "${4 + (index % 2)}.${index % 2 == 0 ? '8' : '5'}",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade600,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 6.h),

                  // Comment text with better styling
                  Text(
                    _getCommentText(index),
                    style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontSize: 13.5.sp,
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  // Enhanced Action Buttons
                  Row(
                    children: [
                      // Like Button with Animation
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: isLiked ? Colors.red.shade50 : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: isLiked ? Colors.red.shade200 : Colors.grey.shade300,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                size: 16.sp,
                                color: isLiked ? Colors.red.shade500 : Colors.grey.shade600,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                likeCount.toString(),
                                style: GoogleFonts.poppins(
                                  color: isLiked ? Colors.red.shade600 : Colors.grey.shade600,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ).animate(onPlay: (controller) {
                          if (isLiked) controller.repeat(reverse: true);
                        }).scale(duration: 1500.ms, ),
                      ),

                      SizedBox(width: 16.w),

                      // Reply Button
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Text(
                            "Reply",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ),

                      Spacer(),

                      // Time ago with icon
                      Row(
                        children: [
                          Icon(Icons.schedule_rounded, color: Colors.grey.shade400, size: 12.sp),
                          SizedBox(width: 2.w),
                          Text(
                            "${index + 1}h ago",
                            style: GoogleFonts.poppins(
                              color: Colors.grey.shade500,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getCommentText(int index) {
    final comments = [
      "This dish looks absolutely incredible! 🤤 The presentation is top-notch!",
      "I tried this recipe last week and it was amazing! Definitely recommend! 🔥",
      "The flavors in this dish are perfectly balanced. Great job! 👏",
      "Can you share the recipe? This looks too good not to try! 🍽️",
      "The colors and textures are so appealing! Visual feast! 🌈",
      "I've been looking for a good version of this recipe. Thanks for sharing!",
      "The presentation is restaurant-quality! Beautiful work! 💫",
      "This makes me so hungry! Can't wait to try making it myself.",
      "The ingredients look so fresh and high-quality. Great choice!",
      "I love how detailed your instructions are. Very helpful for beginners!",
      "The sauce looks perfect! What's your secret? 🤔",
      "This is my favorite dish! Your version looks even better than the original!",
      "The portion size looks perfect. Not too much, not too little!",
      "I can almost smell it through the screen! Amazing work! 👨‍🍳",
      "The garnish really brings everything together. Nice touch!",
    ];
    return comments[index % comments.length];
  }
  void _tryRecipe(Map<String, dynamic> reelData) {
    Get.snackbar(
      'Recipe',
      'Opening ${reelData["foodType"]} recipe',
      backgroundColor: Colors.red.shade500,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }
}
