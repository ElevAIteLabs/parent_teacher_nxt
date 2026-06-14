import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/homeProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/attendence/attendence.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../../globalWidgets/text_widget.dart';
import '../../../providers/teacherProviders/attendenceProvider.dart';

class NextClass extends StatefulWidget {
  const NextClass({Key? key}) : super(key: key);
  @override
  State<NextClass> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<NextClass> {
  var nextClassDetails;
  var res;
  var nextResNOK;
  //NextClass Apis
  fetchNextClass() async {
    var res = await UserAPI().getNextClass(context);
    if (res != null && res['status'] == 'OK') {
      setState(() {
        nextClassDetails = res['details'];
        log("NEXT CLASS _ ${res.toString()}");
        // debugPrint('print(teacherDetails);: $print(teacherDetails);');
      });
    } else {
      setState(() {
        nextResNOK = res['status'];
        log("NEXT CLASS _ ${res.toString()}");
      });
    }
  }

  @override
  @override
  void initState() {
    super.initState();
    fetchNextClass();
  }

  Widget build(BuildContext context) {
    final attandenceProvider = Provider.of<AttendenceProvider>(context);
    final attendenceProvider = Provider.of<AttendenceProvider>(context);
    return Consumer<HomeProvider>(builder: (context, homeProvider, _) {
      if (nextResNOK == 'NOK') {
        return Align(
              child: Center(
              child: Text(
                '',
                style: GoogleFonts.amaranth(
                  color: tBlack,
                  fontSize: isTab(context) ? 0.sp : 0.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              //  Lottie.asset(
              //   Images.NO_DATA_LOTTIE,
              // ),
            ));
      } else {
        return nextClassDetails == null
              ? Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: double.infinity,
                    height: 10.h,
                    decoration: BoxDecoration(
                      boxShadow: [tBoxShadow],
                      color: tWhite,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                )
              : Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      // border: Border.all(color: tPrimaryColor, width: 1.5),
                      color: Color.fromRGBO(36, 132, 58, 0.1)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                                    'next_class'.tr,
                                    style: GoogleFonts.amaranth(
                                      color: tPrimaryColor,
                                      fontSize: isTab(context) ? 14.sp : 18.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    
                                  ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                TextWidget(
                                  text: 'Class : ',
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w600,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Container(
                                  
                                  child: TextWidget(
                                    text: nextClassDetails['class']['title']
                                        .toString(),
                                    fontSize: isTab(context) ? 10.sp : 10.sp,
                                    fontWeight: FontWeight.w600,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                       
                        ],
                      ),
                      Padding(
                        padding:   EdgeInsets.only(
                          left: 52
                        ),
                        child: Row(
                          children: [
                               TextWidget(
                              text: nextClassDetails['subject']['subject_name']
                                      .toString() 
                                  ,
                              color: tBlack,
                              fontSize: isTab(context) ? 8.sp : 9 .sp,
                              fontWeight: FontWeight.w700,
                            ),
                            TextWidget(
                              text:' class : '+ 'section '.tr +
                                  '(' +
                                  nextClassDetails['section']['section_name']
                                      .toString() +
                                  ')',
                              color: tGray,
                              fontSize: isTab(context) ? 8.sp : 9.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Center(
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                              vertical: 1.h, horizontal: 0.w),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              // border: Border.all(color: tPrimaryColor, width: 1.5),
                              color: tWhite),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextWidget(
                                  text: nextClassDetails['time_from'],
                                  color: tPrimaryColor,
                                  fontSize: isTab(context) ? 8.sp : 12.sp,
                                  fontWeight: FontWeight.w600),
                              SizedBox(
                                width: 1.w,
                              ),
                              TextWidget(
                                  text: 'to',
                                  color: tPrimaryColor,
                                  fontSize: isTab(context) ? 8.sp : 12.sp,
                                  fontWeight: FontWeight.w600),
                              SizedBox(
                                width: 1.w,
                              ),
                              TextWidget(
                                  text: nextClassDetails['time_to'],
                                  color: tPrimaryColor,
                                  fontSize: isTab(context) ? 8.sp : 12.sp,
                                  fontWeight: FontWeight.w600),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                      Center(
                        child: Container(
                          height: isTab(context) ? 70 : 40,
                          width: 60.w,
                          child: Button(
                            borderSide: BorderSide(
                              color: tPrimaryColor,
                            ),
                            color: tPrimaryColor,
                            textcolor: tWhite,
                            bottonText: 'Take Attendance',
                            onTap: (startLoading, stopLoading, btnState) async {
                              startLoading();
                              var res = await HomeScreenAPI().getStartClass(
                                  context,
                                  "",
                                  nextClassDetails['subject_timetable_id']
                                      .toString());
                              if (res != null && res['status'] == 'OK') {
                                attendenceProvider.getClassFromAndToTime(
                                    nextClassDetails['time_from'],
                                    nextClassDetails['time_to'],
                                    false);
                                stopLoading();

                                // Estu.forceNavigateTo(
                                //   context,
                                //   AttendancePage(
                                //     // isInClassDetails: false,
                                //     nextClassDetails: nextClassDetails,
                                //     // isFromNextClass: true,
                                //     isInClassDetails: homeProvider.enabledClassDetails,
                                //     isFromNextClass: false,
                                //   ),
                                // );
                                var res = await HomeScreenAPI()
                                    .getTeacherClassSection(context);
                                if (res != null && res['status'] == 'OK') {
                                  // filterClassId = "${res['details'][0]['class_id']}";
                                  // filterSectionId = '${res['details'][0]['section_id']}';

                                  var response = await HomeScreenAPI()
                                      .getStudentClassAttendenceList(
                                          context,
                                          nextClassDetails[
                                                  'subject_timetable_id']
                                              .toString(),
                                          '',
                                          '',
                                          "${res['details'][0]['class_id']}",
                                          '${res['details'][0]['section_id']}');
                                  if (response != null &&
                                      response['status'] == 'OK') {
                                    //  response['details']
                                    List absentList = [];
                                    List presentList = [];
                                    for (var i = 0;
                                        i < response['details'].length;
                                        i++) {
                                      if (response['details'][i]['status'] ==
                                              2 ||
                                          response['details'][i]['status'] ==
                                              '2') {
                                        absentList.add(
                                            response['details'][i]['status']);
                                      } else {
                                        presentList.add(
                                            response['details'][i]['status']);
                                      }
                                    }
                                    print(absentList);
                                    print(
                                        "absentList.length......................");
                                    print(presentList.length);
                                    setState(() {
                                      attandenceProvider.storeStudentsLength(
                                          response['details'].length,
                                          absentList.length,
                                          presentList.length);
                                    });
                                    //                                   Estu.navigateTo(
                                    //   context,
                                    //   AttendancePage(
                                    //     isInClassDetails: homePro.enabledClassDetails,
                                    //     isFromNextClass: false,
                                    //     fromwhere: 'Home',
                                    //     subject: teacherDetails == null
                                    //         ? resNOK == 'NOK'
                                    //             ? ""
                                    //             : ""
                                    //         : teacherDetails['class_details'] == null
                                    //             ? ""
                                    //             : teacherDetails['class_details']['title'].toString(),
                                    //     time: nextClassDetails == null
                                    //         ? nextResNOK == 'NOK'
                                    //             ? ""
                                    //             : ""
                                    //         : '${nextClassDetails['time_from'].toString()} ${nextClassDetails['time_to'].toString()}',
                                    //     classID: classProvider.classId,
                                    //     subject_title_table_id: nextClassDetails == null ? null : nextClassDetails['subject_timetable_id'],
                                    //     sectionID: classProvider.sectionId,
                                    //   ),
                                    // );
                                    //  params>>>>8125590226
                                    Estu.forceNavigateTo(
                                      context,
                                      AttendancePage(
                                        // isInClassDetails: false,
                                        nextClassDetails: nextClassDetails,
                                        // isFromNextClass: true,
                                        isInClassDetails:
                                            homeProvider.enabledClassDetails,
                                        isFromNextClass: false,
                                        fromwhere: 'Home',
                                        subject:
                                            '${nextClassDetails['time_from']} to ${nextClassDetails['time_to']}',
                                        time: nextClassDetails['subject']
                                                ['subject_name']
                                            .toString(),
                                        classID: res['details'][0]['class_id'],
                                        sub: res['details'][0]['subject_id'],
                                        sectionID: res['details'][0]
                                            ['section_id'],
                                        subject_title_table_id:
                                            nextClassDetails[
                                                    'subject_timetable_id']
                                                .toString(),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text('No students found'),
                                    ));
                                  }
                                } else {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text('No class found'),
                                  ));
                                }
                              } else {
                                stopLoading();
                                Estu.createAlert(context, 'Oopss..!',
                                    res['error'].toString());
                              }
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 0.5.h,
                      )
                    ],
                  ),
                );
      }
    });
  }
}
