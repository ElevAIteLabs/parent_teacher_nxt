// import 'dart:developer';

// ignore_for_file: unused_field, no_leading_underscores_for_local_identifiers, unused_local_variable, override_on_non_overriding_member

import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/attendence/components/attedence_profile.dart';
// import 'package:NXT_School_managment_teacher_parent/views/attendence/components/home.dart';
// import 'package:NXT_School_managment_teacher_parent/views/attendence/components/school.dart';
// import 'package:NXT_School_managment_teacher_parent/views/attendence/studentAttendenceList.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
// import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../api_services/userApi.dart';
import '../../constants/imageConstant.dart';
// import '../../constants/constants.dart';
// import '../../constants/imageConstant.dart';

class Attendence extends StatefulWidget {
  const Attendence({Key? key, this.studentDetails}) : super(key: key);
  final studentDetails;
  @override
  State<Attendence> createState() => _AttendenceState();
}

class _AttendenceState extends State<Attendence>
    with SingleTickerProviderStateMixin {
  bool isRejected = false;
  @override
  DateTime todayDate = (DateTime.now());
  DateTime? _selectedDay;
  DateTime? _focusedDay;
  _getHolidays(day) {
    return day == DateTime.utc(2021, 12, 02);
  }

  void _selectDate() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: todayDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != todayDate) {
      setState(() async {
        todayDate = picked;

        await prefs.setString('filterDate', todayDate.toString());

        print("Hereeeee>>>>>>>");
        await fetchAttendence();
      });
    }
  }

  var attendanceRes;
  var attendanceResNok;
  var attendance;
  fetchAttendence() async {
    print("student details");
    print(widget.studentDetails['student_id']);
    attendanceRes = await UserAPI().getAttendance(
      context,
      widget.studentDetails['student_id'].toString(),
    );
    if (attendanceRes['status'] == 'OK') {
      setState(() {
        attendance = attendanceRes['details'];
      });
    } else {
      setState(() {
        attendanceResNok = attendanceRes['status'];
        attendance = null;
      });
    }
  }

  var res;
  var busDetailsbyId;
  var busDetailsbyIdResNOK;
  var studentAttendenceDetails;
  var busCalenderbyId;
  var busCalenderbyIdResNOK;
  fetchStudentBusCalenderById() async {
    res = await UserAPI().getBusStudentCalender(
      context,
      widget.studentDetails['student_id'].toString(),
      widget.studentDetails['studentHasBuses']['bus_id'].toString(),
    );
    if (res != null && res['status'] == 'OK') {
      setState(() {
        studentAttendenceDetails = res['details'];

        print('busDetailsbyId....>>>>>>>>>');
      });
    } else {
      setState(() {
        busCalenderbyIdResNOK = res['status'];
        studentAttendenceDetails = null;
      });
    }
  }

  late TabController _tabController;

  getDateformat(date) {
    var formatter = DateFormat('dd MMMM yyyy').format(DateTime.parse(date));
    return formatter;
  }

  List<String> tabsList = [
    "school_attendance",
    "bus_attendance",
  ];
  int current = 0;
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    removeSharedPrefsValue();
    removeSharedPrefsValue1();
    // fetchStudentBusCalenderById();
    // fectVechileDetails();
    // TODO: implement initState
    super.initState();
  }

  Future<void> removeSharedPrefsValue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('filterDate');
    fetchAttendence();
  }

  Future<void> removeSharedPrefsValue1() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('filterDate');
    fetchStudentBusCalenderById();
  }

  Widget build(BuildContext context) {
    ParentProvider _data = Provider.of<ParentProvider>(context);
    return Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          backgroundColor: Colors.white,
          centerTitle: true,
          // leadingWidth: 25,
          elevation: 0,
          titleSpacing: 0,
          title: Text(
            "Attendance".tr,
            style: TextStyle(
                fontSize: isTab(context) ? 10.sp : 14.sp,
                color: tBlack,
                fontWeight: FontWeight.w600),
          ),

          leading: IconButton(
            onPressed: () {
              Estu.navigateBack(context);
            },
            icon: Container(
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  color: tPrimaryColor,
                  scale: 4,
                )),
          ),
        ),
        body: WillPopScope(
          onWillPop: () {
            return Estu.navigateBack(context);
            //Estu.forceNavigateTo(context, StudentsAttendenceList());
          },
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: isTab(context) ? 2.h : 1.h),
                Container(
                  // decoration:
                  //     BoxDecoration(color: tWhite, boxShadow: [tBoxShadow]),
                  child: Column(children: [
                    switchingDayWidget(context),
                  ]),
                ),
                // SizedBox(height: isTab(context) ? 2.h : 2.h),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                  child: DefaultTabController(
                    length: 2,
                    child: SizedBox(
                      child: Column(
                        children: <Widget>[
                          attendenceTabs(context),
                          SizedBox(height: isTab(context) ? 1.h : 1.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.w),
                            child: Card(
                              color: tWhite,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: tWhite,
                                    boxShadow: [tBoxShadow],
                                    borderRadius: BorderRadius.circular(8)),
                                child: Container(
                                  height: isTab(context) ? 75.h : 75.h,
                                  child: Column(
                                    children: [
                                      AttendenceProfile(
                                          studentDetails:
                                              widget.studentDetails),
                                      SizedBox(
                                          height: isTab(context) ? 2.h : 2.h),
                                      attendenceTabbar(context),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }

  Widget attendenceTabbar(BuildContext context) {
    return Expanded(
      child: TabBarView(
        children: <Widget>[
          new Tab(
            child: new
                //     School(
                //   studentDetails: widget.studentDetails,
                // ),
                Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTab(context) ? 10.w : 6.w,
              ),
              child: attendance == null
                  ? Container(
                      child: Center(
                        child: Text(
                          'Attendance data is not available',
                          style: TextStyle(
                               fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                            color: tPrimaryColor),
                        ),
                      ),
                    )
                  :
                  //  CircularProgressIndicator(color: tPrimaryColor,):
                  //  Text("attendanceResNok"):
                  ListView.builder(
                      itemCount: attendance.length,
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (BuildContext Context, int index) {
                        var attendancestu = attendance[index];

                        // var addressList = snapshot.data!.details[index];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // SizedBox(
                            //   width: student_status_left == 3
                            //       ? 15.w
                            //       : student_status_dropped == 4
                            //           ? 11.3.w
                            //           : 11.w,
                            // ),
                            Flexible(
                              flex: 2,
                              child: Column(
                                children: [
                                  // SizedBox(
                                  //   height: index == 0 ? 0.7.h : 0,
                                  // ),
                                  Container(
                                    height: isTab(context) ? 15 : 15,
                                    width: isTab(context) ? 15 : 15,
                                    decoration: BoxDecoration(
                                        color: tPrimaryColor,
                                        border: Border.all(
                                            color:
                                                Colors.green.withOpacity(0.9),
                                            width: 2),
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                  ),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: isTab(context) ? 3 : 3,
                                        height: isTab(context) ? 16.h : 16.h,
                                        color: tPrimaryColor,
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            // SizedBox(
                            //   width: isTab(context) ? 2.w : 2.w,
                            // ),
                            Flexible(
                              flex: 24,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  attendancestu['period'] == null
                                      ? Text(
                                          'Not available',
                                          style: TextStyle(
                                              color: tBlack,
                                              fontSize:
                                                  isTab(context) ? 9.sp : 12.sp,
                                              fontWeight: FontWeight.w600),
                                        )
                                      : attendancestu['period'] == 1
                                          ? Text(
                                              attendancestu['period']
                                                      .toString() +
                                                  'st Period',
                                              style: TextStyle(
                                                  color: tBlack,
                                                  fontSize: isTab(context)
                                                      ? 9.sp
                                                      : 12.sp,
                                                  fontWeight: FontWeight.w600),
                                            )
                                          : attendancestu['period'] == 2
                                              ? Text(
                                                  attendancestu['period']
                                                          .toString() +
                                                      'nd Period',
                                                  style: TextStyle(
                                                      color: tBlack,
                                                      fontSize: isTab(context)
                                                          ? 9.sp
                                                          : 12.sp,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                )
                                              : attendancestu['period'] == 3
                                                  ? Text(
                                                      attendancestu['period']
                                                              .toString() +
                                                          'rd Period',
                                                      style: TextStyle(
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                    )
                                                  : attendancestu['period'] == 4
                                                      ? Text(
                                                          attendancestu[
                                                                      'period']
                                                                  .toString() +
                                                              'rth Period',
                                                          style: TextStyle(
                                                              color: tBlack,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 9.sp
                                                                      : 12.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                        )
                                                      : attendancestu[
                                                                  'period'] >
                                                              4
                                                          ? Text(
                                                              attendancestu[
                                                                          'period']
                                                                      .toString() +
                                                                  'th Period',
                                                              style: TextStyle(
                                                                  color: tBlack,
                                                                  fontSize: isTab(
                                                                          context)
                                                                      ? 9.sp
                                                                      : 12.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600),
                                                            )
                                                          : Text(
                                                              attendancestu[
                                                                      'period']
                                                                  .toString(),
                                                              style: TextStyle(
                                                                  color: tBlack,
                                                                  fontSize: isTab(
                                                                          context)
                                                                      ? 9.sp
                                                                      : 12.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600),
                                                            ),
                                  SizedBox(
                                    height: isTab(context) ? 0.1.h : 0.1.h,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: 35.w,
                                        child: Text(
                                          "${attendancestu['subject']} by ${attendancestu['teacher']}",
                                          style: TextStyle(
                                              color: tGray,
                                              fontSize:
                                                  isTab(context) ? 7.sp : 10.sp,
                                              fontWeight: FontWeight.w500),
                                          maxLines: 2,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'status : '.tr,
                                            style: TextStyle(
                                                color: tGray,
                                                fontSize: isTab(context)
                                                    ? 8.sp
                                                    : 10.sp,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            getAttendance(
                                                    attendancestu['status'])
                                                .toString(),

                                            // isRejected ? "rejected".tr : "approved".tr ,
                                            style: TextStyle(
                                                color: isRejected
                                                    ? tPrimaryColor
                                                    : tredcolor,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 8.sp
                                                    : 9.sp),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }),
            ),
          ),
          // new Tab(
          //   child:Text('hello')
          //   //     //     Home(
          //   //     //   studentDetails: widget.studentDetails,
          //   //     // )
          //   //     studentAttendenceDetails == null
          //   //         ? busCalenderbyIdResNOK == 'NOK'
          //   //             ? Align(
          //   //                 child: Text('No data found'),
          //   //               )
          //   //             :
          //   //             Center(
          //   //                 child: Container(
          //   //                   height: 14.h,
          //   //                   child: SpinKitThreeBounce(
          //   //                     color: tPrimaryColor,
          //   //                     size: 30.0,
          //   //                   ),
          //   //                 ),
          //   //               )
          //   //         : new Padding(
          //   //             padding: EdgeInsets.symmetric(
          //   //                 horizontal: 3.w,
          //   //                 vertical: 3.h), //horizontal: 12 vertical :  7
          //   //             child: ListView.builder(
          //   //                 itemCount: 2,
          //   //                 shrinkWrap: true,
          //   //                 physics: ScrollPhysics(),
          //   //                 scrollDirection: Axis.vertical,
          //   //                 itemBuilder: (BuildContext Context, int index) {
          //   //                   // var addressList = snapshot.data!.details[index];
          //   //                   return Row(
          //   //                     crossAxisAlignment: CrossAxisAlignment.start,
          //   //                     children: [
          //   //                       Text(
          //   //                         // studentAttendenceDetails['student_status'] ==
          //   //                         student_status_picked == 1
          //   //                             ? 'Picked'
          //   //                             :
          //   //                             // : studentAttendenceDetails[
          //   //                             //             'student_status'] ==
          //   //                             student_status_reached == 1
          //   //                                 ? 'Reached'
          //   //                                 : 'Unavailable',
          //   //                         style: TextStyle(
          //   //                             color: tBlack,
          //   //                             fontSize: isTab(context) ? 9.sp : 12.sp,
          //   //                             fontWeight: FontWeight.w500),
          //   //                       ),
          //   //                       SizedBox(
          //   //                         width: student_status_picked == 1
          //   //                             ? 15.w
          //   //                             : student_status_reached == 2
          //   //                                 ? 11.3.w
          //   //                                 : 11.w,
          //   //                       ),
          //   //                       Column(
          //   //                         children: [
          //   //                           SizedBox(
          //   //                             height: index == 0 ? 0.7.h : 0,
          //   //                           ),
          //   //                           Container(
          //   //                             height: 15,
          //   //                             width: 15,
          //   //                             decoration: BoxDecoration(
          //   //                                 color: tPrimaryColor,
          //   //                                 border: Border.all(
          //   //                                     color: Colors.green
          //   //                                         .withOpacity(0.9),
          //   //                                     width: 2),
          //   //                                 borderRadius:
          //   //                                     BorderRadius.circular(40)),
          //   //                           ),
          //   //                           index == 3
          //   //                               ? Container()
          //   //                               : Row(
          //   //                                   mainAxisAlignment:
          //   //                                       MainAxisAlignment.center,
          //   //                                   children: [
          //   //                                     Container(
          //   //                                       width: 3,
          //   //                                       height: index == 0
          //   //                                           ? 16.h
          //   //                                           : index == 1
          //   //                                               ? 0.h
          //   //                                               : 0.h,
          //   //                                       color: tPrimaryColor,
          //   //                                     )
          //   //                                   ],
          //   //                                 )
          //   //                         ],
          //   //                       ),
          //   //                       SizedBox(
          //   //                         width: 7.w,
          //   //                       ),
          //   //                       Column(
          //   //                         crossAxisAlignment:
          //   //                             CrossAxisAlignment.start,
          //   //                         children: [
          //   //                           Text(
          //   //                             index == 0
          //   //                                 ? '08:00 AM'
          //   //                                 : index == 1
          //   //                                     ? '08:00 AM'
          //   //                                     : '08:00 PM',
          //   //                             style: TextStyle(
          //   //                                 color: tGray,
          //   //                                 fontSize:
          //   //                                     isTab(context) ? 9.sp : 12.sp,
          //   //                                 fontWeight: FontWeight.w500),
          //   //                           ),
          //   //                           SizedBox(
          //   //                             height: 0.5.h,
          //   //                           ),
          //   //                           Text(
          //   //                             studentAttendenceDetails[
          //   //                                         'student_picked_up_point'] ==
          //   //                                     student_status_picked
          //   //                                 ? studentAttendenceDetails[
          //   //                                         'student_picked_up_point']
          //   //                                     .toString()
          //   //                                 : student_status_reached == 2
          //   //                                     ? 'at School'
          //   //                                     : 'Ayyappa Society, Madhapur',
          //   //                             style: TextStyle(
          //   //                                 color: tGray,
          //   //                                 fontSize:
          //   //                                     isTab(context) ? 7.sp : 10.sp,
          //   //                                 fontWeight: FontWeight.w500),
          //   //                           )
          //   //                         ],
          //   //                       )
          //   //                     ],
          //   //                   );
          //   //                 }),
          //   //           ),
          // ),
          new Tab(
            child: new
                //     School(
                //   studentDetails: widget.studentDetails,
                // ),
                Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: isTab(context) ? 10.w : 6.w),
              child: studentAttendenceDetails == null
                  ? Container(
                      child: Center(
                        child: Text(
                          'Attendance data is not available',
                          style: TextStyle(
                               fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                            color: tPrimaryColor),
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (BuildContext context, int index) {
                        // var addressList = snapshot.data!.details[index];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              index == 0
                                  ? 'Picked'
                                  : index == 1
                                      ? 'Reached'
                                      : index == 2
                                          ? 'Left'
                                          : 'droped',
                              style: TextStyle(
                                  color: tBlack,
                                  fontSize: isTab(context) ? 9.sp : 12.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                                width: index == 0
                                    ? 15.w
                                    : index == 2
                                        ? 20.w
                                        : index == 1
                                            ? 11.w
                                            : 14.5.w),
                            Column(
                              children: [
                                // SizedBox(
                                //   height: index == 0 ? 0.7.h : 0,
                                // ),
                                Container(
                                  height: isTab(context) ? 15 : 15,
                                  width: isTab(context) ? 15 : 15,
                                  decoration: BoxDecoration(
                                      color: tPrimaryColor,
                                      border: Border.all(
                                          color: Colors.green.withOpacity(0.9),
                                          width: 2),
                                      borderRadius: BorderRadius.circular(40)),
                                ),
                                // index == 3
                                //     ? Container()
                                //     :
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 3,
                                      height: index == 3 ? 0 : 12.h,
                                      // index == 0
                                      //     ? 12.h
                                      //     : index == 1
                                      //         ? 0.h
                                      //         : 0.h,
                                      color: tPrimaryColor,
                                    )
                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              width: isTab(context) ? 7.w : 7.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  index == 0
                                      ? studentAttendenceDetails[
                                              'pickup_point_time'] ??
                                          ""
                                      : index == 1
                                          ? studentAttendenceDetails[
                                                  'school_reached_time'] ??
                                              ""
                                          : index == 2
                                              ? studentAttendenceDetails[
                                                      'school_left_time'] ??
                                                  ""
                                              : studentAttendenceDetails[
                                                      'home_reached_time'] ??
                                                  "",
                                  // student_status_left == 3
                                  //     ? '08:00 AM'
                                  //     : student_status_dropped == 4
                                  //         ? '08:00 AM'
                                  //         : '08:00 PM',
                                  style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 9.sp : 12.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  height: isTab(context) ? 0.5.h : 0.5.h,
                                ),
                                Text(
                                  index == 0
                                      ? studentAttendenceDetails[
                                              'student_picked_up_point'] ??
                                          ""
                                      : index == 1
                                          ? studentAttendenceDetails[
                                                  'student_reached_school'] ??
                                              ""
                                          : index == 2
                                              ? studentAttendenceDetails[
                                                      'student_reached_school'] ??
                                                  ""
                                              : studentAttendenceDetails[
                                                      'student_reached_home_address'] ??
                                                  "",
                                  style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 7.sp : 10.sp,
                                      fontWeight: FontWeight.w500),
                                )
                              ],
                            )
                          ],
                        );
                      }),
            ),
          ),
        ],
      ),
    );
  }

  Container attendenceTabs(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: tWhite, boxShadow: [tBoxShadow]),
      child: TabBar(
        indicatorColor: tPrimaryColor,
        // indicatorPadding:
        //     EdgeInsets.only(top: 36, bottom: 9),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: tPrimaryColor,
        ),
        unselectedLabelStyle: GoogleFonts.nunito(
            color: tPrimaryColor,
            fontSize: isTab(context) ? 8.sp : 12.sp,
            fontWeight: FontWeight.w700),
        labelStyle: GoogleFonts.nunito(
            color: tWhite,
            fontSize: isTab(context) ? 8.sp : 12.sp,
            fontWeight: FontWeight.w700),
        // indicatorWeight: 1.5.h,
        labelColor: tWhite,
        unselectedLabelColor: tPrimaryColor,
        onTap: (val) async {
          if (val == 1) {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            setState(() {
              print(prefs.getString('filterDate'));
              fetchStudentBusCalenderById();
              prefs.getString('filterDate');
            });
          }
        },
        tabs: <Widget>[
          Center(
            child: Tab(
              text: "school_attendance".tr,
            ),
          ),
          Center(
            child: Tab(
              text: "bus_attendance".tr,
            ),
          )
        ],
      ),
    );
  }

  Widget switchingDayWidget(BuildContext context) {
    return InkWell(
      onTap: () async {
        final SharedPreferences prefs = await SharedPreferences.getInstance();

        _selectedDay = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1950),
          lastDate: DateTime.now(),
        );

        print('dateee');
        print(_selectedDay);
        await prefs.setString('filterDate', _selectedDay.toString());

        setState(() {
          print("Hereeeee?????????>....>");
        });
        await fetchAttendence();
        await fetchStudentBusCalenderById();
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 2.w),
        decoration: BoxDecoration(
          boxShadow: [tBoxShadow],
          color: tWhite,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: tPrimaryColor),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Container(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.keyboard_arrow_left,
                          color: tPrimaryColor,
                          size: isTab(context) ? 3.h : 25))),
              Container(
                // height: 5.h,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        // Text(
                        //   // "28th March 2023",
                        //   "today".tr,
                        //   style: TextStyle(
                        //       color: tBlack,
                        //       fontSize: isTab(context) ? 8.sp : 10.sp,
                        //       fontWeight: FontWeight.w600),
                        // ),
                        Text(
                          // "28th March 2023",
                          _selectedDay == null
                              ? getDateformat(DateTime.now().toString())
                                  .toString()
                              : getDateformat(_selectedDay.toString()),
                          style: TextStyle(
                              color: tPrimaryColor,
                              fontSize: isTab(context) ? 10.sp : 14.sp,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: tPrimaryColor),
                    borderRadius: BorderRadius.circular(4)),
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.keyboard_arrow_right,
                      color: tPrimaryColor, size: isTab(context) ? 40 : 25),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

getAttendance(int status) {
  switch (status) {
    case STATUS_ABSENT:
      return 'Absent';
    case STATUS_PRESENT:
      return 'Present';
    case STATUS_PENDING:
      return 'Not Update';

    default:
      return 'Absent';
  }
}
