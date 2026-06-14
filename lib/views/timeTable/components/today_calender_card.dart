import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../responsive.dart';

class TodayCalendarcard extends StatefulWidget {
  const TodayCalendarcard({Key? key}) : super(key: key);

  @override
  State<TodayCalendarcard> createState() => _TodayCalendarcardState();
}

class _TodayCalendarcardState extends State<TodayCalendarcard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 1.5.h),
      margin: EdgeInsets.only(bottom: 2.h, top: 0.h),
      decoration: BoxDecoration(
          color: tWhite,
          borderRadius: BorderRadius.circular(0),
          boxShadow: [tBoxShadow]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "today".tr + ', 08 March, 2023',
            style: TextStyle(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 13.sp,
                fontWeight: FontWeight.w600),
          ),
          GestureDetector(
              onTap: () {
                showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2015, 8),
                  lastDate: DateTime(2101),
                );
              },
              child: Image.asset(
                Images.CALENDER_ICON,
                scale: isTab(context) ? 3 : 3,
              )
              // Icon(
              //   Icons.calendar_month,
              //   color: tGreen,
              //   size: isTab(context) ? 30 : 25,
              // )
              )
        ],
      ),
    );
  }
}
