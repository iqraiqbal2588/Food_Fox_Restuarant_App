
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app-colors.dart';




Widget indicator(String title, Color color) {
  return Row(
    children: [
      Icon(Icons.rectangle, color: color).marginOnly(right: 15),
      BodyText(title),
    ],
  ).marginOnly(right: 10);
}

Widget fieldTitle(String title) {
  return BodyText(
    title,
    fontsize: 13,
    weight: FontWeight.w500,
  ).marginOnly(bottom: 5);
}




EdgeInsetsGeometry get pageMargin =>
    const EdgeInsets.symmetric(horizontal: 15, vertical: 10);

//on bording bold text
class OnBordingTitleText extends StatelessWidget {
  const OnBordingTitleText(
      this.text, {
        Key? key,
        this.fontsize,
        this.weight,
        this.color,
        this.align,
        this.maxline,
        this.overflow,
      }) : super(key: key);
  final String text;
  final double? fontsize;
  final Color? color;
  final TextAlign? align;
  final FontWeight? weight;
  final int? maxline;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxline,
      overflow: overflow,
      style: GoogleFonts.raleway(
        fontSize: fontsize ?? 22.sp,
        color: color ?? AppColors.blackColor,
        fontWeight: weight ?? FontWeight.bold,
      ),
    );
  }
}

class Headline extends StatelessWidget {
  const Headline(
      this.text, {
        Key? key,
        this.fontsize,
        this.weight,
        this.color,
        this.align,
        this.maxline,
        this.overflow,
      }) : super(key: key);
  final String text;
  final double? fontsize;
  final Color? color;
  final TextAlign? align;
  final FontWeight? weight;
  final int? maxline;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxline,
      overflow: overflow,
      style: GoogleFonts.poppins(
        fontSize: fontsize ?? 20.sp,
        color: color ?? AppColors.blackColor,
        fontWeight: weight ?? FontWeight.w600,
      ),
    );
  }
}

class BodyText extends StatelessWidget {
  const BodyText(
      this.text, {
        Key? key,
        this.fontsize,
        this.color,
        this.maxLines,
        this.overflow,
        this.align,
        this.weight,
        this.font,
        this.decoration,
        this.height,
        this.style,
      }) : super(key: key);
  final String text;
  final double? fontsize, height;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? align;
  final FontWeight? weight;
  final String? font;
  final TextDecoration? decoration;
  final FontStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.raleway(
        fontSize: fontsize ?? 12.sp,
        color: color ?? AppColors.blackColor,
       // fontWeight: weight ?? FontWeight.w400,
        decoration: decoration,
        decorationColor: Colors.white,
        decorationThickness: 10.0,
        height: height,
        fontStyle: style ?? FontStyle.normal,
      ),
    );
  }
}



class SimpleText extends StatelessWidget {
  const SimpleText(
      this.text, {
        Key? key,
        this.fontsize,
        this.color,
        this.maxLines,
        this.overflow,
        this.align,
        this.weight,
        this.font,
        this.decoration,
        this.height,
        this.style,
      }) : super(key: key);
  final String text;
  final double? fontsize, height;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? align;
  final FontWeight? weight;
  final String? font;
  final TextDecoration? decoration;
  final FontStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.raleway( // Use GoogleFonts.poppins
          fontSize: fontsize ?? 13.sp,
          color: color ?? AppColors.textColor,
          fontWeight: weight ?? FontWeight.w500,
          decoration: decoration,
          height: height,
          fontStyle: style ?? FontStyle.normal,
          letterSpacing: -0.6
      ),
    );
  }
}


class WhiteText extends StatelessWidget {
  const WhiteText(
      this.text, {
        Key? key,
        this.fontsize,
        this.weight,
        this.color,
        this.align,
        this.font,
        this.maxline,
        this.overflow,
      }) : super(key: key);
  final String text;
  final double? fontsize;
  final Color? color;
  final TextAlign? align;
  final String? font;
  final FontWeight? weight;
  final int? maxline;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxline,
      overflow: overflow,
      style: GoogleFonts.raleway(
        fontSize: fontsize ?? 16.sp,
        color: color ?? Colors.white,
        fontWeight: weight ?? FontWeight.bold,
      ),
    );
  }
}