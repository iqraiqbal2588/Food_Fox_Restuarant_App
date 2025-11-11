import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Constants/app-colors.dart';



class TextFormFieldWidget extends StatefulWidget {
  final TextInputType textInputType;
  final String? hintText;
  final String? headingText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? defaultText;
  final FocusNode? focusNode;
  final TextAlign? textAlign;
  final Color? fillColor;
  final bool? autoFocus;
  final int? maxLines;
  final int? maxLength;
  final Color? borderColor; // Add a Color parameter for border color
  final Color? hintColor; // Add a Color parameter for hint text color
  final Color? textColor; // Add a Color parameter for hint text color

  final bool obscureText;
  final bool readOnly;
  final TextEditingController? controller;
  // final Function? functionValidate;
  // final String? parametersValidate;
  final TextInputAction actionKeyboard;
  // final Function? onSubmitField;
  final Function? onTap;
  final Function(String)? onChanged;
  final Function(String savedValue)? onSaved;
  final String? Function(String?)? validator;

  TextFormFieldWidget({
    this.hintText,
    this.focusNode,
    required this.textInputType,
    this.defaultText,
    this.obscureText = false,
    this.onChanged,
    this.controller,
    // this.functionValidate,
    // this.parametersValidate,
    required this.actionKeyboard,
    // this.onSubmitField,
    // this.onFieldTap,
    this.prefixIcon,
    this.autoFocus,
    this.suffixIcon,
    this.onTap,
    this.fillColor,
    this.textAlign,
    this.readOnly = false,
    this.maxLines,
    this.maxLength,
    this.borderColor,
    this.hintColor,
    this.textColor,
    this.validator,  this.onSaved, this.headingText,
  });

  @override
  _TextFormFieldWidgetState createState() => _TextFormFieldWidgetState();
}

class _TextFormFieldWidgetState extends State<TextFormFieldWidget> {
  // double bottomPaddingToError = 12;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 7.w),
          child: Text(widget.headingText.toString(),style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp
          ),),
        ),
        SizedBox(height: 5.h,),
        TextFormField(
          maxLength: widget.maxLength,
          maxLines: widget.maxLines,
          readOnly: widget.readOnly,
          onSaved: (value) {
            // Call the onSaved function with the saved value
            if (widget.onSaved != null) {
              widget.onSaved!(value!);
            }
          },
          cursorColor: Colors.black,
          obscureText: widget.obscureText,
          onChanged: widget.onChanged,
          keyboardType: widget.textInputType,
          textInputAction: widget.actionKeyboard,
          focusNode: widget.focusNode,
          validator: widget.validator,

          style: TextStyle(
              fontSize: 14.sp,
              color: widget.textColor ?? Colors.grey,
              fontWeight: FontWeight.w500
          ),
          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.suffixIcon,
            hintText: widget.hintText,
            // contentPadding: EdgeInsets.only(
            //   top: 13.h,
            //   left: 13.h,
            //   bottom: 13.h,
            // ),
            constraints: BoxConstraints(maxHeight: 45.h),
            focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: widget.borderColor ?? Colors.black,
                    width: 1),
                borderRadius: BorderRadius.circular(15)),
            errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: widget.borderColor ?? Colors.black,
                    width: 1),
                borderRadius: BorderRadius.circular(15)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? Colors.black,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(15)),
            filled: true,
            fillColor: Colors.white,
            focusColor: Colors.black,
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                    color: widget.borderColor ?? Colors.black,
                    width: 1)),
            hintStyle: TextStyle(
                fontSize: 14.sp,
                color: widget.hintColor ?? Colors.grey,
                fontWeight: FontWeight.w500
            ),
          ),
          controller: widget.controller,
          // validator: (value) {
          //   if (widget.functionValidate != null) {
          //     String resultValidate =
          //     widget.functionValidate!(value, widget.parametersValidate);
          //     if (resultValidate != null) {
          //       return resultValidate;
          //     }
          //   }
          //   return null;
          // },
          // onFieldSubmitted: (value) {
          //   if (widget.onSubmitField != null) widget.onSubmitField!();
          // },
          // onTap: () {
          //   if (widget.onFieldTap != null) widget.onFieldTap!();
          // },
        ),
      ],
    );
  }
}


class SearchBarWidget extends StatefulWidget {
  final TextInputType textInputType;
  final String? hintText;
  final String? headingText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? defaultText;
  final FocusNode? focusNode;
  final TextAlign? textAlign;
  final Color? fillColor;
  final bool? autoFocus;
  final int? maxLines;
  final int? maxLength;
  final Color? borderColor; // Add a Color parameter for border color
  final Color? hintColor; // Add a Color parameter for hint text color
  final Color? textColor; // Add a Color parameter for hint text color

  final bool obscureText;
  final bool readOnly;
  final TextEditingController? controller;
  // final Function? functionValidate;
  // final String? parametersValidate;
  final TextInputAction actionKeyboard;
  // final Function? onSubmitField;
  final Function? onTap;
  final Function(String)? onChanged;
  final Function(String savedValue)? onSaved;
  final String? Function(String?)? validator;

