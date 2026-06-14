// ignore_for_file: unused_local_variable

import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/assessments.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/dairyPage.dart';
// import 'package:NXT_School_managment_teacher_parent/views/generated_certficates/certificates.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/student_details.dart';
// import 'package:NXT_School_managment_teacher_parent/views/hostel_detail_screen/hostel_detail_screen.dart';
import 'package:NXT_School_managment_teacher_parent/views/leaveReports/leave_reports.dart';
import 'package:NXT_School_managment_teacher_parent/views/library/library_screen.dart';
import 'package:NXT_School_managment_teacher_parent/views/livetrack/livetrack.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/feesPaymentPage.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/skill_tyro_homepage.dart';
import 'package:NXT_School_managment_teacher_parent/views/timeTable/timeTable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';
import '../../attendence/attendence.dart';
import '../../child_assessment/child_assessment.dart';
import '../../marksheets/marksheetsPage.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({
    Key? key,
    this.studntDetails,
  }) : super(key: key);
  final studntDetails;
  @override
  Widget build(BuildContext context) {
    List<String> details = [
      'time_table',
      'attendance',
      'bus_tracking',
      'pay_fees',
      'diary',
      // 'Fees History',
      'marksheet',
      "assignment",
      "leave_report",
      // "child_assessment",
      'library',
      'hostel',
    ];
    List<String> images = [
      Images.TIMETABLE_ICON,
      Images.ATTENDANCE_ICON,
      Images.BUS_TRACKING_ICON,
      Images.PAY_FEES_ICON,
      Images.DAIRY_ICON,
      // Images.FEES_HISTORY_ICON,
      Images.ACADEMICS_ICON,
      Images.ASSIGNMENT_ICON,
      Images.LEAVE_REPORT_ICON,
      // Images.ASSESSMENT_ICON,
      Images.LIBRARY_ICON,
      Images.HOSTEL_ICON
    ];

    List textcolor = [
      Color.fromRGBO(210, 192, 94, 0.06),
      Color.fromRGBO(226, 163, 179, 0.06),
      Color.fromRGBO(41, 119, 15, 0.06),
      Color.fromRGBO(15, 111, 199, 0.06),
      Color.fromRGBO(239, 103, 27, 0.06),
      // Color.fromRGBO(15, 111, 199, 0.06),
      Color.fromRGBO(109, 2260, 17, 0.06),
      Color.fromRGBO(109, 2260, 17, 0.06),
      Color.fromRGBO(210, 192, 94, 0.06),
      Color.fromRGBO(170, 0, 251, 0.06),
      // Color.fromRGBO(30, 168, 159, 0.06),
      Color.fromRGBO(238, 28, 204, 0.06),

      // tBrown2
    ];
    List<String> detailstwo = [
      'time_table',
      'attendance',
      // 'bus_tracking',
      'pay_fees',
      'diary',
      // 'Fees History',
      'marksheet',
      "assignment",
      "leave_report",
      "Online assessment",
      // 'library',
      // 'hostel',
    ];
    List<String> imagestwo = [
      Images.TIMETABLE_ICON,
      Images.ATTENDANCE_ICON,
      // Images.BUS_TRACKING_ICON,
      Images.PAY_FEES_ICON,
      Images.DAIRY_ICON,
      // Images.FEES_HISTORY_ICON,
      Images.ACADEMICS_ICON,
      Images.ASSIGNMENT_ICON,
      Images.LEAVE_REPORT_ICON,
      Images.ASSESSMENT_ICON,
      // Images.LIBRARY_ICON,
      // Images.HOSTEL_ICON
    ];

    List textcolortwo = [
      Color.fromRGBO(210, 192, 94, 0.06),
      Color.fromRGBO(226, 163, 179, 0.06),
      // Color.fromRGBO(41, 119, 15, 0.06),
      Color.fromRGBO(15, 111, 199, 0.06),
      Color.fromRGBO(239, 103, 27, 0.06),
      // Color.fromRGBO(15, 111, 199, 0.06),
      Color.fromRGBO(109, 2260, 17, 0.06),
      Color.fromRGBO(109, 2260, 17, 0.06),
      Color.fromRGBO(210, 192, 94, 0.06),
      Color.fromRGBO(170, 0, 251, 0.06),
      // Color.fromRGBO(30, 168, 159, 0.06),
      // Color.fromRGBO(238, 28, 204, 0.06),

      // tBrown2
    ];

    bool isHostelMember = studntDetails['is_hostel'] ?? false;
    bool isLibraryMember = studntDetails['is_library_member'] ?? false;

    List<Widget> gridItems = [];

int loopLength = studntDetails['key_skill_tyro'] == true ? detailstwo.length : details.length;

    // Add other items to the grid
    for 
    
    (int index = 0; index < loopLength ; index++)
    
     {
      gridItems.add(
        studntDetails['key_skill_tyro'] == true
            ? GestureDetector(
                onTap: () {
                  if (index == 0) {
                    Estu.navigateTo(
                        context, Timetable(studntDetails: studntDetails));
                  } else if (index == 1) {
                    Estu.navigateTo(
                      context,
                      Attendence(
                        studentDetails: studntDetails,
                      ),
                    );
                  }

                  // else if (index == 2) {
                  //   Estu.navigateTo(context, LiveTrack(studntDetails: studntDetails));

                  // }
                  else if (index == 2) {
                    Estu.navigateTo(
                        context,
                        FeesPaymentPage(
                          studntDetails: studntDetails,
                        ));
                  } else if (index == 3) {
                    Estu.navigateTo(
                        context,
                        DairyPage(
                          studntDetails: studntDetails,
                        ));
                  }
                  // else if (index == 5) {
                  // }
                  else if (index == 4) {
                    Estu.navigateTo(
                        context, Marksheets(studntDetails: studntDetails));
                  } else if (index == 5) {
                    Estu.navigateTo(
                        context, Assessments(studntDetails: studntDetails));
                  } else if (index == 6) {
                    Estu.navigateTo(
                        context, LeaveReports(studntDetails: studntDetails));
                  } 
                  
                  else if (index == 7) {
                    // print
                    Estu.navigateTo(
                      context,
                      SkillTyroHomepageScreen(studntDetails: studntDetails),
                    );
                    // Estu.navigateTo(
                    //   context,
                    //   ChildAssessmentParent(studntDetails: studntDetails),
                    // );
                  }

                  // else if (index == 9 && studntDetails['key_skill_tyro']==false) {
                  //   print("library");
                  //   Estu.navigateTo(
                  //     context,
                  //     LibraryScreen(studentId: studntDetails['user_id'].toString()),
                  //   );
                  // } else if (index == 10) {
                  //   final parentProvider =
                  //       Provider.of<ParentProvider>(context, listen: false);
                  //   if (parentProvider.isHostel == true) {
                  //     log(studntDetails['student_id'].toString());
                  //     Estu.navigateTo(
                  //         context,
                  //         hostelStudent(
                  //             studentId: studntDetails['user_id'].toString()));
                  //   } else {
                  //     return Estu.createAlert(context, 'Oops!', 'Not a hosteller');

                  //   }
                  // }
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: textcolortwo[index],
                      borderRadius: BorderRadius.circular(15.0),
                      border: Border.all(color: textcolortwo[index])),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Container(
                        // height: isTab(context) ? 9.h : 8.5.h,
                        // width: isTab(context) ? 9.w : 8.5.w,
                        child: Image.asset(
                          imagestwo[index],
                          scale: isTab(context) ? 2.5 : 4.5,
                          // color: textcolor[index],
                        ),
                      ),
                      Center(
                        child: TextWidget(
                          text: detailstwo[index].tr,
                          textAlign: TextAlign.center,
                          fontSize: isTab(context) ? 9.sp : 10.sp,
                          // color: textcolor[index],
                          fontWeight: FontWeight.w500,

                          overflow: TextOverflow.clip,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : GestureDetector(
                onTap: () {
                  if (index == 0) {
                    Estu.navigateTo(
                        context, Timetable(studntDetails: studntDetails));
                  } else if (index == 1) {
                    Estu.navigateTo(
                      context,
                      Attendence(
                        studentDetails: studntDetails,
                      ),
                    );
                  } else if (index == 2) {
                    Estu.navigateTo(
                        context, LiveTrack(studntDetails: studntDetails));
                  } else if (index == 3) {
                    Estu.navigateTo(
                        context,
                        FeesPaymentPage(
                          studntDetails: studntDetails,
                        ));
                  } else if (index == 4) {
                    Estu.navigateTo(
                        context,
                        DairyPage(
                          studntDetails: studntDetails,
                        ));
                  }
                  // else if (index == 5) {
                  // }
                  else if (index == 5) {
                    Estu.navigateTo(
                        context, Marksheets(studntDetails: studntDetails));
                  } else if (index == 6) {
                    Estu.navigateTo(
                        context, Assessments(studntDetails: studntDetails));
                  } else if (index == 7) {
                    Estu.navigateTo(
                        context, LeaveReports(studntDetails: studntDetails));
                  } 
                  
                  // else if (index == 8) {
                  //   Estu.navigateTo(
                  //     context,
                  //     ChildAssessmentParent(studntDetails: studntDetails),
                  //   );
                  // }
                  
                   else if (index == 8 
                       ) {
                    print("library");
                    Estu.navigateTo(
                      context,
                      LibraryScreen(
                          studentId: studntDetails['user_id'].toString()),
                    );
                  } else if (index == 9) {
                    final parentProvider =
                        Provider.of<ParentProvider>(context, listen: false);
                    if (parentProvider.isHostel == true) {
                      log(studntDetails['student_id'].toString());
                      Estu.navigateTo(
                          context,
                          hostelStudent(
                              studentId: studntDetails['user_id'].toString()));
                    } else {
                      return Estu.createAlert(
                          context, 'Oops!', 'Not a hosteller');
                    }
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: textcolor[index],
                      borderRadius: BorderRadius.circular(15.0),
                      border: Border.all(color: textcolor[index])),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Container(
                        // height: isTab(context) ? 9.h : 8.5.h,
                        // width: isTab(context) ? 9.w : 8.5.w,
                        child: Image.asset(
                          images[index],
                          scale: isTab(context) ? 2.5 : 4.5,
                          // color: textcolor[index],
                        ),
                      ),
                      Center(
                        child: TextWidget(
                          text: details[index].tr,
                          textAlign: TextAlign.center,
                          fontSize: isTab(context) ? 9.sp : 10.sp,
                          // color: textcolor[index],
                          fontWeight: FontWeight.w500,

                          overflow: TextOverflow.clip,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      );
    }
    // if (isHostelMember) {
    //   gridItems.add(
    //     GestureDetector(
    //       onTap: () {
    //         Estu.navigateTo(
    //             context,
    //             HostelDetailsScreen(
    //               studentId: studntDetails['student_id'].toString(),
    //             ));
    //       },
    //       child: Container(
    //         decoration: BoxDecoration(
    //           color: tGreen.withOpacity(0.1),
    //           borderRadius: BorderRadius.circular(10.0),
    //           border: Border.all(color: Colors.white),
    //         ),
    //         child: Column(
    //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //           children: <Widget>[
    //             Container(
    //               height: isTab(context) ? 9.h : 9.h,
    //               width: isTab(context) ? 9.w : 9.w,
    //               child: Image.asset(
    //                 Images.HOSTEL,
    //                 scale: isTab(context) ? 1 : 2,
    //                 color: tGreen,
    //               ),
    //             ),
    //             Center(
    //               child: Text(
    //                 'hostel'.tr,
    //                 style: TextStyle(
    //                   fontSize: isTab(context) ? 9.sp : 11.sp,
    //                   color: tGreen,
    //                   fontWeight: FontWeight.w700,
    //                 ),
    //                 overflow: TextOverflow.ellipsis,
    //                 maxLines: 2,
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //   );
    // }

    if (isLibraryMember) {
      gridItems.add(
        GestureDetector(
          onTap: () {
            Estu.navigateTo(
                context,
                LibraryScreen(
                  studentId: studntDetails['student_id'].toString(),
                ));
          },
          child: Container(
            decoration: BoxDecoration(
              color: tOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: Colors.white),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Container(
                  height: isTab(context) ? 9.h : 9.h,
                  width: isTab(context) ? 9.w : 9.w,
                  child: Image.asset(
                    Images.LIBRARY,
                    scale: isTab(context) ? 1 : 2,
                    color: tOrange,
                  ),
                ),
                Center(
                  child: Text(
                    'library'.tr,
                    style: TextStyle(
                      fontSize: isTab(context) ? 9.sp : 11.sp,
                      color: tOrange,
                      fontWeight: FontWeight.w700,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      itemCount: gridItems.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: isTab(context) ? 1.2 : 0.9,
        crossAxisCount: 3,
        mainAxisSpacing: 15,
        crossAxisSpacing: isTab(context) ? 25 : 15,
      ),
      itemBuilder: (BuildContext context, int index) {
        return gridItems[index];
      },
    );
  }
}
