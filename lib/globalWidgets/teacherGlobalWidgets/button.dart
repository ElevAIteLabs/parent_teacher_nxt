import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:loading_icon_button/loading_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sizer/sizer.dart';

import '../../constants/constants.dart';
import '../text_widget.dart';

class Button extends StatelessWidget {
  const Button(
      {Key? key,
      this.color,
      this.bottonText,
      this.onTap,
      this.fontWeight,
      this.borderSide,
      this.textcolor,
      this.borderRadius,
      this.height,
      this.width})
      : super(key: key);
  final color;
  final String? bottonText;
  final onTap;
  final borderSide;
  final fontWeight;
  final textcolor;
  final height;
  final width;
  final borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors
            .transparent, // Ensure container's color is transparent to see shadow
        borderRadius: BorderRadius.circular(borderRadius == null
            ? (isDesktop(context) ? 6 : 15)
            : borderRadius!),
        boxShadow: [tButtonBoxShadow],
      ),
      child: ArgonButton(
        height: height == null
            ? isDesktop(context)
                ? 6.h
                : isTab(context)
                    ? 5.h
                    : 5.5.h
            : height,
        width: width == null
            ? isDesktop(context)
                ? 12.w
                : isTab(context)
                    ? 100.w
                    : 76.w
            : width,
        color: color,
        borderRadius: borderRadius == null
            ? isDesktop(context)
                ? 6
                : 15
            : borderRadius,
        borderSide: borderSide,
        child: TextWidget(
            text: bottonText!,
            color: textcolor,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w600,
            fontSize: isDesktop(context)
                ? 3.5.sp
                : isTab(context)
                    ? 10.sp
                    : 12.sp),
        loader: Container(
          padding: EdgeInsets.all(10),
          child: SpinKitRotatingCircle(
            color: Colors.white,
            // size: loaderWidth ,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}

class Button2 extends StatelessWidget {
  const Button2(
      {Key? key,
      this.color,
      this.bottonText,
      this.onTap,
      this.fontWeight,
      this.borderSide,
      this.textcolor,
      this.borderRadius,
      this.height,
      this.width})
      : super(key: key);
  final color;
  final String? bottonText;
  final onTap;
  final borderSide;
  final fontWeight;
  final textcolor;
  final height;
  final width;
  final borderRadius;

  @override
  Widget build(BuildContext context) {
    return ArgonButton(
      height: height != null
          ? height
          : isTab(context)
              ? 70
              : 35,
      width: width != null ? width : 100.w,
      color: color,
      borderRadius: borderRadius != null ? (borderRadius) : 8,
      borderSide: borderSide,
      child: TextWidget(
        text: bottonText!,
        color: textcolor,
        fontWeight: fontWeight == null ? FontWeight.w600 : fontWeight,
        fontSize: isTab(context) ? 10.sp : 13.sp,
        textAlign: TextAlign.center,
      ),
      loader: Container(
        padding: EdgeInsets.all(10),
        child: SpinKitRotatingCircle(
          color: Colors.white,
          // size: loaderWidth ,
        ),
      ),
      onTap: onTap,
    );
  }
}