  SearchBarWidget({
    this.hintText,
    this.focusNode,
    required this.textInputType,
    this.defaultText,
    this.obscureText = false,
    this.onChanged,
    this.controller,
    // this.functionValidate,
    // this.parametersValidate,
    required this.actionKeyboard,
    // this.onSubmitField,
    // this.onFieldTap,
    this.prefixIcon,
    this.autoFocus,
    this.suffixIcon,
    this.onTap,
    this.fillColor,
    this.textAlign,
    this.readOnly = false,
    this.maxLines,
    this.maxLength,
    this.borderColor,
    this.hintColor,
    this.textColor,
    this.validator,  this.onSaved, this.headingText,
  });

  @override
  _SearchBarWidgetState createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  // double bottomPaddingToError = 12;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: widget.maxLength,
      maxLines: widget.maxLines,
      readOnly: widget.readOnly,
      onSaved: (value) {
        // Call the onSaved function with the saved value
        if (widget.onSaved != null) {
          widget.onSaved!(value!);
        }
      },
      cursorColor: Colors.grey,
      obscureText: widget.obscureText,
      onChanged: widget.onChanged,
      keyboardType: widget.textInputType,
      textInputAction: widget.actionKeyboard,
      focusNode: widget.focusNode,
      validator: widget.validator,


      style: TextStyle(
          fontSize: 14.sp,
          color: widget.textColor ?? Colors.grey,
          fontWeight: FontWeight.w400
      ),
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        hintText: widget.hintText,
        // constraints: BoxConstraints(maxHeight: 45.h),
        focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: widget.borderColor ?? Colors.black,
                width: 1),
            borderRadius: BorderRadius.circular(15)),
        errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: widget.borderColor ?? Colors.black,
                width: 1),
            borderRadius: BorderRadius.circular(15)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: widget.borderColor ?? Colors.black,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(15)),
        filled: true,
        fillColor: Colors.white,
        focusColor: Colors.black,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
                color: widget.borderColor ?? Colors.black,
                width: 1)),
        hintStyle: TextStyle(
          fontSize: 14.sp,
          color: widget.hintColor ?? Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      ),
      controller: widget.controller,
      // validator: (value) {
      //   if (widget.functionValidate != null) {
      //     String resultValidate =
      //     widget.functionValidate!(value, widget.parametersValidate);
      //     if (resultValidate != null) {
      //       return resultValidate;
      //     }
      //   }
      //   return null;
      // },
      // onFieldSubmitted: (value) {
      //   if (widget.onSubmitField != null) widget.onSubmitField!();
      // },
      // onTap: () {
      //   if (widget.onFieldTap != null) widget.onFieldTap!();
      // },
    );
  }
}


class HomeSearchBar extends StatefulWidget {
  final TextInputType textInputType;
  final String? hintText;
  final String? headingText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? defaultText;
  final FocusNode? focusNode;
  final TextAlign? textAlign;
  final Color? fillColor;
  final bool? autoFocus;
  final int? maxLines;
  final int? maxLength;
  final Color? borderColor; // Add a Color parameter for border color
  final Color? hintColor; // Add a Color parameter for hint text color
  final Color? textColor; // Add a Color parameter for hint text color

  final bool obscureText;
  final bool readOnly;
  final TextEditingController? controller;
  // final Function? functionValidate;
  // final String? parametersValidate;
  final TextInputAction actionKeyboard;
  // final Function? onSubmitField;
  final Function? onTap;
  final Function(String)? onChanged;
  final Function(String savedValue)? onSaved;
  final String? Function(String?)? validator;

  HomeSearchBar({
    this.hintText,
    this.focusNode,
    required this.textInputType,
    this.defaultText,
    this.obscureText = false,
    this.onChanged,
    this.controller,
    // this.functionValidate,
    // this.parametersValidate,
    required this.actionKeyboard,
    // this.onSubmitField,
    // this.onFieldTap,
    this.prefixIcon,
    this.autoFocus,
    this.suffixIcon,
    this.onTap,
    this.fillColor,
    this.textAlign,
    this.readOnly = false,
    this.maxLines,
    this.maxLength,
    this.borderColor,
    this.hintColor,
    this.textColor,
    this.validator,  this.onSaved, this.headingText,
  });

