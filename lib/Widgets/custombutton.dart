import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';



class custom_button extends StatelessWidget {
  custom_button({
    Key? key,
    required this.label,
    required this.backgroundcolor,
    this.borderColor = Colors.transparent, // Provide a default value here
    required this.textcolor,
    required this.function,
  });

  final String label;
  final Color backgroundcolor;
  final Color borderColor; // Remove the nullable annotation here
  final Color textcolor;
  final VoidCallback function;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.transparent, backgroundColor: backgroundcolor, disabledForegroundColor: Colors.transparent.withOpacity(0.38), disabledBackgroundColor: Colors.transparent.withOpacity(0.12),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          padding: EdgeInsets.zero,
          minimumSize: Size(380.w, 45.h),
          maximumSize: Size(380.w, 45.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            side: BorderSide(color: borderColor),
          ),
        ),
        onPressed: function,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: textcolor,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class custom_button_icon extends StatelessWidget {
  const custom_button_icon({
    Key? key,
    required this.label,
    required this.backgroundcolor,
    this.borderColor = Colors.transparent,
    required this.textcolor,
    required this.function,
    this.svgPath, // New parameter for the SVG path
  }) : super(key: key);

  final String label;
  final Color backgroundcolor;
  final Color borderColor;
  final Color textcolor;
  final VoidCallback function;
  final String? svgPath; // SVG path parameter

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.transparent, backgroundColor: backgroundcolor, disabledForegroundColor: Colors.transparent.withOpacity(0.38), disabledBackgroundColor: Colors.transparent.withOpacity(0.12),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          padding: EdgeInsets.zero,
          minimumSize: Size(380.w, 45.h),
          maximumSize: Size(380.w, 45.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            side: BorderSide(color: borderColor),
          ),
        ),
        onPressed: function,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(width: 50.w,),

            if (svgPath != null) // Render SVG image only if it's provided
              SvgPicture.asset(
                svgPath!,
                width: 20.sp,
                height: 20.sp,
              ),
            SizedBox(width: 20.w,),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                color: textcolor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class custom_moderate_button extends StatelessWidget {
  custom_moderate_button({
    Key? key,
    required this.label,
    required this.backgroundcolor,
    this.borderColor = Colors.transparent, // Provide a default value here
    required this.textcolor,
    required this.function,
    this.fontSize,
    this.svgPath,
  });

  final String label;
  final double? fontSize;
  final Color backgroundcolor;
  final Color borderColor; // Remove the nullable annotation here
  final Color textcolor;
  final String? svgPath; // SVG path parameter
  final VoidCallback function;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.transparent, backgroundColor: backgroundcolor, disabledForegroundColor: Colors.transparent.withOpacity(0.38), disabledBackgroundColor: Colors.transparent.withOpacity(0.12),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          padding: EdgeInsets.zero,
          minimumSize: Size(115.w, 29.h),
          maximumSize: Size(115.w, 29.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            side: BorderSide(color: borderColor),
          ),
        ),
        onPressed: function,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                  fontSize: fontSize,
                  color: textcolor,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Sen"
              ),
            ),
            if (svgPath != null)
              SizedBox(width: 5.w,),
            if (svgPath != null) // Render SVG image only if it's provided
              SvgPicture.asset(
                svgPath!,
                width: 14.sp,
                height: 14.sp,
              ),

          ],
        ),
      ),
    );
  }
}

