// ignore_for_file: prefer_const_constructors
import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/assignment.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/classProvider.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/examinations.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/mark_sheet.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/applyLeaves/apply_leaves.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/attendence/attendence.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/assignment.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/dairy.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/leaveReportPage/leaveReport.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/timeTable.dart/timeTable.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/writeNotice/writeNotice.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
// import 'package:get/get_connect/http/src/utils/utils.dart';
import '../../../globalWidgets/text_widget.dart';
import '../../timeTable.dart/attendence.dart';
import '../../upload_marksheet/selectclasspage/slectclasspage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../../api_services/teacherApiServices/profileApi.dart';
import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../globalWidgets/teacherGlobalWidgets/snackBar.dart';
import '../../../providers/teacherProviders/homeProvider.dart';
import '../../../responsive.dart';
// import '../../../views/upload_marksheet/selectclasspage/slectclasspage.dart';
import '../../childAssessment/child_assessment.dart';
import '../../library_books/teacher_library.dart';

class DashBoard extends StatefulWidget {
  DashBoard({
    Key? key,
    this.teacherDDate,
  }) : super(key: key);
  final teacherDDate;

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  getClassData() async {
    // final prefs = await SharedPreferences.getInstance();
    // className = prefs.getString('className')!;
    // classId = prefs.getString('classId')!;
    // sectionName = prefs.getString('sectionName')!;
    // sectionId = prefs.getString('sectionId')!;
    // print('sectionName    >>>' + sectionName);
    setState(() {});
  }

  String className = '';

  String classId = '';

  String sectionName = '';

  String sectionId = '';

  @override
  void initState() {
    super.initState();
    getClassData();
    fetchTeacherDetails();
    fetchNextClass();
    classDetailsProvider =
    Provider.of<ClassDetailsProvider>(context, listen: false);
    log("PRINTING ${widget.teacherDDate.toString()}");
  }

