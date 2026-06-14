// ignore_for_file: must_be_immutable

import 'dart:async';
import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/statusConstants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/snackBar.dart';
// import 'package:NXT_School_managment_teacher_parent/models/teacherModels/ClassAttendencelistModel.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/attendenceProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/classProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/attendence/attendence.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/imageConstant.dart';

class TotalStudentsList extends StatefulWidget {
  TotalStudentsList({
    Key? key,
      this.shouldReload,
    this.nextClassDetails,
    this.status,
    // required this.classAttendenceApi,
    this.classId,
    this.sectionId,
    required this.isInClassDetails,
    required this.attendanceDate,
    required this.subjectId,
    this.subject_time_table_id,
    // required this.getTime,
  });
   final Function? shouldReload; 
  final subjectId;
  final nextClassDetails;
  final status;
  final classId;
  final sectionId;
  final isInClassDetails;
  final DateTime attendanceDate;
  final subject_time_table_id;
  // final Function getTime;
  // Future<ClassAttendenceListModel> classAttendenceApi;
  @override
  State<TotalStudentsList> createState() => _TotalStudentsListState();
}

class _TotalStudentsListState extends State<TotalStudentsList> {
  // List<bool> isPressed = [false, true, false, false, false, false, false, false];
  // List<String> studentName = <String>['Avinash', 'Manikanta', 'Vamsi', 'Gopi', 'Chandu', 'Pavan', 'Sai', 'Nihil'];
  // bool isChecked = false;
  ClassDetailsProvider classDetailsProvider = ClassDetailsProvider();
  // late Future<ClassAttendenceListModel> classAttendenceApi;
  var data;
  var dataNOK;

  @override
  
  void initState() {
   
    // setState(() {
    //   data = null;
    //   dataNOK = null;
    // });
     super.initState();
    _loadData();

    // Listen for reload callback if provided
    widget.shouldReload?.call(() {
      _loadData();
    });
  
  }
   void _loadData() {
     classDetailsProvider =
        Provider.of<ClassDetailsProvider>(context, listen: false);
    log("ddddddd${widget.isInClassDetails.toString()} ${widget.classId}");
    if (widget.isInClassDetails) {
      print("comming 111111");
      getClassWiseData();
    } else {
      print("comming 2222");

      getStudentClassAttList();
    }
    result.clear();
    presentStudentsList.clear();
    super.initState();

    log('attendance - ${widget.attendanceDate.toString()}');
    log("status - ${widget.status.toString()}");
    log("class id - ${classDetailsProvider.classId.toString()}");
    log("section id - ${classDetailsProvider.sectionId.toString()}");
    log("subject - ${widget.subjectId.toString()}");
  }

  List result = [];

  transformData(originalList) {
    for (var item in originalList) {
      String studentAttendanceId =
          item["student_class_attendance_id"].toString();
      String status = item["status"].toString();

      result.add({
        "student_class_attendance_id": studentAttendanceId,
        "status": status,
      });
    }
    log('-----------');
    log('result - ${result.toString()}');
    log('-----------');

    return result;
  }

