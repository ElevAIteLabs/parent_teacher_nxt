import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../responsive.dart';

class ContactInformation extends StatefulWidget {
  const ContactInformation(
      {Key? key, this.ContactInformationdetails, required this.isFromTeacher})
      : super(key: key);
  final bool isFromTeacher;
  final ContactInformationdetails;
  @override
  State<ContactInformation> createState() => _ContactInformationState();
}

class _ContactInformationState extends State<ContactInformation> {
  @override
  Widget build(BuildContext context) {
    return 
    Column(
      children: [
        Text(
          "Contact Information",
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
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Father Name",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 9.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Contact No",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 9.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Email",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 9.sp : 10.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Text(
                    "Address",
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 9.sp : 10.sp,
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
                      widget.isFromTeacher
                          ? "${widget.ContactInformationdetails['father_name']}"
                          : "${widget.ContactInformationdetails['parentDetails']['name_of_the_father']}",
                      style: GoogleFonts.nunito(
                          color: tBlack,
                          fontSize: isTab(context) ? 8.sp : 11.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: isTab(context) ? 2.h : 2.h,
                    ),
                    Text(
                      widget.isFromTeacher
                          ? "${widget.ContactInformationdetails['contact_number']}"
                          : "${widget.ContactInformationdetails['parentDetails']['contact_number']}",
                      style: GoogleFonts.nunito(
                          color: tBlack,
                          fontSize: isTab(context) ? 8.sp : 11.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: isTab(context) ? 2.h : 2.h,
                    ),
                    Text(
                      widget.isFromTeacher
                          ? "${widget.ContactInformationdetails['email']}"
                          : "${widget.ContactInformationdetails['parentDetails']['email']}",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: GoogleFonts.nunito(
                          color: tBlack,
                          fontSize: isTab(context) ? 8.sp : 11.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      height: isTab(context) ? 2.h : 2.h,
                    ),
                    Text(
                      widget.isFromTeacher
                          ? "${widget.ContactInformationdetails['address']}"
                          : "${widget.ContactInformationdetails['parentDetails']['current_address']}",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                      style: GoogleFonts.nunito(
                          color: tBlack,
                          fontSize: isTab(context) ? 8.sp : 11.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
