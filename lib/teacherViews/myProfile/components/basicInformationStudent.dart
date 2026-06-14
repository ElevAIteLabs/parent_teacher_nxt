import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../responsive.dart';

class BasicInformationStudent extends StatefulWidget {
  const BasicInformationStudent({
    Key? key,
    this.basicInformationStudentDetails,
  }) : super(key: key);
  final basicInformationStudentDetails;
  @override
  State<BasicInformationStudent> createState() =>
      _BasicInformationStudentState();
}

class _BasicInformationStudentState extends State<BasicInformationStudent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Basic Information",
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
                    "Admission no.",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Date of Birth",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Acadamic year",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Gender",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Blood group",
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.basicInformationStudentDetails['admission_number']?.toString() ?? '-',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.basicInformationStudentDetails['date_of_birth']?.toString() ?? '-',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    (widget.basicInformationStudentDetails['academic_year'] is Map
                        ? widget.basicInformationStudentDetails['academic_year']['title']
                        : widget.basicInformationStudentDetails['academic_year'])?.toString() ?? '-',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.basicInformationStudentDetails['gender']?.toString() == '1' ? 'Male'
                        : widget.basicInformationStudentDetails['gender']?.toString() == '2' ? 'Female' : '-',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.basicInformationStudentDetails['blood_group']?.toString() ?? '-',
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
    );
  }
}