  var teacherDetails;
  var responce;
  var resNOK;
  //TeachersDetailsApis
  fetchTeacherDetails() async {
    final prefs = await SharedPreferences.getInstance();
    var responce = await ProfileApi().teacherProfile(context);
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        teacherDetails = responce['details'];
        prefs.setString('teacherName', teacherDetails['name']);
        prefs.setString('teacherImage', teacherDetails['profile_image']);
        if (teacherDetails['class_details'] == null) {
          classDetailsProvider.checkTeacherIsClassTeacher(false);
        } else {
          if (teacherDetails['class_details'].isNotEmpty) {
            log("Saving Data");
            classDetailsProvider.checkTeacherIsClassTeacher(true);
            classDetailsProvider.getClassDetaila(teacherDetails);
          } else {
            log("Not Saving Data");
            classDetailsProvider.checkTeacherIsClassTeacher(false);
          }
          log("${classDetailsProvider.className.toString()}");
          log("${classDetailsProvider.classId.toString()}");
          log("${classDetailsProvider.sectionId.toString()}");
          log("${classDetailsProvider.sectionName.toString()}");
        }
        // prefs.setString('className', teacherDetails['class_details']['title'] ?? '');
        // prefs.setString('sectionName', teacherDetails['section_details']['section_name'] ?? '');
        // prefs.setString('classId', teacherDetails['class_details']['id'] ?? '');
        // prefs.setString('sectionId', teacherDetails['section_details']['id'] ?? '');
        print(teacherDetails);
        log("PRINTING ${teacherDetails.toString()}");
        log("responce ${responce.toString()}");
        // debugPrint('print(teacherDetails);: $print(teacherDetails);');
      });
    } else {
      setState(() {
        resNOK = responce['status'];
        print(resNOK);
      });
    }
  }

  var nextClassDetails;
  var res;
  var nextResNOK;
  //NextClass Apis
  fetchNextClass() async {
    var res = await UserAPI().getNextClass(context);
    if (res != null && res['status'] == 'OK') {
      setState(() {
        nextClassDetails = res['details'];
        print(nextClassDetails);
        // debugPrint('print(teacherDetails);: $print(teacherDetails);');
      });
    } else {
      setState(() {
        nextResNOK = res['status'];
        print(nextResNOK);
      });
    }
  }

  ClassDetailsProvider classDetailsProvider = ClassDetailsProvider();
  var loading = false;
  isDataExist(homePro, classProvider) async {
    setState(() {
      loading = true;
    });
    var response = await HomeScreenAPI().getStudentClassAttendenceList(
        context, "", "", "", classProvider.classId, classProvider.sectionId);
    if (response['status'] == "OK") {
      setState(() {
        loading = false;
      });
      // Estu.navigateTo(
      //   context,
      //   AttendancePage(
      //       isInClassDetails: homePro.enabledClassDetails,
      //       isFromNextClass: false,
      //       fromwhere: 'Home',
      //       subject: teacherDetails == null
      //           ? resNOK == 'NOK'
      //               ? ""
      //               : ""
      //           : teacherDetails['class_details'] == null
      //               ? ""
      //               : teacherDetails['class_details']['title'].toString(),
      //       time: nextClassDetails == null
      //           ? nextResNOK == 'NOK'
      //               ? ""
      //               : ""
      //           : '${nextClassDetails['time_from'].toString()} ${nextClassDetails['time_to'].toString()}',
      //       classID: classProvider.classId,
      //       subject_title_table_id: nextClassDetails == null
      //           ? null
      //           : nextClassDetails['subject_timetable_id']),
      // );
   
   
    } else {
      setState(() {
        loading = false;
      });
      Estu.navigateTo(
        context,
        timetable(
          isInClassDetails: homePro.enabledClassDetails,
        ),
      );
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          response['error'].toString(),
        ),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final classProvider = Provider.of<ClassDetailsProvider>(context);
    // final attandenceProvider = Provider.of<AttendenceProvider>(context);

    // print('sectionName    >>>' + sectionName);
    List<String> details = classProvider.isClassTeacher
        ? [
            'attendance',
            'time_table',
            'diary',
            'assignment',
            'marksheet',
            'leave_report',
            'library',
            'my_leaves',
          ]
        : [
            'attendance',
            'time_table',
            'diary',
            'assignment',
            'marksheet',
            'library',
            'my_leaves',
          ];
    List<String> details2 = [
      // 'Home',
      'attendance',
      'time_table',
      'diary',
      'assignment',
      'Write notice',
      'leave_report',
      'library',
      'my_leaves',
    ];
    List<String> images = classProvider.isClassTeacher
        ? [
            Images.ATTENDANCE_ICON,
            Images.TIMETABLE_ICON,
            Images.DAIRY_ICON,
            Images.ASSIGNMENT_ICON,
            Images.ACADEMICS_ICON,
            Images.LEAVE_REPORT_ICON,
            Images.LIBRARY_ICON,
            Images.LEAVES,
          ]
        : [
            Images.ATTENDANCE_ICON,
            Images.TIMETABLE_ICON,
            Images.DAIRY_ICON,
            Images.ASSIGNMENT_ICON,
            Images.ACADEMICS_ICON,
            Images.LIBRARY_ICON,
            Images.LEAVES,
          ];

    List<String> images2 = [
      // Images.CLASS_HOME,
      Images.ATTENDANCE_ICON,
      Images.TIMETABLE_ICON,
      Images.DAIRY_ICON,
      Images.ASSIGNMENT_ICON,
      Images.WRITE_NOTES,
      Images.LEAVE_REPORT_ICON,
      Images.LIBRARY_ICON,
      Images.LEAVES,
      Images.CHILDASSISSMENT
    ];

    List colors = [
      // tlightbrown.withOpacity(0.1), //1
      Color.fromRGBO(226, 163, 179, 0.06), //2
      Color.fromRGBO(210, 192, 94, 0.06), //3
      Color.fromRGBO(239, 103, 27, 0.06), //4
      Color.fromRGBO(109, 2260, 17, 0.06), //5
      Color.fromRGBO(46, 49, 221, 0.06), //6
      Color.fromRGBO(255, 67, 67, 0.06), //7
      Color.fromRGBO(30, 168, 159, 0.06), //8
      Color.fromRGBO(255, 67, 67, 0.06), //9

      tdarkblue.withOpacity(0.1)
    ];
    List colorstwo = [
      // tlightbrown.withOpacity(0.1), //1
      Color.fromRGBO(226, 163, 179, 0.06), //2
      Color.fromRGBO(210, 192, 94, 0.06), //3
      Color.fromRGBO(239, 103, 27, 0.06), //4
      Color.fromRGBO(109, 2260, 17, 0.06), //5
      Color.fromRGBO(218, 76, 219, 0.06), //6
      Color.fromRGBO(255, 67, 67, 0.06), //7
      Color.fromRGBO(30, 168, 159, 0.06), //8
      Color.fromRGBO(255, 67, 67, 0.06), //9

      tdarkblue.withOpacity(0.1)
    ];
    List textcolor = [
      // tlightbrown,
      tlightblue,
      tlightpink,
      tPrimaryColor,
      tpincolor,
      tbrowncolors,
      tlightblue,
      tbrown,
      torange,
    ];

    return Consumer<HomeProvider>(builder: (context, homeProvider, _) {
      return Column(
        children: [
          if (classDetailsProvider.isClassTeacher)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              homeProvider.changeClassDetailsMode(context);
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: isTab(context) ? 12 : 10,
                  horizontal: isTab(context) ? 8 : 6),
              decoration: BoxDecoration(
                  color: tWhite,
                  boxShadow: [tBoxShadow],
                  borderRadius: BorderRadius.circular(16)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  !homeProvider.enabledClassDetails
                      ? classDetailsProvider.isClassTeacher
                          ? Text(' ')
                          : Text('')
                      : Padding(
                          padding: EdgeInsets.only(left: 10, right: 15),
                          child: Image(
                            image: AssetImage(
                              Images.ARROW_LEFT_HOME,
                            ),
                            width: isTab(context) ? 35 : 25,
                            color: tPrimaryColor,
                          ),
                        ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        vertical: isTab(context) ? 10 : 7,
                        horizontal: isTab(context) ? 14 : 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      // color: Color.fromRGBO(38, 97, 27, 0.06),
                    ),
                    child: Image(
                      image: AssetImage(
                        Images.HOME_BOTTOM,
                      ),
                      color: tPrimaryColor,
                      width: isTab(context) ? 60 : 40,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  !homeProvider.enabledClassDetails
                      ? classDetailsProvider.isClassTeacher
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: "My Class",
                                  color: tBlack,
                                  fontWeight: FontWeight.w800,
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                ),
                                // Text("Class : 3rd . Section (B)"),
                                !homeProvider.enabledClassDetails
                                    ? classDetailsProvider.isClassTeacher
                                        ? Container(
                                            width: isTab(context)
                                                ? 30.w
                                                : MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.4,
                                            child: TextWidget(
                                              text:
                                                  'Class :${classDetailsProvider.className}.Section(${classDetailsProvider.sectionName})',
                                              color: tGray.withOpacity(0.8),
                                              fontWeight: FontWeight.w700,
                                              fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                                              textAlign: TextAlign.start,
                                              maxLines: 2,
                                            ),
                                          )
                                        : Text('No class')
                                    : Text(''),
                              ],
                            )
                          : TextWidget(
                              text: "Go Home",
                              fontWeight: FontWeight.w700,
                              fontSize: isTab(context) ? 10.sp : 12.sp,
                            )
                      //  Text('Go Home',STY)
                      : TextWidget(
                          text: "Go Home",
                          fontWeight: FontWeight.w700,
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                        ),
                  Spacer(),
                  !homeProvider.enabledClassDetails
                      ? classDetailsProvider.isClassTeacher
                          ? Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Image(
                                image: AssetImage(
                                    Images.HOME_LEFT_HORIZONAT_ARROW),
                                width: isTab(context) ? 40 : 25,
                                color: tPrimaryColor,
                              ),
                            )
                          : Text(' ')
                      : Text(''),
                ],
              ),
            ),
          ),
          if (classDetailsProvider.isClassTeacher)
          SizedBox(
            height: 2.h,
          ),
          Container(
            child: GridView.builder(
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              itemCount: details.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: isTab(context) ? 1.2 : 0.9,
                crossAxisCount: 3,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
              ),
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () async {
                    if (index == 0) {
                      final homePro =
                          Provider.of<HomeProvider>(context, listen: false);

                      log("IS CLASS TEACHER _ > ${classProvider.sectionId}  --  ${classProvider.classId}");

                      if (homePro.enabledClassDetails) {
                        Estu.navigateTo(
                          context,
                          AttendancePage(
                            isInClassDetails: homePro.enabledClassDetails,
                            isFromNextClass: false,
                            fromwhere: 'Home',
                            subject: teacherDetails == null
                                ? ""
                                : teacherDetails['class_details'] == null
                                    ? ""
                                    : teacherDetails['class_details']['title'].toString(),
                            time: "",
                            classID: classProvider.classId,
                            sectionID: classProvider.sectionId,
                            sub: null,
                            subject_title_table_id: null,
                          ),
                        );
                      } else {
                        Estu.navigateTo(
                          context,
                          timetable1(
                            isInClassDetails: homePro.enabledClassDetails,
                          ),
                        );
                      }
                    } else if (index == 1) {
                      print('timte tablee');
                      Estu.navigateTo(
                        context,
                        timetable(
                          isInClassDetails: homeProvider.enabledClassDetails,
                        ),
                      );
                    } else if (index == 2) {
                      Estu.navigateTo(
                        context,
                        Diary(
                          isInCLassDetails: homeProvider.enabledClassDetails,
                        ),
                      );
                    } else if (index == 4) {
                      if (homeProvider.enabledClassDetails) {
                        Estu.navigateTo(context, WriteNotice());
                      } else {
                        Estu.navigateTo(
                          context,
                          SelectClassPage(),
                        );
                      }
                    } else if (index == 3) {
                      Estu.navigateTo(
                        context,
                        Assignment(
                          isInClassDetails: homeProvider.enabledClassDetails,
                        ),
                      );
                    } else if (index == 5) {
                      if (classProvider.isClassTeacher) {
                        Estu.navigateTo(context, LeaveReport());
                      } else {
                        Estu.navigateTo(context, TeacherLibraryBooks());
                      }
                    } else if (index == 6) {
                      if (classProvider.isClassTeacher) {
                        Estu.navigateTo(context, TeacherLibraryBooks());
                      } else {
                        log("TAP my_leaves");
                        Estu.navigateTo(context, ApplyLeaves(isEdit: false));
                      }
                    } else if (index == 7) {
                      log("TAP 7");
                      Estu.navigateTo(
                        context,
                        ApplyLeaves(
                          isEdit: false,
                        ),
                      );
                    } else if (index == 8) {
                      log("TAP 8");
                      Estu.navigateTo(
                        context,
                        ChildAssessment(),
                      );
                    } else if (index == 9) {
                      log("TAP 10");
                      Estu.navigateTo(
                        context,
                        ChildAssessment(),
                      );
                    } else {
                      // log("11${classDetailsProvider.className.toString()}");
                      // log("11k${classDetailsProvider.classId.toString()}");
                      // log("11k${classDetailsProvider.sectionId.toString()}");
                      // log("11${classDetailsProvider.sectionName.toString()}");

                      // if (classProvider.isClassTeacher) {
                      //   homeProvider.changeClassDetailsMode(context);
                      // } else {
                      //   GlobalSnackBar.showSnackBar(
                      //       context, "You're not a class teacher");
                      // }
                    }
                  },
                  child: Consumer<ClassDetailsProvider>(
                      builder: (context, classDetailsProvider, _) {
                    return index == 1 && loading == true
                        ? Center(
                            child: CircularProgressIndicator(
                              color: tPrimaryColor,
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                                color: colors[index],
                                borderRadius: BorderRadius.circular(20),
                                // border: Border.all(
                                //     color: homeProvider.enabledClassDetails
                                //         ? colors[index]
                                //         : colorstwo[index],
                                //     width: 2)
                                    
                                    ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                index == 0 && !homeProvider.enabledClassDetails
                                    ?
                                    // classDetailsProvider.isClassTeacher
                                    //         ? Text(
                                    //             '${classDetailsProvider.className} ${classDetailsProvider.sectionName}',
                                    //             style: GoogleFonts.nunito(
                                    //               color: tlightbrown,
                                    //               fontWeight: FontWeight.w600,
                                    //               fontSize: isTab(context)
                                    //                   ? 11.sp
                                    //                   : 13.sp,
                                    //             ),
                                    //             textAlign: TextAlign.center,
                                    //             maxLines: 2,
                                    //           )
                                    //         : Text('No class')
                                    //     :
                                    Image.asset(
                                        homeProvider.enabledClassDetails
                                            ? images2[index]
                                            : images[index],
                                        // scale: isTab(context) ? 2 : 3,
                                        scale: isTab(context) ? 2.5 : 4.5,
                                        // fit: BoxFit. fill,
                                      )
                                    : Image.asset(
                                        homeProvider.enabledClassDetails
                                            ? images2[index]
                                            : images[index],
                                        // scale: isTab(context) ? 2 : 3,
                                        scale: isTab(context) ? 2.5 : 4.5,
                                        // fit: BoxFit. fill,
                                      ),
                                  Center(
                                  child: TextWidget(
                                    text: homeProvider.enabledClassDetails
                                        ? details2[index].tr
                                        : details[index].tr,
                                    fontSize: isTab(context) ? 9.sp : 10.sp,
                                    // color: textcolor[index],
                                    fontWeight: isTab(context)
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    // FontWeight.w500,
                                    overflow: TextOverflow.clip,
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          );
                  }),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
