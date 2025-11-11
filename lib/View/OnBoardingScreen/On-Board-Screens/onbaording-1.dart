import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Constants/app-images.dart';

class BuildPage extends StatelessWidget {


  final String urlImage;
  final String title;
  final String subtitle;

  const BuildPage({ required this.urlImage,required this.title, required this.subtitle, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 130.h,),
          Container(
            width: double.maxFinite,
            // color: Colors.black,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10.w,right: 10.w),
                  child: SizedBox(
                    // width:190.w,
                    // height:190.h,
                    child: Image.asset(
                     AppImages.onboarding,
                    ),
                  ),
                ),


              ],
            ),
          ),
          SizedBox(height: 40.h,),
          Padding(
            padding: EdgeInsets.only(left: 6.w,right: 6.w),
            child: Column(
              children: [
                Text(
                    title,
                    style: TextStyle(fontWeight: FontWeight.w600,fontSize: 24.sp,color: Colors.black)
                ),
                SizedBox(height: 10.h,),

                Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp,color: Colors.black)

                ),

              ],
            ),
          ),
          SizedBox(height: 80.h,),

        ],
      ),
    ); }}