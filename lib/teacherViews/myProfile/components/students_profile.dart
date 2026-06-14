import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

// ignore: must_be_immutable
class StudentsProfile extends StatefulWidget {
  var data;
  StudentsProfile({this.data});

  @override
  State<StudentsProfile> createState() => _StudentsProfileState();
}

class _StudentsProfileState extends State<StudentsProfile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            Text(
              "basic_information".tr,
              style: GoogleFonts.nunito(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 13.sp,
                  fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: isTab(context) ? 5.w : 5.w,
                  vertical: isTab(context) ? 3.h : 3.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "admission_no".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "date_of_birth".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "acadamic_year".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "gender".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "blood_group".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: isTab(context) ? 5.w : 5.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ":",
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: isTab(context) ? 8.w : 8.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.data['student_details']['admission_number']
                            .toString(),
                        style: GoogleFonts.nunito(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        widget.data['student_details']['date_of_birth']
                            .toString(),
                        style: GoogleFonts.nunito(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        (widget.data['student_details']['academic_year'] is Map
                            ? widget.data['student_details']['academic_year']['title']
                            : widget.data['student_details']['academic_year'])?.toString() ?? '-',
                        style: GoogleFonts.nunito(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        widget.data['student_details']['gender'].toString(),
                        style: GoogleFonts.nunito(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        widget.data['student_details']['blood_group']
                            .toString(),
                        style: GoogleFonts.nunito(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
        SizedBox(
          height: 2.h,
        ),
        Column(
          children: [
            Text(
              "contact_information".tr,
              style: GoogleFonts.nunito(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 13.sp,
                  fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: isTab(context) ? 5.w : 5.w,
                  vertical: isTab(context) ? 3.h : 3.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "father_name".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "contact_no".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "email".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        "address".tr,
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: isTab(context) ? 8.w : 8.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ":",
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      Text(
                        ":",
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: isTab(context) ? 8.w : 8.w,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.data['student_details']['parentDetails']
                                  ['name_of_the_father']
                              .toString(),
                          style: GoogleFonts.nunito(
                              color: tBlack,
                              fontSize: isTab(context) ? 9.sp : 11.sp,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: isTab(context) ? 2.h : 2.h,
                        ),
                        Text(
                          widget.data['student_details']['parentDetails']
                                  ['contact_number']
                              .toString(),
                          style: GoogleFonts.nunito(
                              color: tBlack,
                              fontSize: isTab(context) ? 9.sp : 11.sp,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: isTab(context) ? 2.h : 2.h,
                        ),
                        Text(
                          widget.data['student_details']['parentDetails']
                                  ['email']
                              .toString(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: GoogleFonts.nunito(
                              color: tBlack,
                              fontSize: isTab(context) ? 9.sp : 11.sp,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          height: isTab(context) ? 2.h : 2.h,
                        ),
                        Text(
                          widget.data['student_details']['parentDetails']
                                  ['current_address']
                              .toString(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 4,
                          style: GoogleFonts.nunito(
                              color: tBlack,
                              fontSize: isTab(context) ? 9.sp : 11.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        )
      ],
    );
  }
}