  @override
  _HomeSearchBarState createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  // double bottomPaddingToError = 12;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: widget.maxLength,
      maxLines: widget.maxLines,
      readOnly: widget.readOnly,
      onSaved: (value) {
        // Call the onSaved function with the saved value
        if (widget.onSaved != null) {
          widget.onSaved!(value!);
        }
      },
      cursorColor: Colors.black,
      obscureText: widget.obscureText,
      onChanged: widget.onChanged,
      keyboardType: widget.textInputType,
      textInputAction: widget.actionKeyboard,
      focusNode: widget.focusNode,
      validator: widget.validator,
      textAlign: TextAlign.center,
      style: TextStyle(
          fontSize: 14.sp,
          color: widget.textColor ?? Colors.grey,
          fontWeight: FontWeight.w400,
          fontFamily: "Sen"
      ),
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        hintText: widget.hintText,
        contentPadding: EdgeInsets.only(
          top: 10.h,
          left: 10.h,
          right: 10.h,
          bottom: 10.h,
        ),
        constraints: BoxConstraints(maxHeight: 40.h),
        focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: widget.borderColor ?? Colors.transparent,
                width: 1),
            borderRadius: BorderRadius.circular(30)),
        errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: widget.borderColor ?? Colors.transparent,
                width: 1),
            borderRadius: BorderRadius.circular(30)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: widget.borderColor ?? Colors.transparent,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(30)),
        filled: true,
        fillColor: Colors.white,
        focusColor: Colors.black,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
                color: widget.borderColor ?? Colors.transparent,
                width: 1)),
        hintStyle: TextStyle(
            fontSize: 14.sp,
            color: widget.hintColor ?? Colors.grey,
            fontWeight: FontWeight.w400,
            fontFamily: "Sen"
        ),
      ),
      controller: widget.controller,
      // validator: (value) {
      //   if (widget.functionValidate != null) {
      //     String resultValidate =
      //     widget.functionValidate!(value, widget.parametersValidate);
      //     if (resultValidate != null) {
      //       return resultValidate;
      //     }
      //   }
      //   return null;
      // },
      // onFieldSubmitted: (value) {
      //   if (widget.onSubmitField != null) widget.onSubmitField!();
      // },
      // onTap: () {
      //   if (widget.onFieldTap != null) widget.onFieldTap!();
      // },
    );
  }
}


class TextFormFieldRegisterRestaurant extends StatefulWidget {
  final TextInputType textInputType;
  final String? hintText;
  final String? headingText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? defaultText;
  final FocusNode? focusNode;
  final TextAlign? textAlign;
  final Color? fillColor;
  final bool? autoFocus;
  final int? maxLines;
  final int? maxLength;
  final Color? borderColor; // Add a Color parameter for border color
  final Color? hintColor; // Add a Color parameter for hint text color
  final Color? textColor; // Add a Color parameter for hint text color

  final bool obscureText;
  final bool readOnly;
  final TextEditingController? controller;
  // final Function? functionValidate;
  // final String? parametersValidate;
  final TextInputAction actionKeyboard;
  // final Function? onSubmitField;
  final Function? onTap;
  final Function(String)? onChanged;
  final Function(String savedValue)? onSaved;
  final String? Function(String?)? validator;

  TextFormFieldRegisterRestaurant({
    this.hintText,
    this.focusNode,
    required this.textInputType,
    this.defaultText,
    this.obscureText = false,
    this.onChanged,
    this.controller,
    // this.functionValidate,
    // this.parametersValidate,
    required this.actionKeyboard,
    // this.onSubmitField,
    // this.onFieldTap,
    this.prefixIcon,
    this.autoFocus,
    this.suffixIcon,
    this.onTap,
    this.fillColor,
    this.textAlign,
    this.readOnly = false,
    this.maxLines,
    this.maxLength,
    this.borderColor,
    this.hintColor,
    this.textColor,
    this.validator,  this.onSaved, this.headingText,
  });

  @override
  _TextFormFieldRegisterRestaurantState createState() => _TextFormFieldRegisterRestaurantState();
}

class _TextFormFieldRegisterRestaurantState extends State<TextFormFieldRegisterRestaurant> {
  // double bottomPaddingToError = 12;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 7.w),
          child: Text(widget.headingText.toString(),style: TextStyle(
             // color: AppColors.textfieldHeadingColor,
              fontWeight: FontWeight.w600,
              fontSize: 14.sp
          ),),
        ),
        SizedBox(height: 5.h,),
        TextFormField(
          maxLength: widget.maxLength,
          maxLines: widget.maxLines,
          readOnly: widget.readOnly,
          onSaved: (value) {
            // Call the onSaved function with the saved value
            if (widget.onSaved != null) {
              widget.onSaved!(value!);
            }
          },
          cursorColor: AppColors.appcolor,
          obscureText: widget.obscureText,
          onChanged: widget.onChanged,
          keyboardType: widget.textInputType,
          textInputAction: widget.actionKeyboard,
          focusNode: widget.focusNode,
          validator: widget.validator,

          style: TextStyle(
              fontSize: 14.sp,
              color: widget.textColor ?? AppColors.darkgrey,
              fontWeight: FontWeight.w500
          ),
          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.suffixIcon,
            hintText: widget.hintText,
            constraints: BoxConstraints(maxHeight: 48.h),
            focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: widget.borderColor ?? AppColors.appcolor,
                    width: 1),
                borderRadius: BorderRadius.circular(12)),
            errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: widget.borderColor ?? AppColors.appcolor,
                    width: 1),
                borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.darkgrey,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.white,
            focusColor: Colors.black,
            contentPadding: EdgeInsets.only(top: 1.h,bottom: 1.h,left: 15.w,right: 5.w),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                    color: widget.borderColor ?? AppColors.darkgrey,
                    width: 1)),
            hintStyle: TextStyle(
                fontSize: 14.sp,
                color: widget.hintColor ?? Colors.grey,
                fontWeight: FontWeight.w500
            ),
          ),
          controller: widget.controller,
        ),
      ],
    );
  }
}