  getStudentClassAttList() async {
    var subject_timetable_id = widget.subject_time_table_id == null
        ? ""
        : widget.subject_time_table_id.toString();
    if (widget.nextClassDetails == null) {
      log("WORKING 1 ");
      log("${widget.nextClassDetails.toString()}");
      log("LATEST RESPONE ${subject_timetable_id.toString()}");

      log("${widget.status.toString()}");
      log(widget.classId.toString());
      log(widget.sectionId.toString());
      log('''Printing  the values of null nextClasssDetails --  'NULL','NULL',${widget.status},${widget.classId},'${widget.sectionId},NULL''');
      print('im LIST hereeeee');
      var response = await HomeScreenAPI().getStudentClassAttendenceListModel(
          context,
          subject_timetable_id,
          '',
          widget.status == 0 ? '' : '${widget.status}',
          '${widget.classId}',
          '${widget.sectionId}');
      // log(response.toString());
      print('RESSSSSSSSSSSSS>>>>>$response');
      if (response['status'] == "OK") {
        setState(() {
          data = response["details"];
          transformData(data);
          log(response['details'].toString());
        });
      } else {
        setState(() {
          dataNOK = response["status"];
          log(response.toString());
        });
      }
    } else {
      log("WORKING 22");

      log("${widget.nextClassDetails['subject_timetable_id'].toString()}");
      log(widget.status.toString());
      log('''Printing  the values of nextClasssDetails --  ${widget.nextClassDetails['subject_timetable_id'].toString()}'',${widget.status},NULL,NULL '''
          '');

      var response = await HomeScreenAPI().getStudentClassAttendenceListModel(
          context,
          subject_timetable_id,
          '',
          widget.status == 0 ? '' : '${widget.status}',
          '${widget.classId}',
          '${widget.sectionId}');
      // log(response.toString());
      print('ELSERESSSSSSSSSSSSS>>>>>$response');

      if (response['status'] == "OK") {
        setState(() {
          data = response["details"];
          transformData(data);

          log(response['details'].toString());
        });
      } else {
        setState(() {
          dataNOK = response["status"];
          log(response.toString());
        });
      }
    }
  }

  getClassWiseData() async {
    print("1");
    var paramDataPrint = {
      "context": "context",
      "date":
          '${widget.attendanceDate.year}-${widget.attendanceDate.month}-${widget.attendanceDate.day}',
      "status": "${widget.status.toString()}",
      "class Id": "${classDetailsProvider.classId.toString()}",
      "section Id": "${classDetailsProvider.sectionId.toString()}",
      "subject Id": "${widget.subjectId.toString()}"
    };
    print("2");

    log(paramDataPrint.toString());
    log("Status P - ${widget.status.toString()}  ${classDetailsProvider.classId}");
    DateTime date = widget.attendanceDate;
    log('''Printing  the values of getClassWiseAttendance -- '${date.year}-${date.month}-${date.day}',NULL,${widget.status},${classDetailsProvider.classId},${classDetailsProvider.sectionId},${widget.subjectId},''');
    print("333333333333${widget.classId}");

    var response = await HomeScreenAPI().getClassWiseAttendance(
      context,
      '${date.year}-${date.month}-${date.day}',
      '',
      widget.status == 0 ? '' : '${widget.status}',
      widget.classId,
      // classDetailsProvider.classId,Future<dynamic>
      widget.sectionId,
      widget.subjectId == null ? "" : widget.subjectId.toString(),
    );
    print("4");

    log("LATEST RESPONE ${response.toString()}");
    if (response['status'] == "OK") {
      setState(() {
        data = response["details"];
        transformData(data);

        log("LATEST RESPONE ${response['details'].toString()}");
      });
    } else {
      setState(() {
        dataNOK = response["status"];
        log("LATEST RESPONE ${response.toString()}");
      });
    }
  }

  var selectedValue;
  var selectedIndex;
  List presentStudentsList = [];
  // List isPresent = [];
  // bool isPressed = false;

  getStatusOfStudent(studentId) {
    // try {
    //   var index = presentStudentsList.indexWhere((element) => element["student_class_attendance_id"].toString() == studentId.toString());
    //   return presentStudentsList[index]['status'].toString();
    // } catch (e) {
    //   log('not working');
    //   return '1';
    // }
    try {
      var index = result.indexWhere((element) =>
          element["student_class_attendance_id"].toString() ==
          studentId.toString());
      if (index != -1) {
        final s = result[index]['status'].toString();
        return (s == 'null' || s == '0' || s.isEmpty) ? '0' : s;
      } else {
        log('Student not found with ID: $studentId');
        return '0';
      }
    } catch (e) {
      log('Error: $e');
      return '0';
    }
  }

