// import 'package:argon_buttons_flutter/argon_buttons_flutter.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:loading_icon_button/loading_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:sizer/sizer.dart';
// import '../constants/constants.dart';
// import '../responsive.dart';

class DownloadButton extends StatelessWidget {
  const DownloadButton({
    Key? key,
    this.color,
    this.bottonText,
    this.height,
    this.width,
    this.onTap,
    this.boxshadow,
    this.fontSize,
    this.borderSide,
    this.textcolor,
    this.child,
  }) : super(key: key);
  final color;
  final bottonText;
  final onTap;
  final width;
  final fontSize;
  final boxshadow;
  final height;
  final borderSide;
  final textcolor;
  final child;
  @override
  Widget build(BuildContext context) {
    return ArgonButton(
      height: height,
      // isTab(context) ? 70 : 50,
      width: width,
      //  100.w,
      color: color,
      borderRadius: 10,

      borderSide: borderSide,

      child: child,
      // Row(
      //   children: [
      //     Image.asset(Images.FILE_DOWNLOAD),
      //     Text(
      //       bottonText!,
      //       style: TextStyle(
      //           color: tWhite, fontSize: 12.sp, fontWeight: FontWeight.w600),
      //     ),
      //   ],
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
