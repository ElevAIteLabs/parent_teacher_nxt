import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';

class ClassTimeTable extends StatelessWidget {
  ClassTimeTable({
    required this.currentDate,
    required this.subject,
    required this.fromTime,
    required this.toTime,
    required this.className,
    required this.sectionName,
  });
  final DateTime currentDate;
  final String subject;
  final String fromTime;
  final String toTime;
  final String className;
  final String sectionName;

  @override
  Widget build(BuildContext context) {
    log('from time $fromTime $toTime');
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: isTab(context) ? 3.w : 3.w,
          vertical: isTab(context) ? 2.h : 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${subject}',
                  style: GoogleFonts.nunito(
                      color: tBlack,
                      fontSize: isTab(context) ? 10.sp : 14.sp,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: isTab(context) ? 1.h : 1.h,
                ),
                Row(
                  children: [
                    // Image.asset(
                    //   Images.VECTOR,
                    //   scale: isTab(context) ? 2 : 4,
                    // ),
                    Icon(Icons.timelapse),
                    SizedBox(
                      width: isTab(context) ? 2.w : 2.w,
                    ),
                    Text(
                      // '',
                      fromTime.toString() + ' to ' + toTime.toString(),
                      style: GoogleFonts.nunito(
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 9.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${Estu().formatDate(currentDate)}',
                  style: GoogleFonts.nunito(
                    color: tGray,
                    fontWeight: FontWeight.w600,
                    fontSize: isTab(context) ? 9.sp : 11.sp,
                  ),
                ),

                // Text(
                //   '28th March',
                //   style: TextStyle(
                //       color: tGray,
                //       fontSize: isTab(context) ? 9.sp : 11.sp,
                //       fontWeight: FontWeight.w500),
                // ),
                SizedBox(
                  height: 1.h,
                ),

                Text(
                  '$className $sectionName',
                  style: GoogleFonts.nunito(
                    color: tPrimaryColor,
                    fontWeight: FontWeight.w700,
                    fontSize: isTab(context) ? 9.sp : 12.sp,
                  ),
                ),
                // Text(
                //   '9th (B)',
                //   style: TextStyle(
                //       color: tPrimaryColor,
                //       fontSize: isTab(context) ? 9.sp : 11.sp,
                //       fontWeight: FontWeight.w600),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
