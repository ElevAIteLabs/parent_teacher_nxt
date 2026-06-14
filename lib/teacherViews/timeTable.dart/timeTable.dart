// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/attendenceProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/homeProvider.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/attendence/attendence.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/bottomNavigation.dart/bottomNavigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/userApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import '../../responsive.dart';
import '../live_attandance/live_attandance.dart';

class timetable extends StatefulWidget {
  timetable(
      {Key? key,
      this.teacherData,
      required this.isInClassDetails,
      this.isFromeBottomNavigationteacher})
      : super(key: key);
  final teacherData;
  final isFromeBottomNavigationteacher;
  final bool isInClassDetails;

  @override
  State<timetable> createState() => _timetableState();
}

class _timetableState extends State<timetable> {
  List<String> classes = ['8', '9', '6', '5', '3'];
  List<String> roomno = [
    'Room no 303',
    'Room no 304',
    'Room no 405',
    'Room no 205',
    'Room no 105'
  ];
  List colors = [torange, tblue, tPrimaryColor, tpink, tbrown];
  List timetable = [];

  var resNOk;
  bool isLoading = false;
  fetchTimetable(date) async {
    timetable.clear();
    setState(() {
      isLoading = true;
    });
    Map<String, String> params = {'date': date};
    var response;
    if (widget.isInClassDetails) {
      response = await UserAPI().getClassWiseTimeTable(context, params);
      print('this res>>>>>>>>>>>>>$response');
    } else {
      response = await UserAPI().getTimeTable(context, params);
      print('this RESSSSS>>>>>>>>>>>>>$response');
    }
    if (response != null && response['status'] == 'OK') {
      setState(() {
        isLoading = false;
        timetable = response['details'];
        log('time table >>>' + timetable.toString());
      });
    } else {
      setState(() {
        isLoading = false;
        resNOk = response['status'];
      });
    }
  }

  int selectedIndex = 0;

  @override
  void initState() {
    fetchTimetable(DateTime.now().toString());
    super.initState();
  }

  DateTime intialDate = DateTime.utc(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 7);

  @override
  void dispose() {
    super.dispose();
  }

  DateTime pickDate = DateTime.now();
  dispayDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: tPrimaryColor, // Header background color
            colorScheme:
                ColorScheme.light(primary: tPrimaryColor), // Header text color
            buttonTheme: ButtonThemeData(
                textTheme: ButtonTextTheme.primary), // Button text color
            dialogBackgroundColor:
                Colors.white, // Background color of the calendar
          ),
          child: child!,
        );
      },
      initialDate: pickDate,
      firstDate: DateTime.utc(2023),
      lastDate: DateTime.now().add(Duration(days: 365)),
      confirmText: 'Ok',
      cancelText: 'Cancel',
    );
    if (pickedDate != null) {
      fetchTimetable(pickedDate.toString());
      setState(() {
        pickDate = pickedDate;
      });
      log(pickedDate.toString());
    }
  }

  getTodayOrNot(DateTime date) {
    if (date.day == DateTime.now().day) {
      return 'Today';
    } else if (date.day < DateTime.now().day) {
      return 'Yesterday';
    } else if (date.day > DateTime.now().day) {
      return 'Tomorrow';
    } else {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    // double _pageHeight = MediaQuery.of(context).size.height;
    // double _pageWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        backgroundColor: tWhite,
        leading: widget.isFromeBottomNavigationteacher == 'yes'
            ? Container()
            : GestureDetector(
                onTap: () {
                  Estu.navigateTo(
                      context,
                      BottomNavigation(
                        tabIndexId: 0,
                      ));
                },
                child: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                      Images.ARROWLEFT,
                      color: tPrimaryColor,
                      scale: 4,
                    )),
              ),
        title: Text(
          'time_table'.tr,
          style: GoogleFonts.nunito(
            color: tBlack,
            fontSize: isTab(context) ? 12.sp : 15.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        // mainAxisAlignment: !isLoading && timetable.isEmpty ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          // Text(
          //         ' ${Estu().formatDate(pickDate)}',
          //         style: TextStyle(
          //           fontSize: 13.sp,
          //           fontWeight: FontWeight.w700,
          //         ),
          //       ),
          SizedBox(height: 10),
          Flexible(
            flex: 1,
            child: Container(
              height: isTab(context) ? 60 : 40,
              decoration: BoxDecoration(
                color: tWhite,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x19000000),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                    spreadRadius: 0,
                  )
                ],
              ),
              padding: EdgeInsets.only(left: 15, right: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${getTodayOrNot(pickDate)}, ${Estu().formatDate(pickDate)}',
                    style: TextStyle(
                      fontSize: isTab(context) ? 10.sp : 13.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    child: SizedBox(
                      child: IconButton(
                        onPressed: () {
                          dispayDatePicker();
                        },
                        icon: Image.asset(
                          Images.CALENDAR,
                          color: tPrimaryColor,
                          height: isTab(context) ? 50 : 30,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Flexible(
            flex: 9,
            child: isLoading
                ? ListView.builder(
                    itemCount: 3,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 16.0),
                          width: double.infinity,
                          height: 10.h,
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
                // Center(
                //     child: SpinKitThreeBounce(
                //       color: tPrimaryColor,
                //       size: 30,
                //     ),
                //   )
                : timetable.isEmpty
                    ? Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )
                    : ClassTimetable(
                        pickdate: pickDate,
                        teacherDetails: timetable,
                        colors: colors,
                        classes: classes,
                        roomno: roomno,
                      ),
          ),
        ],
      ),
    );
  }
}

