import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/profileImage.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:NXT_School_managment_teacher_parent/views/idCard/id_card.dart';
import 'package:NXT_School_managment_teacher_parent/views/choose_student_card/choose_studentcard.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';
import '../../../responsive.dart';

class StudentInfo extends StatefulWidget {
  const StudentInfo({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;
  @override
  State<StudentInfo> createState() => _StudentInfoState();
}

class _StudentInfoState extends State<StudentInfo> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: tWhite,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [tBoxShadow],
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Estu.navigateTo(
                        context, IdCard(studntDetails: widget.studntDetails));
                  },
                  child: ProfileImage(
                    imgUrl: widget.studntDetails['profile_photo'].toString(),
                    height: isTab(context) ? 6.h : 7.h,
                    borderColor: tlightGray,
                  ),
                ),
                SizedBox(
                  width: 2.w,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      TextWidget(
                          text: widget.studntDetails['student_name'] ?? '',
                          color: tBlack,
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          fontWeight: FontWeight.w700),
                      SizedBox(
                        height: 1.h,
                      ),
                      RichText(
                        text: TextSpan(children: [
                          TextSpan(
                            text: "Class: "
                            ,
                            style: GoogleFonts.wixMadeforDisplay(
                                color: tGray,
                                fontSize: isTab(context) ? 9.sp : 10.sp,
                                fontWeight: FontWeight.w500),
                          ),
                          TextSpan(
                            text: widget.studntDetails['student_class'] == null
                                ? ""
                                : widget.studntDetails['student_class']
                                    ['title'],
                            style: GoogleFonts.wixMadeforDisplay(
                                color: Colors.black,
                                fontSize: isTab(context) ? 7.sp : 9.sp,
                                fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: ' ',
                            style: GoogleFonts.wixMadeforDisplay(fontSize: 9.sp),
                          ),
                          TextSpan(
                            text: widget.studntDetails['student_section'] == ""
                                ? ""
                                : widget.studntDetails['student_section']
                                    ['section_name'],
                            style: GoogleFonts.amaranth(
                                color: Colors.black,
                                fontSize: isTab(context) ? 7.sp : 9.sp,
                                fontWeight: FontWeight.w700),
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Estu.forceNavigateTo(context, StudentCard(
                      
                    ));
                  },
                  child: Image.asset(
                    Images.TRACED,
                    color: tPrimaryColor,
                    scale: isTab(context) ? 3 : 4,
                  ),
                )
              ],
            )

            //  Column(
            //   children: [
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.start,
            //       children: [
            // GestureDetector(
            //   onTap: () {
            //     Estu.navigateTo(
            //         context, IdCard(studntDetails: widget.studntDetails));
            //   },
            //   child: ProfileImage(
            //     imgUrl: widget.studntDetails['profile_photo'].toString(),
            //     height: isTab(context) ? 6.h : 7.h,
            //     borderColor: tlightGray,
            //   ),
            // ),
            //         SizedBox(
            //           width: isTab(context) ? 2.w : 3.w,
            //         ),
            //         Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             Text( widget.studntDetails['student_name']+" " ?? ''),
            //             TextWidget(
            //                 text: widget.studntDetails['student_name'] ?? '' ,
            //                 color: tBlack,
            //                 fontSize: isTab(context) ? 10.sp : 14.sp,
            //                 fontWeight: FontWeight.w600),
            //             SizedBox(
            //               height: isTab(context) ? 0.4.h : 0.5.h,
            //             ),

            //             RichText(
            //               text: TextSpan(children: [
            //                 TextSpan(
            //                   text: widget.studntDetails['student_class'] == null
            //                       ? ""
            //                       : widget.studntDetails['student_class']
            //                           ['title'],
            //                   style: GoogleFonts.wixMadeforDisplay(
            //                       color: tGray,
            //                       fontSize: isTab(context) ? 7.sp : 9.sp,
            //                       fontWeight: FontWeight.w500),
            //                 ),
            //                 // WidgetSpan(
            //                 //   child: Transform.translate(
            //                 //     offset: const Offset(0.0, -4),
            //                 //     child: Text(
            //                 //       'th ',
            //                 //       style: GoogleFonts.nunito(
            //                 //         color: tGray,
            //                 //         fontSize: isTab(context) ? 6.sp : 7.sp,
            //                 //         fontWeight: FontWeight.w500,
            //                 //       ),
            //                 //     ),
            //                 //   ),
            //                 // ),
            //                 TextSpan(
            //                   text: widget.studntDetails['student_section'] == ""
            //                       ? ""
            //                       : widget.studntDetails['student_section']
            //                           ['section_name'],
            //                   style: GoogleFonts.wixMadeforDisplay(
            //                       color: tGray,
            //                       fontSize: isTab(context) ? 7.sp : 9.sp,
            //                       fontWeight: FontWeight.w500),
            //                 ),
            //               ]),
            //             ),
            //           ],
            //         ),

            //         GestureDetector(
            //           onTap: () {
            //             Estu.forceNavigateTo(context, StudentCard());
            //           },
            //           child: Image.asset(
            //             Images.TRACED,
            //             scale: isTab(context) ? 3 : 4,
            //           ),
            //         )
            //       ],
            //     ),
            //   ],
            // ),
            )
      ],
    );
  }
}
