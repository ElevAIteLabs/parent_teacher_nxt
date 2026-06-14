import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:loading_icon_button/loading_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sizer/sizer.dart';


class buttonsForDiary extends StatelessWidget {
  const buttonsForDiary({
    Key? key,
    this.color,
    this.bottonText,
    this.onTap,
    this.borderSide,
    this.textcolor,
    this.height,
    this.width,
  }) : super(key: key);
  final color;
  final String? bottonText;
  final onTap;
  final borderSide;
  final textcolor;
  final height;
  final width;

  @override
  Widget build(BuildContext context) {
    return ArgonButton(
      // height: isTab(context) ? 70 : 50,
      // width: 100.w,
      height: height,
      width: width,
      color: color,
      borderRadius: 4,
      borderSide: borderSide,
      child: Text(
        bottonText!,
        style: TextStyle(
            color: textcolor,
            fontWeight: FontWeight.w600,
            fontSize: isTab(context) ? 10.sp : 12.sp),
      ),
      loader: Container(
        padding: EdgeInsets.all(10),
        child: SpinKitRotatingCircle(
          color: Colors.white,
          // size: loaderWidth ,
        ),
      ),
      onTap: (startLoading, stopLoading, btnState) => dynamic,
    );
  }
}
