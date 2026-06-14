import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/classDairy.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

// ignore: must_be_immutable
class DairyWidget extends StatelessWidget {
  DairyWidget({
    this.dairy,
    this.index,
    Key? key,
  }) : super(key: key);
  var dairy;
  var index;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
              color: tWhite,
              borderRadius: BorderRadius.circular(6),
              boxShadow: [tBoxShadow]),
          padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '',
                    // 'Mathematics  ',
                    style: TextStyle(
                      color: tPrimaryColor,
                      fontSize: isTab(context) ? 10.sp : 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Estu.navigateTo(context, ClassDiary());
                    },
                    child: Container(
                      // width: 10.h,
                      // height: 4.h,
                      padding: EdgeInsets.symmetric(
                          horizontal: 3.w, vertical: 0.9.h),
                      decoration: BoxDecoration(
                        // boxShadow: [tBoxShadow],
                        color: tPrimaryColor,
                        border: Border.all(color: tPrimaryColor),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        children: [
                          Icon(
                            Icons.remove_red_eye,
                            color: tWhite,
                            size: isTab(context) ? 30 : 20,
                          ),
                          SizedBox(width: isTab(context) ? 1.w : 2.w),
                          Text(
                            "view".tr,
                            style: TextStyle(
                                color: tWhite,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 10.sp : 13.sp),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.5.h),
              Text(
                "Your report should be at least 500 words long and include at least three sources (books, articles, or credible websites). Be sure to cite your sources using a recognized citation style, such as MLA or APA.",
                style: TextStyle(
                    color: tGray,
                    fontWeight: FontWeight.w400,
                    fontSize: isTab(context) ? 8.sp : 10.sp),
              ),
              SizedBox(height: 1.h),
              Container(
                alignment: Alignment.center,
                height: 1.h,
                child:
                    Divider(color: tLightGray, height: 0.5.h, thickness: 0.1.h),
              ),
              SizedBox(height: 1.5.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        Images.TEACHER,
                        scale: isTab(context) ? 2.5 : 4,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        "Sai Murali",
                        style: TextStyle(
                            color: tGray,
                            fontWeight: FontWeight.w600,
                            fontSize: isTab(context) ? 9.sp : 11.sp),
                      ),
                    ],
                  ),
                  Text(
                    'submission_date'.tr + " : 10/04/2023",
                    style: TextStyle(
                        color: tGray,
                        fontWeight: FontWeight.w600,
                        fontSize: isTab(context) ? 8.sp : 10.sp),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
            ],
          ),
        ),
        if (index == 11) SizedBox(height: 2.h)
      ],
    );
  }
}
