// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:NXT_School_managment_teacher_parent/views/dairy/classDairy.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

class LanguageCard extends StatefulWidget {
  LanguageCard({
    required this.greet,
    required this.lang,
    required this.isLocale,
    Key? key,
  }) : super(key: key);
  String greet;
  String lang;
  bool isLocale;

  @override
  State<LanguageCard> createState() => _LanguageCardState();
}

class _LanguageCardState extends State<LanguageCard> {
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: tWhite,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [tBoxShadow]),
      padding: EdgeInsets.only(top: 1.5.h, bottom: 1.5.h, left: 3.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            widget.greet,
            style: TextStyle(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 15.sp,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
          Text(
            widget.lang,
            style: TextStyle(
                color: tGray,
                fontWeight: FontWeight.w600,
                fontSize: isTab(context) ? 14.sp : 16.sp),
          ),
          Spacer(),
          // SizedBox(height: 2.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: GestureDetector(
                  onTap: () {
                    log(Get.deviceLocale.toString());

                    setState(() {
                      isSelected = !isSelected;
                    });
                  },
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 1.w, vertical: 0.7.h),
                    decoration: BoxDecoration(
                      color: isSelected ? tPrimaryColor : tWhite,
                      border: Border.all(color: tPrimaryColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      isSelected ? "Selected" : "Select",
                      style: TextStyle(
                          color: isSelected ? tWhite : tPrimaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: isTab(context) ? 10.sp : 12.sp),
                    ),
                  ),
                ),
              ),
              (widget.lang != "English")
                  ? Spacer(flex: 3)
                  : SizedBox(width: isTab(context) ? 2.w : 2.w),
              if (widget.lang == "English")
                Expanded(
                  flex: 3,
                  child: Text(
                    "Default",
                    style: TextStyle(
                        color: tGray,
                        fontWeight: FontWeight.w600,
                        fontSize: isTab(context) ? 10.sp : 11.sp),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
