import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/components/markSheetExpansionTile.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../constants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../responsive.dart';
import '../myProfile/components/basicIndformation.dart';
import '../myProfile/components/contactInformatin.dart';

class StudentDetails extends StatefulWidget {
  final Map studentDetails;

  StudentDetails({required this.studentDetails});

  @override
  State<StudentDetails> createState() => _StudentDetailsState();
}

class _StudentDetailsState extends State<StudentDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        elevation: 0,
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
              )),
        ),
        backgroundColor: tWhite,
        title: Text(
          'student_profile'.tr,
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 14.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(
            horizontal: isTab(context) ? 4.w : 4.w,
            vertical: isTab(context) ? 2.h : 2.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: tWhite,
            boxShadow: [tBoxShadow]),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                    vertical: isTab(context) ? 1.5.h : 1.5.h,
                    horizontal: isTab(context) ? 3.w : 3.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: tPrimaryColor.withOpacity(0.1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // CircleAvatar(
                    //   backgroundImage:
                    //       NetworkImage(widget.studentDetails['profile_photo']),
                    //   radius: 35,
                    // ),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        width: isTab(context) ? 250 : 15.w,
                        height: isTab(context) ? 250 : 8.h,
                        child: widget.studentDetails['profile_photo'] != null
                            ? CachedNetworkImage(
                                imageUrl:
                                    widget.studentDetails['profile_photo'],
                                fit: BoxFit.fill,
                                progressIndicatorBuilder:
                                    (context, url, downloadProgress) =>
                                        SpinKitThreeBounce(
                                  size: 10,
                                  color: tSecondaryColor,
                                ),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.person, size: 6.h),
                              )
                            : Icon(Icons.person, size: 6.h),
                      ),
                    ),
                    SizedBox(
                      width: isTab(context) ? 3.w : 3.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.studentDetails['student_name']}',
                          style: GoogleFonts.nunito(
                              color: tBlack,
                              fontSize: isTab(context) ? 11.sp : 14.sp,
                              fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          height: isTab(context) ? 0.8.h : 0.8.h,
                        ),
                        Text(
                          'roll_no'.tr +
                              ":" +
                              '${widget.studentDetails['rool_number']}',
                          style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 8.sp : 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(
                          height: isTab(context) ? 0.8.h : 0.8.h,
                        ),
                        Text(
                          '${widget.studentDetails['student_class'] is Map ? widget.studentDetails['student_class']['title'] : '-'} (${widget.studentDetails['student_section'] is Map ? widget.studentDetails['student_section']['section_name'] : '-'}) Class',
                          style: GoogleFonts.nunito(
                            color: tPrimaryColor,
                            fontSize: isTab(context) ? 10.sp : 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: isTab(context) ? 2.h : 2.h,
              ),
              BasicInformation(
                isFromTeacher: false,
                basicInformationDetails: widget.studentDetails,
              ),
              SizedBox(
                height: isTab(context) ? 2.h : 2.h,
              ),
              ContactInformation(
                isFromTeacher: false,
                ContactInformationdetails: widget.studentDetails,
              ),
              //dont uncomment this 
              // MarkSheetExpansionTile(
              //   studentId: widget.studentDetails['student_id'].toString(),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
