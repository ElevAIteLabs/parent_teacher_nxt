// ignore_for_file: must_be_immutable

import 'package:NXT_School_managment_teacher_parent/teacherViews/childAssessedProfile/assessment_grid.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/components/students_profile.dart';
import 'package:flutter/material.dart';

// import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../responsive.dart';

class ChildAssessedProfileBody extends StatefulWidget {
  var data;
  var studentData;
  ChildAssessedProfileBody({this.data, this.studentData});

  @override
  State<ChildAssessedProfileBody> createState() => _ChildAssessedProfileBodyState();
}

class _ChildAssessedProfileBodyState extends State<ChildAssessedProfileBody> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      child: Column(
        children: [
          Container(
            decoration: ShapeDecoration(
              color: tWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              shadows: [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                  spreadRadius: 0,
                )
              ],
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: (() {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  }),
                  child: Container(
                      decoration: ShapeDecoration(
                        color: Color.fromRGBO(36, 132, 58, 0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            ClipRRect(
                              child: Image.asset(
                                Images.PROFILE,
                                scale: 4,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(
                              width: 1.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  widget.data['student_details']['student_name'].toString(),
                                  style: GoogleFonts.nunito(
                                    color: tBlackShade,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(
                                  height: 1.w,
                                ),
                                Text(
                                  'Roll no : ${widget.data['student_details']['rool_number'].toString()}',
                                  style: GoogleFonts.nunito(
                                    color: tGray,
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(
                                  height: 1.h,
                                ),
                                Text(
                                  widget.data['student_details']['student_class'].toString(),
                                  style: GoogleFonts.nunito(
                                    color: tPrimaryColor,
                                    fontSize: isTab(context) ? 12.sp : 11.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      )),
                ),
                if (!isExpanded)
                  GestureDetector(
                    onTap: (() {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    }),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Basic and Contact Information',
                            style: GoogleFonts.nunito(
                              color: tBlackShade,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.keyboard_arrow_down,
                              size: 30,
                            ),
                            onPressed: (() {
                              setState(() {
                                isExpanded = !isExpanded;
                              });
                            }),
                          )
                        ],
                      ),
                    ),
                  ),
                SizedBox(
                  height: 1.h,
                ),
                if (isExpanded) StudentsProfile(data: widget.data)
              ],
            ),
          ),
          SizedBox(
            height: 1.h,
          ),
          AssessmentGrid(data: widget.data),
          SizedBox(
            height: 1.h,
          ),
          // Container(
          //   decoration: ShapeDecoration(
          //     color: tWhite,
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(14),
          //     ),
          //     shadows: [tWhiteShadow],
          //   ),
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(
          //       horizontal: 10.0,
          //     ),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Text(
          //           'marksheet'.tr,
          //           style: GoogleFonts.nunito(color: tBlackShade, fontSize: isTab(context) ? 14.sp : 12.sp, fontWeight: FontWeight.w600),
          //         ),
          //         IconButton(
          //             onPressed: () {},
          //             icon: Icon(
          //               Icons.arrow_forward_ios,
          //               size: 15,
          //             ))
          //       ],
          //     ),
          //   ),
          // ),
          // SizedBox(
          //   height: 1.h,
          // ),
          // Container(
          //   decoration: ShapeDecoration(
          //     color: tWhite,
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(14),
          //     ),
          //     shadows: [tWhiteShadow],
          //   ),
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(
          //       horizontal: 10.0,
          //     ),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Text(
          //           'attendance'.tr,
          //           style: GoogleFonts.nunito(color: tBlackShade, fontSize: isTab(context) ? 14.sp : 12.sp, fontWeight: FontWeight.w600),
          //         ),
          //         IconButton(
          //             onPressed: () {},
          //             icon: Icon(
          //               Icons.arrow_forward_ios,
          //               size: 15,
          //             ))
          //       ],
          //     ),
          //   ),
          // )
        ],
      ),
    );
  }
}