  @override
  Widget build(BuildContext context) {
    // final attandenceProvider =
    //     Provider.of<AttendenceProvider>(context, listen: false);
    return dataNOK == "NOK"
        ? Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Center(
              child: Lottie.asset(
                Images.NO_DATA_LOTTIE,
                height: 25.h
              ),
            ))
        : data == null
            ? ListView.builder(
                itemCount: 4,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Container(
                      margin:
                          EdgeInsets.symmetric(vertical: 12.0, horizontal:25.0),
                      width: double.infinity,
                      height: 9.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadiusDirectional.only(
                            bottomStart: Radius.circular(6),
                            topStart: Radius.circular(6),
                            topEnd: Radius.circular(6),
                            bottomEnd: Radius.circular(6)),
                      ),
                    ),
                  );
                },
              )
            // Padding(
            //     padding: const EdgeInsets.only(top: 100),
            //     child: Center(
            //       child: CircularProgressIndicator(
            //         color: tPrimaryColor,
            //       ),
            //     ),
            //   )
            : Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 3.w),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 1.h,
                        ),
                        Container(
                          height:  isTab(context)? MediaQuery.of(context).size.height / 1.6:  MediaQuery.of(context).size.height / 1.6,
                              child: Consumer<AttendenceProvider>(
                                builder: (context, provider, _) {
                                  return ListView.builder(
                                    padding: EdgeInsets.only(
                                        bottom: 100, left: 1, right: 1),
                                    physics: BouncingScrollPhysics(),
                                    itemCount: data.length,
                                    scrollDirection: Axis.vertical,
                                    itemBuilder: (ctx, index) {
                                      var studentDetailsList = data[index];
                                      // Guard: skip if student_details is not a valid Map
                                      if (studentDetailsList['student_details'] is! Map) {
                                        return SizedBox.shrink();
                                      }
                                      log(studentDetailsList.toString());
                                      Map map = {
                                        'student_class_attendance_id':
                                            studentDetailsList[
                                                    'student_class_attendance_id']
                                                .toString(),
                                        'status': studentDetailsList['status']
                                            .toString()
                                      };
                                      log("LENGTH _ ${presentStudentsList.length.toString()} / ${data.length.toString()}");
                                      if (presentStudentsList.length <
                                          data.length) {
                                        presentStudentsList.add(map);
                                        print('jiiiiiiiiiii');
                                        if (widget.status == 0) {
                                          provider.storeTotalValue();
                                        } else if (widget.status == 1) {
                                          provider.storePresentCount();
                                        } else {
                                          provider.storeAbsentCount();
                                        }
                                      }

                                      log('presentStudentsList $presentStudentsList');
                                      return Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 5),
                                        child: Container(
                                          // margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                          padding: EdgeInsets.symmetric(
                                              vertical: 0.5.h,
                                              horizontal: 0.5.h),
                                          decoration: BoxDecoration(
                                              boxShadow: [tBoxShadow],
                                              color: tWhite,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(8))),
                                          child: Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: Container(
                                                  width: isTab(context)
                                                      ? 120
                                                      : 15.w,
                                                  height: isTab(context)
                                                      ? 120
                                                      : 7.2.h,
                                                  child: CachedNetworkImage(
                                                    imageUrl: studentDetailsList[
                                                                'student_details']
                                                            ['profile_photo'] ??
                                                        '',
                                                    fit: BoxFit.fill,
                                                    progressIndicatorBuilder:
                                                        (context, url,
                                                                downloadProgress) =>
                                                            SpinKitThreeBounce(
                                                      size: 10,
                                                      color: tSecondaryColor,
                                                    ),
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Icon(Icons.person),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                width: 1.h,
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        studentDetailsList[
                                                                'student_details']
                                                            ['student_name'],
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 10.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Text(
                                                        "Roll No. : ${studentDetailsList['student_details']['rool_number']}",
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 6.sp
                                                                  : 9.5.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              ////////////////////////////////////////////////////////////////////
                                        // if (widget.isInClassDetails)
                                        //         studentDetailsList['status'] ==
                                        //                 3 //studentDetailsList['student_details']['status'] == 3
                                        //             ? Container(
                                        //                 child: Text(
                                        //                   'On leave',
                                        //                   style: GoogleFonts
                                        //                       .nunito(
                                        //                     color: tred,
                                        //                     fontSize: 10.sp,
                                        //                     fontWeight:
                                        //                         FontWeight.w700,
                                        //                   ),
                                        //                 ),
                                        //               )
                                        //             : 
                                                    
                                                   
                                                      
                                              //////////////////////////////////////////////////////////////
                                              //for attendance change
                                              if (true)
                                                GestureDetector(
                                                  onTap: () {
                                                    Map map = {
                                                      'student_class_attendance_id':
                                                          studentDetailsList[
                                                                  'student_class_attendance_id']
                                                              .toString(),
                                                      'status': STATUS_PRESENT
                                                          .toString()
                                                    };
                                                    var index = result
                                                        .indexWhere((element) =>
                                                            element["student_class_attendance_id"] ==
                                                            studentDetailsList[
                                                                    'student_class_attendance_id']
                                                                .toString());
                                                    final sd = studentDetailsList['student_details'];
                                                    if (sd is! Map || sd['status'] != 3) {
                                                      result.removeAt(index);
                                                      result.insert(index, map);
                                                      setState(() {});
                                                    } else {
                                                      showPresentConfirmationDialog(
                                                          index, map);
                                                    }
                                                  },
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                              
                                                                       vertical:
                                                                        0.4.h,
                                                                    horizontal:
                                                                        2.5.w),
                                                    decoration: BoxDecoration(
                                                      color: getStatusOfStudent(
                                                                  studentDetailsList[
                                                                          'student_class_attendance_id']
                                                                      .toString()) ==
                                                            STATUS_PRESENT.toString()
                                                          ? tPrimaryColor
                                                          : tWhite,
                                                      // !isPressed[index] ? tPrimaryColor : tWhite,
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  5)),
                                                      border: Border.all(
                                                        width: 2,
                                                        color: tPrimaryColor,
                                                      ),
                                                    ),
                                                    child: Text(
                                                      'P',
                                                      style: GoogleFonts.nunito(
                                                        color: getStatusOfStudent(
                                                                    studentDetailsList[
                                                                            'student_class_attendance_id']
                                                                        .toString()) ==
                                                                STATUS_PRESENT.toString()
                                                            ? tWhite
                                                            : tPrimaryColor,
                                                        fontSize: isTab(context)
                                                            ? 10.sp
                                                            : 15.sp,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              SizedBox(
                                                width: 3.w,
                                              ),
                                              if (true)
                                                (studentDetailsList['student_details'] is Map &&
                                                        studentDetailsList['student_details']['status'] == 3)
                                                    ? Container(
                                                        child: Text(
                                                        'On leave',
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tred,
                                                          fontSize: 10.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ))
                                                    : GestureDetector(
                                                        onTap: () {
                                                          Map map = {
                                                            'student_class_attendance_id':
                                                                studentDetailsList[
                                                                        'student_class_attendance_id']
                                                                    .toString(),
                                                            'status':
                                                                STATUS_ABSENT
                                                                    .toString()
                                                          };
                                                          int index = result.indexWhere((element) =>
                                                              element["student_class_attendance_id"]
                                                                  .toString() ==
                                                              studentDetailsList[
                                                                      'student_class_attendance_id']
                                                                  .toString());
                                                          result.removeAt(index);
                                                          result.insert(
                                                              index, map);
                                                          setState(() {});
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                   vertical:
                                                                        0.4.h,
                                                                    horizontal:
                                                                        2.5.w),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: getStatusOfStudent(
                                                                        studentDetailsList['student_class_attendance_id']
                                                                            .toString()) ==
                                                                    STATUS_ABSENT
                                                                        .toString()
                                                                ? Colors.red
                                                                : tWhite,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                              Radius.circular(
                                                                  5),
                                                            ),
                                                            border: Border.all(
                                                                width: 2,
                                                                color:
                                                                    Colors.red),
                                                          ),
                                                          child: Text(
                                                            "A",
                                                            style: GoogleFonts
                                                                .nunito(
                                                              color: getStatusOfStudent(
                                                                          studentDetailsList['student_class_attendance_id']
                                                                              .toString()) ==
                                                                      STATUS_ABSENT
                                                                          .toString()
                                                                  ? tWhite
                                                                  : Colors.red,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 10.sp
                                                                      : 15.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w800,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                              SizedBox(
                                                width: 2.w,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                  SizedBox(height: 2.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: SizedBox(
                      height: 6.h,
                      width: double.infinity,
                      child: Button2(
                        borderSide: BorderSide(color: tPrimaryColor),
                        color: tPrimaryColor,
                        textcolor: tWhite,
                        bottonText: 'Submit',
                        onTap: (startLoading, stopLoading, btnState) async {
                          startLoading();
                          var res = await HomeScreenAPI()
                              .submitStudentAttendence(context, result);
                          log(res.toString());
                          if (res != null && res['status'] == 'OK') {
                            stopLoading();
                            GlobalSnackBar.showSnackBar(
                                context, 'Attendance created successfully');
                            setState(() {
                              data = null;
                              dataNOK = null;
                              presentStudentsList.clear();
                              result.clear();
                              if (widget.isInClassDetails) {
                                getClassWiseData();
                              } else {
                                getStudentClassAttList();
                              }
                            });
                          } else {
                            stopLoading();
                            Estu.createAlert(
                                context, 'Oops', res.toString());
                          }
                        },
                      ),
                    ),
                  ),
                ]);
  }

  addLeavePresentData(index, map) {
    setState(() {
      presentStudentsList.removeAt(index);
      presentStudentsList.insert(index, map);
    });
    log('presentStudentsList $presentStudentsList');
  }

  showPresentConfirmationDialog(int index, Map data) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
              backgroundColor: tWhite,
          title: Text(
            'Are you sure this student is present today ?',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: tred),
                onPressed: () {
                  Estu.navigateBack(context);
                },
                child: Text(
                  'No',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    color: tWhite,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: tPrimaryColor),
                onPressed: () {
                  Estu.navigateBack(context);
                  addLeavePresentData(index, data);
                },
                child: Text(
                  'Yes',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    color: tWhite,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<dynamic> Bottomsheet(BuildContext context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
              backgroundColor: tWhite,
          content: GestureDetector(
            onTap: () {
              setState(() {});
            },
            child: Container(
              height: 28.h,
              width: 85.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Text(
                      "Are you sure this student is present today ?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.nunito(
                          fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: 4.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: isTab(context) ? 6.h : 6.h,
                          width: 20.w,
                          child: Button(
                              borderSide: BorderSide(
                                color: tred,
                              ),
                              color: tred,
                              textcolor: tWhite,
                              bottonText: 'No',
                              onTap:
                                  (startLoading, stopLoading, btnState) async {
                                Navigator.of(context).pop();
                              }),
                        ),
                        SizedBox(
                          width: isTab(context) ? 4 : 8.w,
                        ),
                        Container(
                          height: isTab(context) ? 6.h : 6.h,
                          width: 20.w,
                          child: Button(
                              borderSide: BorderSide(
                                color: tPrimaryColor,
                              ),
                              color: tPrimaryColor,
                              textcolor: tWhite,
                              bottonText: 'Yes',
                              onTap:
                                  (startLoading, stopLoading, btnState) async {
                                Navigator.of(context).pop();
                                // startLoading();
                              }),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
