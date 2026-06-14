import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

AppBar globalAppBar(
  BuildContext context,
  String title, {
  List<Widget>? actions,
}) {
  return AppBar(
    backgroundColor: tWhite,
    shadowColor: Colors.white,
    scrolledUnderElevation: 0.0,
    centerTitle: true,
    leading: GestureDetector(
      onTap: () {
        Estu.navigateBack(context);
      },
      child: Container(
          margin: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
          ),
          child: Image.asset(
            Images.ARROWLEFT,
            scale: 4,
            color: tPrimaryColor,
          )),
    ),
    actions: actions ?? [],
    title: Text(
      title.tr,
      style: TextStyle(
          color: tBlack,
          fontSize: isTab(context) ? 12.sp : 14.sp,
          fontWeight: FontWeight.w600),
    ),
  );
}
