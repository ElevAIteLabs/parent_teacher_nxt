import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:loading_icon_button/loading_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sizer/sizer.dart';

class ButtonText extends StatelessWidget {
  const ButtonText({
    Key? key,
    this.color,
    this.bottonText,
    this.onTap,
    this.borderSide,
    this.textcolor,
    this.child,
  }) : super(key: key);
  final color;
  final String? bottonText;
  final onTap;
  final borderSide;
  final textcolor;
  final child;

  @override
  Widget build(BuildContext context) {
    return ArgonButton(
      height: isTab(context) ? 70 : 35,
      width: 100.w,
      color: color,
      borderRadius: 6,
      borderSide: borderSide,
      child: child,
      // child: Text(
      //   bottonText!,
      //   style: TextStyle(
      //       color: textcolor,
      //       fontWeight: FontWeight.w600,
      //       fontSize: isTab(context) ? 10.sp : 13.sp),
      // ),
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
