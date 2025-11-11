import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class FoodVloggerProfileScreen extends StatefulWidget {
  final String username;

  const FoodVloggerProfileScreen({Key? key, required this.username}) : super(key: key);

  @override
  State<FoodVloggerProfileScreen> createState() => _FoodVloggerProfileScreenState();
}

class _FoodVloggerProfileScreenState extends State<FoodVloggerProfileScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();

  late Map<String, dynamic> userData;

  @override
  void initState() {
    super.initState();

    // Example user data (replace with API or model)
    userData = {
      "profilePic": "https://i.pravatar.cc/150?img=${widget.username.hashCode % 70}",
      "name": widget.username,
      "bio": "🍕 Food lover | 🧑‍🍳 Home Chef | Sharing tasty moments daily!",
      "followers": 12800,
      "following": 350,
      "likes": 210000,
    };
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // 👈 white background
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // AppBar
          SliverAppBar(
            backgroundColor: Colors.white,
            floating: true,
            pinned: true,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Iconsax.arrow_circle_left,size: 40.sp, color: Colors.black),
              onPressed: () => Get.back(),
            ),
            title: Text(
              "@${widget.username}",
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
            centerTitle: true,
          ),

          // Profile Header
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: 20.h),

                // Profile picture
                CircleAvatar(
                  radius: 45.r,
                  backgroundImage: NetworkImage(userData["profilePic"]),
                ),
                SizedBox(height: 12.h),

                // Username
                Text(
                  userData["name"],
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                  ),
                ),
                SizedBox(height: 6.h),

                // Bio
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Text(
                    userData["bio"],
                    style: GoogleFonts.poppins(
                      color: Colors.black.withOpacity(0.7),
                      fontSize: 13.sp,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 16.h),

                // Stats Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStat("Followers", userData["followers"]),
                    _buildDivider(),
                    _buildStat("Following", userData["following"]),
                    _buildDivider(),
                    _buildStat("Likes", userData["likes"]),
                  ],
                ),
                SizedBox(height: 20.h),

                // Follow Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                  onPressed: () {
                    Get.snackbar(
                      "Followed",
                      "You're now following ${widget.username}",
                      backgroundColor: Colors.black,
                      colorText: Colors.white,
                      duration: Duration(seconds: 2),
                    );
                  },
                  child: Text(
                    "Follow",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Divider(color: Colors.black26, thickness: 0.5),
              ],
            ),
          ),

          // Reels Grid Section
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final imageId = 200 + (index % 800);
                  return GestureDetector(
                    onTap: () {
                      Get.snackbar(
                        "Reel",
                        "Opening Reel #$index by ${widget.username}",
                        backgroundColor: Colors.black.withOpacity(0.7),
                        colorText: Colors.white,
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            "https://picsum.photos/id/$imageId/400/700",
                            fit: BoxFit.cover,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black.withOpacity(0.25),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 8.h,
                            left: 8.w,
                            child: Row(
                              children: [
                                Icon(Iconsax.heart,
                                    size: 16.sp, color: Colors.white),
                                SizedBox(width: 4.w),
                                Text(
                                  _formatCount(1200 + index * 10),
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 10.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: 20,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4.w,
                mainAxisSpacing: 4.h,
                childAspectRatio: 9 / 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, int value) {
    return Column(
      children: [
        Text(
          _formatCount(value),
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.black.withOpacity(0.6),
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 25.h,
      width: 1.w,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      color: Colors.black26,
    );
  }
}