class ClassTimetable extends StatefulWidget {
  const ClassTimetable(
      {key,
      this.colors,
      this.classes,
      this.roomno,
      this.pickdate,
      this.teacherDetails});
  final colors;
  final classes;
  final roomno;
  final pickdate;
  final teacherDetails;
  @override
  State<ClassTimetable> createState() => _ClassTimetableState();
}

class _ClassTimetableState extends State<ClassTimetable> {
  @override
  Widget build(BuildContext context) {
    final attendenceProvider = Provider.of<AttendenceProvider>(context);
    final homeProvider = Provider.of<HomeProvider>(context);
    return widget.teacherDetails == null
        ? ListView.builder(
            itemCount: 3,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  width: double.infinity,
                  height: 10.h,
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
        // Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: widget.teacherDetails.length,
            scrollDirection: Axis.vertical,
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
              var timetabledata = widget.teacherDetails[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 15, vertical: 0.5.h),
                child: Container(
                  padding: EdgeInsets.only(left: isTab(context) ? 15.6 : 5.5),
                  decoration: BoxDecoration(
                    color: widget.colors[index % widget.colors.length],
                    borderRadius: BorderRadiusDirectional.only(
                        bottomStart: Radius.circular(6),
                        topStart: Radius.circular(6),
                        topEnd: Radius.circular(6),
                        bottomEnd: Radius.circular(6)),
                  ),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.3.h),
                    decoration: BoxDecoration(
                      color: tWhite,
                      borderRadius: BorderRadiusDirectional.only(
                          topEnd: Radius.circular(6),
                          bottomEnd: Radius.circular(6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //        Text(
                        //  widget.pickdate.toString()    ,
                        //           style: TextStyle(
                        //               color: tBlack,
                        //               fontSize: isTab(context) ? 10.sp : 13.sp,
                        //               fontWeight: FontWeight.w600),
                        //         ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              child: Expanded(
                                child: Text(
                                  timetabledata['class']['title'].toString(),
                                  style: TextStyle(
                                      color: tBlack,
                                      fontSize: isTab(context) ? 11.sp : 13.sp,
                                      fontWeight: FontWeight.w600),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
//                             Container(
//                               height: isTab(context) ? 55 : 30,
//                               width: isTab(context) ? 35.w : 40.w,
//                               child: Button(
//                                 borderSide: BorderSide(
//                                   color: tPrimaryColor,
//                                 ),
//                                 color: tPrimaryColor,
//                                 textcolor: tWhite,
//                                 bottonText: 'Mark Attendance',
//                                 onTap: (startLoading, stopLoading,
//                                     btnState) async {
//                                   startLoading();
//                                   var res = await HomeScreenAPI().getStartClass(
//                                       context,
//                                       {},
//                                       timetabledata['subject_timetable_id']
//                                           .toString());
//                                   if (res != null && res['status'] == 'OK') {
//                                     attendenceProvider.getClassFromAndToTime(
//                                         timetabledata['time_from'],
//                                         timetabledata['time_to'],
//                                         false);
//                                     stopLoading();
//                                     log(homeProvider.enabledClassDetails
//                                         .toString());
//
//                                     if (homeProvider.enabledClassDetails ==
//                                         false) {
//                                       log('''
// PassingData to Attendance ----
// nextClassDetails ${timetabledata}
// isInClassDetails - ${homeProvider.enabledClassDetails}
// isFromNextClass - ${timetabledata}
// fromwhere -  'TimeTable'
// subject -'${timetabledata['time_from']} to ${timetabledata['time_to']}
// time - ${timetabledata['subject']['subject_name']}
// subject_title_table_id: ${timetabledata['subject_timetable_id'].toString()},
//
// ''');
//                                       Estu.forceNavigateTo(
//                                         context,
//                                         AttendancePage(
//                                           date: widget.pickdate,
//                                           nextClassDetails: timetabledata,
//                                           isInClassDetails:
//                                               homeProvider.enabledClassDetails,
//                                           isFromNextClass: false,
//                                           fromwhere: 'TimeTable',
//                                           subject:
//                                               '${timetabledata['time_from']} to ${timetabledata['time_to']}',
//                                           time: timetabledata['subject']
//                                                   ['subject_name']
//                                               .toString(),
//                                           classID: timetabledata['class_id'],
//                                           sub: timetabledata['subject']
//                                                   ['subject_id']
//                                               .toString(),
//                                           subject_title_table_id: timetabledata[
//                                                   'subject_timetable_id']
//                                               .toString(),
//                                           sectionID: timetabledata['section_id']
//                                               .toString(),
//                                         ),
//                                       );
//                                     } else {
//                                       log("message1 fromwhere: 'TimeTable'");
//                                       log("message2 ${timetabledata['time_from']} to ${timetabledata['time_to']}");
//                                       log("message3 ${timetabledata['subject']['subject_name'].toString()}");
//                                       log('''
// PassingData to Attendance ----
// nextClassDetails ${timetabledata}
// isInClassDetails - ${homeProvider.enabledClassDetails}
// isFromNextClass - ${timetabledata}
// fromwhere -  'TimeTable'
// subject -'${timetabledata['time_from']} to ${timetabledata['time_to']}
// time - ${timetabledata['subject']['subject_name']}
// sub: ${timetabledata['subject']['subject_id'].toString()}
// subject_title_table_id: ${timetabledata['subject_timetable_id'].toString()},
//
// ''');
//                                       Estu.forceNavigateTo(
//                                         context,
//                                         AttendancePage(
//                                           date: widget.pickdate,
//                                           nextClassDetails: timetabledata,
//                                           isInClassDetails:
//                                               homeProvider.enabledClassDetails,
//                                           isFromNextClass: false,
//                                           fromwhere: 'TimeTable',
//                                           subject:
//                                               '${timetabledata['time_from']} to ${timetabledata['time_to']}',
//                                           time: timetabledata['subject']
//                                                   ['subject_name']
//                                               .toString(),
//                                           sub: timetabledata['subject']
//                                                   ['subject_id']
//                                               .toString(),
//                                           classID: timetabledata['class_id'],
//                                           subject_title_table_id: timetabledata[
//                                                   'subject_timetable_id']
//                                               .toString(),
//                                           sectionID: timetabledata['section_id']
//                                               .toString(),
//                                         ),
//                                       );
//                                     }
//                                   } else {
//                                     stopLoading();
//                                     Estu.createAlert(context, 'Oopss..!',
//                                         res['error'].toString());
//                                   }
//                                 },
//                               ),
//                             ),
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.nunito(
                                color: Colors.black, fontSize: 16),
                            children: [
                              TextSpan(
                                text: '',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontWeight: FontWeight.w700,
                                    fontSize: isTab(context) ? 12.sp : 13.sp),
                              ),
                              // WidgetSpan(
                              //   child: Transform.translate(
                              //     offset: const Offset(0.0, -7.0),
                              //     child: Text(
                              //       'th',
                              //       style: GoogleFonts.nunito(
                              //           color: tBlack,
                              //           fontWeight: FontWeight.w700,
                              //           fontSize:
                              //               isTab(context) ? 7.sp : 10.sp),
                              //     ),
                              //   ),
                              // ),
                              // TextSpan(
                              //   text: ' Class',
                              //   style: GoogleFonts.nunito(
                              //       color: tBlack,
                              //       fontWeight: FontWeight.w700,
                              //       fontSize: isTab(context) ? 10.sp : 13.sp),
                              // ),
                              // ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Class : " +
                                  timetabledata['class_room']
                                          ['class_room_title']
                                      .toString(),
                              // widget.roomno[index],
                              style: GoogleFonts.nunito(
                                  color: tgreen,
                                  fontSize: isTab(context) ? 10.sp : 11.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                            Spacer(),
                            Text(
                              'Period :  ${timetabledata['period']}',
                              style: TextStyle(
                                  color: tgreen,
                                  fontSize: isTab(context) ? 10.sp : 10.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 0.8.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Image.asset(
                            //   Images.VECTOR,
                            //   scale: 3.5,
                            // ),

                            Text(
                              '${timetabledata['time_from']} to ',
                              // Estu.timeFormate(timetabledata['time_from']),
                              // DateFormat.jm().format((timetabledata['class']['created_on']
                              //       )).toString(),
                              style: TextStyle(
                                  color: tGray,
                                  fontSize: isTab(context) ? 10.sp : 10.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            Text(
                              timetabledata['time_to'],
                              // Estu.timeFormate(timetabledata['time_from']),
                              // DateFormat.jm().format((timetabledata['class']['created_on']
                              //       )).toString(),
                              style: TextStyle(
                                  color: tGray,
                                  fontSize: isTab(context) ? 10.sp : 10.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            Spacer(),
                            Text(
                              timetabledata['subject']['subject_name']
                                  .toString(),
                              style: GoogleFonts.nunito(
                                  color: tBlack,
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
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
