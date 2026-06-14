import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../responsive.dart';

class BasicInformation extends StatefulWidget {
  const BasicInformation({
    Key? key,
    this.basicInformationDetails,
    required this.isFromTeacher,
  }) : super(key: key);

  final basicInformationDetails;
  final bool isFromTeacher;
  @override
  State<BasicInformation> createState() => _BasicInformationState();
}

class _BasicInformationState extends State<BasicInformation> {
  @override
  Widget build(BuildContext context) {
    return 
    Column(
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
                    widget.isFromTeacher ? "Id No." : "Admission no.",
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
                    widget.isFromTeacher
                        ? '${widget.basicInformationDetails['id_number']}'
                        : '${widget.basicInformationDetails['admission_number']}',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.basicInformationDetails['date_of_birth'].toString(),
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.isFromTeacher
                        ? '${widget.basicInformationDetails['academic_year']}'
                        : '${widget.basicInformationDetails['academic_year'] is Map ? widget.basicInformationDetails['academic_year']['title'] : widget.basicInformationDetails['academic_year'] ?? '-'}',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.basicInformationDetails['gender'] == 1
                        ? 'Male'
                        : 'Female',
                    style: GoogleFonts.nunito(
                        color: tBlack,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    widget.basicInformationDetails['blood_group'] == null
                        ? ''
                        : '${widget.basicInformationDetails['blood_group']}',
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
