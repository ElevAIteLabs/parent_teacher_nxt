// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, prefer_if_null_operators, use_build_context_synchronously

import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
// import 'package:NXT_School_managment_teacher_parent/models/teacherModels/ClassAttendencelistModel.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/attendenceProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/classProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/homeProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/attendence/TotalStudentsPage.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/attendence/classAndSectionList.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/live_attandance/demo.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/selectStudent/components/searchBarStudent.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/imageConstant.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';
import '../live_attandance/live_attandance.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({
    Key? key,
    this.nextClassDetails,
    required this.isFromNextClass,
    required this.isInClassDetails,
    required this.subject,
    required this.time,
    this.subjectName,
    this.sub,
    required this.fromwhere,
    this.classID,
    this.subject_title_table_id,
    this.sectionID,
    this.date,
  }) : super(key: key);
  final nextClassDetails;
  final bool isFromNextClass;
  final bool isInClassDetails;
  final subject;
  final time;
  final fromwhere;
  final subjectName;
  final sub;
  final classID;
  final subject_title_table_id;
  final sectionID;
  final date;
  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  // late Future<ClassAttendenceListModel> classAttendenceApi;
  // isInClassDetails: homeProvider.enabledClassDetails,
  // isFromNextClass: false,
  // fromwhere: "Home",
  // sub: subjectList[selectedSubjectIndex]['subject_id'].toString(),
  // subjectName: subjectList[selectedSubjectIndex]['subject_name'].toString(),
  // time: widget.time,
  // subject: widget.subject,
  // subject_title_table_id: widget.subject_title_table_id,
  // classID: widget.classID,

  var selected_subject_name;
  var selected_subject_id;
  var selcted_subject_time_table_id;
  var selected_class_id;
  var selected_section_id;
  var selected_attendance_date = DateTime.now();
  getNextClass() async {
    if (widget.classID == null || widget.sectionID == null) return;
    var param = {
      "class_id": widget.classID.toString(),
      "section_id": widget.sectionID.toString(),
      "date":
          '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
      "subject_id": widget.sub == null ? "" : widget.sub.toString(),
    };
    var res = await HomeScreenAPI().getStartClass(context, param, null);
    if (res != null && res['status'] == 'OK') {
      log(res.toString());
    } else {
      log(res.toString());
    }
  }

  late Future<void> _loadData;
  bool reloadStudentsList = false;
  late Function reloadCallback;

  Future<void> _reloadData() async {
    await getSubjectListBySubId();
    await getNextClass();
    initializeSharedPreferences();
    // Add any other necessary functions to reload data here.
  }

  @override
  void initState() {
    super.initState();
    _loadData = _reloadData();
    // getSubjectListBySubId();
    // getNextClass();

    // log('''PassingData to Attendance ----  init --- isInClassDetails - ${widget.isInClassDetails} isFromNextClass - ${widget.isFromNextClass} fromwhere -  ${widget.fromwhere} subject -  ${widget.subject} sub -  ${widget.sub} subjectName -  ${widget.subjectName} time -  ${widget.time} classId -  ${widget.classID}''');
    // selcted_subject_time_table_id = widget.subject_title_table_id == null
    //     ? ""
    //     : widget.subject_title_table_id;
    // // selected_class_id = widget.classID;
    // selected_subject_id = widget.sub == null ? "" : widget.sub;

    // log("1");
    // classDetailsProvider =
    //     Provider.of<ClassDetailsProvider>(context, listen: false);
    // log("2");
    // log("${classDetailsProvider.className.toString()}");
    // log("${classDetailsProvider.classId.toString()}");
    // selected_section_id = widget.sectionID.toString();
    // selected_class_id = widget.classID.toString();
    // log(widget.isInClassDetails.toString());
    // if (widget.isInClassDetails) {
    //   log("3");

    //   log('cwftydvquycbeucewoi');
    //   getSubjectListBySubId();

    //   log("4");

    //   log(widget.nextClassDetails.toString());
    // } else {
    //   log("5");

    //   log('details');
    //   if (widget.isFromNextClass) {
    //     className = widget.nextClassDetails['class']['title'];
    //     sectionName = widget.nextClassDetails['section']['section_name'];
    //     timeFrom = widget.nextClassDetails['time_from'];
    //     timeTo = widget.nextClassDetails['time_to'];
    //     log("6");

    //     getAttendenceDetails(
    //       subTimeTable: widget.nextClassDetails['subject_timetable_id'],
    //       classId: '',
    //       secId: '',
    //       search: '',
    //       status: tabIndex,
    //     );
    //     log("7");
    //   } else {
    //     log("8");
    //     // fetchTeacherClassSection();
    //   }
    //   log("9");
    // }
    // selected_attendance_date =
    //     widget.date == null ? attendanceDate : widget.date;

    /////////////////
    // initializeSharedPreferences();
  }

  bool isChecked = false;

  var status;
  var selectedIndex;
  var selected;

  int current = 0;
  var select;

  var selectstudent;

  String? selectedValue;

  var studentDetails;
  var resNOK;

  AttendenceProvider attendenceProvider = AttendenceProvider();
  ClassDetailsProvider classDetailsProvider = ClassDetailsProvider();
  ////////////////////////////////
  late SharedPreferences prefs;

//
  Future<void> initializeSharedPreferences() async {
    prefs = await SharedPreferences.getInstance();
  } //

  List subjectList = [];
  bool isgettingSubjects = false;
  int selectedSubjectIndex = 0;
  var data;
  var dataNOK;
  var subject;
  var subn;
  getSubjectListBySubId() async {
    setState(() {
      isgettingSubjects = true;
    });
    try {
      var res = await UserAPI().getSubjectsListBySecId(context);
      log('subject id res >>  $res');
      if (res['status'] == 'OK') {
        subjectList = res['details'];
        subject =
            widget.sub == null ? subjectList[0]['subject_id'] : widget.sub;
        subn = widget.subjectName == null
            ? subjectList[0]['subject_name']
            : widget.subjectName;
        selected_subject_id =
            widget.sub == null ? subjectList[0]['subject_id'] : widget.sub;
        selcted_subject_time_table_id = widget.subject_title_table_id == null
            ? subjectList[0]['subject_id']
            : widget.subject_title_table_id;
        log("PassingData to Attendance --  Adding Subject Id ${selected_subject_id.toString()}");
        var response = await HomeScreenAPI().getClassWiseAttendance(
          context,
          '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
          '',
          status == 0 || status == null ? '' : '$status',
          classDetailsProvider.classId,
          classDetailsProvider.sectionId,
          subject.toString(),
        );
        if (response != null && response['status'] == "OK") {
          setState(() {
            data = response["details"];
            log(response['details'].toString());
          });
        } else if (response != null) {
          setState(() {
            dataNOK = response["status"];
            log(response.toString());
          });
        }

        setState(() {
          isgettingSubjects = false;
        });
      }
    } catch (e) {
      setState(() {
        isgettingSubjects = false;
      });
    }
  }

  bool isClassTimeGetting = false;
  var nullData;
  getAttendenceDetails({subTimeTable, search, status, classId, secId}) async {
    var res = HomeScreenAPI().getStudentClassAttendenceListModel(
      context,
      subTimeTable.toString(),
      search.toString(),
      status == 0 ? '' : '$status',
      classId.toString(),
      secId.toString(),
    );

    log("classAttendenceApi > ${res.toString()}");
  }

  DateTime attendanceDate = DateTime.now();
  getClassWiseAttendanceList({
    required String date,
    required String search,
    required int status,
    required String classId,
    required String secId,
    required String subjectId,
  }) async {
    var res = await HomeScreenAPI().getClassWiseAttendance(
      context,
      date,
      search,
      status == 0 ? '' : '$status',
      classId,
      secId,
      subjectId,
    );

    if (res == null) {
      // Handle the case where the API call returns null
      print("API call returned null");
      setState(() {
        nullData = "NOK";
      });
      return;
    }

    if (res['status'] != 'OK') {
      // Handle cases where the response status is not OK
      print("Error: ${res['status']}");
      return;
    }

    if (res['details'] == null || res['details'].isEmpty) {
      // Handle the case where 'details' is null or empty
      print("Details list is null or empty");
      setState(() {
        nullData = "NOK";
      });
      return;
    }

    // Process the details as expected
    // Your code for handling the 'details' goes here
    print("Class-wise attendance details: ${res['details']}");
  }

  List<String> teacherClass = [];
  List<String> teacherClassId = [];
  List<String> teacherSection = [];
  List<String> teacherSectionID = [];
  List<String> teacherId = [];
  var classSectionDetails;
  bool isGettingClassDetails = false;
  bool isCalssDetailsError = false;
  // fetchTeacherClassSection() async {
  //   final classDetailsProvider = Provider.of<ClassDetailsProvider>(context, listen: false);
  //   setState(() {
  //     isGettingClassDetails = true;
  //   });

  //   var res = await HomeScreenAPI().getTeacherClassSection(context);
  //   if (res != null && res['status'] == 'OK') {
  //     filterClassId = "${res['details'][0]['class_id']}";
  //     filterSectionId = '${res['details'][0]['section_id']}';
  //     log("SSSSSSS ${classDetailsProvider.sectionId}");
  //     selected_section_id = classDetailsProvider.sectionId == "" ? '${res['details'][0]['section_id']}' : classDetailsProvider.sectionId.toString();
  //     selected_class_id = classDetailsProvider.classId == "" ? '${res['details'][0]['class_id']}' : classDetailsProvider.classId.toString();

  //     className = '${res['details'][0]['class']}';
  //     sectionName = '${res['details'][0]['section']}';
  //     timeFrom = '${res['details'][0]['time_from']}';
  //     timeTo = '${res['details'][0]['time_to']}';
  //     getAttendenceDetails(
  //       subTimeTable: '',
  //       classId: filterClassId,
  //       secId: filterSectionId,
  //       search: '',
  //       status: tabIndex,
  //     );
  //     setState(() {
  //       isGettingClassDetails = false;
  //     });
  //     log("res Pass > ${res.toString()}");
  //   } else {
  //     log("res Fail > ${res.toString()}");

  //     setState(() {
  //       isCalssDetailsError = true;
  //       isGettingClassDetails = false;
  //     });
  //   }
  // }

  @override
  void dispose() {
    super.dispose();
  }

  getClassAttendenceDetails(
      clsName, secName, sectionId, classsId, fromTime, toTime) {
    Estu.navigateBack(context);
    classDetailsProvider.classId = classsId;
    classDetailsProvider.sectionId = sectionId;
    setState(() {
      className = clsName;
      sectionName = secName;
      filterClassId = classsId;
      filterSectionId = sectionId;
      timeFrom = fromTime;
      timeTo = toTime;
    });
    getSubjectListBySubId();
  }

  getSearchDetails(value) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (filterClassId == '') {
      getAttendenceDetails(
        subTimeTable: widget.nextClassDetails['subject_timetable_id'],
        classId: '',
        secId: '',
        search: value,
        status: tabIndex,
      );
    } else {
      getAttendenceDetails(
        subTimeTable: '',
        classId: filterClassId,
        secId: filterSectionId,
        search: value,
        status: tabIndex,
      );
    }
    setState(() {});
  }

  String className = '';
  String sectionName = '';
  String timeFrom = '';
  String timeTo = '';
  String filterClassId = '';
  String filterSectionId = '';

  int tabIndex = 0;

  dispayDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
        context: context,
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: tPrimaryColor,
                onPrimary: tWhite,
                onSurface: tPrimaryColor,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: tPrimaryColor,
                ),
              ),
            ),
            child: child!,
          );
        },
        initialDate: attendanceDate,
        firstDate: DateTime.utc(2023),
        lastDate: DateTime.now(),
        confirmText: 'Ok',
        cancelText: 'Cancel',
        initialEntryMode: DatePickerEntryMode.calendarOnly);
    if (pickedDate != null) {
      setState(() {
        attendanceDate = pickedDate;
        selected_attendance_date = pickedDate;
      });
      getSubjectListBySubId();
      setState(() {});
      // getDairyDetails();
      log(pickedDate.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    // final attendenceProvider = Provider.of<AttendenceProvider>(context);
    final classDetailsProvider =
        Provider.of<ClassDetailsProvider>(context, listen: false);

    return Scaffold(
        backgroundColor: tBackgraundColor,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          bottomOpacity: 0.2,
          leading: GestureDetector(
            onTap: () {
              Estu.forceNavigateTo(
                  context,
                  BottomNavigation(
                    tabIndexId: 0,
                  ));
              // Estu.navigateBack(context, timetable( ));

              // Navigator.pop(context);
            },
            child: Container(
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  scale: 4,
                  color: tPrimaryColor,
                
                )),
          ),
          title: GestureDetector(
            onTap: (){
            // Estu.navigateTo(context,  FaceDetectorView(
            //         subjecttimetableId: widget.subject_title_table_id,
            //             sectionId: widget.sectionID.toString(),
            //             date: selected_attendance_date,
            // ));
            },
            child: Text(
              // '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
              'Attendance',
              style: GoogleFonts.nunito(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 15.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          centerTitle: true,
          actions: [
            widget.isInClassDetails
                ? IconButton(
                    onPressed: () {
                      dispayDatePicker();
                    },
                    icon: Icon(
                      Icons.date_range,
                      color: tPrimaryColor,
                    ))
                : SizedBox()
          ],
        ),
        body: WillPopScope(
          onWillPop: () {
            return Estu.forceNavigateTo(
                context,
                BottomNavigation(
                  tabIndexId: 0,
                ));
          },
          child:
              //  isGettingClassDetails || isgettingSubjects
              //     ? SpinKitThreeBounce(
              //         color: tPrimaryColor,
              //         size: 30,
              //       )
              //     : isCalssDetailsError && subjectList.isEmpty
              //         ? Center(
              //             child: Text('No Data Found'),
              //           )
              //         :
              SingleChildScrollView(
            child: Column(
              children: [
                !widget.isInClassDetails ? SizedBox() : SizedBox(height: 10),
                !widget.isInClassDetails
                    ? SizedBox()
                    : Container(
                        height: isTab(context) ? 60 : 40,
                        width: double.infinity,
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
                        child: InkWell(
                          onTap: () {
                            if ((subn != null && subn.isNotEmpty) ||
                                (widget.subjectName != null &&
                                    widget.subjectName!.isNotEmpty)) {
                              showSubjectSelection();
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('No subjects found.'),
                                ),
                              );
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                subn != null && subn.isNotEmpty
                                    ? subn
                                    : widget.subjectName == null ||
                                            widget.subjectName!.isEmpty
                                        ? "Select Subject"
                                        : widget.subjectName!,
                                style: TextStyle(
                                  fontSize: isTab(context) ? 9.sp : 13.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Icon(Icons.arrow_drop_down,
                                  size: isTab(context) ? 40 : 22),
                            ],
                          ),
                        ),
                      ),
                !widget.isInClassDetails ? SizedBox() : SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: widget.fromwhere ==
                                null // widget.isInClassDetails
                            ? SizedBox()
                            : widget.subject == ""
                                ? SizedBox()
                                : InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: isTab(context) ? 15 : 10),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5)),
                                          border: Border.all(
                                              width: 1.4,
                                              color: tPrimaryColor)),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              widget.subject,
                                              style: GoogleFonts.nunito(
                                                  color: tGray,
                                                  fontSize: isTab(context)
                                                      ? 9.sp
                                                      : 11.sp,
                                                  fontWeight: FontWeight.w600),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      ///////////////////////
                      // Consumer<AttendenceProvider>(
                      //   builder: (context, provider, _) {
                      //     return
                      Flexible(
                        child: widget.fromwhere ==
                                null // widget.isInClassDetails
                            ? SizedBox()
                            : widget.time == ""
                                ? widget.isInClassDetails
                                    ? Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 8, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5)),
                                          border: Border.all(
                                            width: 1.4,
                                            color: tPrimaryColor,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          "${selected_attendance_date.day} - ${selected_attendance_date.month} - ${selected_attendance_date.year}",
                                          style: GoogleFonts.nunito(
                                              fontSize:
                                                  isTab(context) ? 9.sp : 11.sp,
                                              color: tGray,
                                              fontWeight: FontWeight.w700),
                                        ),
                                      )
                                    : SizedBox()
                                : Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(5)),
                                      border: Border.all(
                                        width: 1.4,
                                        color: tPrimaryColor,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      widget.time,
                                      style: GoogleFonts.nunito(
                                          fontSize:
                                              isTab(context) ? 9.sp : 11.sp,
                                          color: tGray,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                      ),
                      //     ;
                      //   },
                      // ),
                    ],
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height / 1.24,
                  child: DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        Container(
                          height: isTab(context) ? 70 : 45,
                          // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          // margin: EdgeInsets.symmetric(vertical: 1.5),
                          decoration: BoxDecoration(
                            boxShadow: [tBoxShadow],
                            color: tWhite,
                          ),
                          child: TabBar(
                            // onTap: (value) async {
                            //   setState(() {
                            //     tabIndex = value;
                            //   });
                            //   log('cevcqqqqqqqqqqeqfdwq-----${value.toString()}');

                            //   if (widget.isInClassDetails) {
                            //     SharedPreferences prefs =
                            //         await SharedPreferences.getInstance();

                            //     try {
                            //       var response = await HomeScreenAPI()
                            //           .getClassWiseAttendance(
                            //         context,
                            //         '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
                            //         '',
                            //         value,
                            //         classDetailsProvider.classId,
                            //         classDetailsProvider.sectionId,

                            //         widget.sub == null
                            //             ? subjectList[0]['subject_id']
                            //             : widget.sub,
                            //         //  "95",
                            //         // widget.sub == null
                            //         //     ? ""
                            //         //     : widget.sub.toString(),
                            //       );

                            //       // Check if response is not null
                            //       if (response != null &&
                            //           response['status'] == "OK") {
                            //         setState(() {
                            //           data = response["details"];
                            //           log(response['details'].toString());
                            //         });
                            //       } else if (response != null) {
                            //         setState(() {
                            //           dataNOK = response["status"];
                            //           log(response.toString());
                            //         });
                            //       } else {
                            //         // Handle the case where the response is null
                            //         setState(() {
                            //           dataNOK = "No data received from server";
                            //           log("Response was null");
                            //         });
                            //       }
                            //     } catch (e) {
                            //       // Handle any exceptions that might occur
                            //       log("Error during API call: $e");
                            //       setState(() {
                            //         dataNOK = "Error during API call";
                            //       });
                            //     }
                            //   } else {
                            //     log(widget.nextClassDetails.toString());

                            //     await getAttendenceDetails(
                            //       subTimeTable: widget.nextClassDetails == null
                            //           ? ''
                            //           : widget.nextClassDetails[
                            //               'subject_timetable_id'],
                            //       classId: classDetailsProvider.classId,
                            //       secId: classDetailsProvider.sectionId,
                            //       search: '',
                            //       status: value,
                            //     );
                            //   }
                            // },
                            onTap: (value) async {
                              setState(() {
                                tabIndex = value;
                              });
                              log('cevcqqqqqqqqqqeqfdwq-----${value.toString()}');

                              if (widget.isInClassDetails) {
                                // SharedPreferences prefs =
                                //     await SharedPreferences.getInstance();
                                var response =
                                    HomeScreenAPI().getClassWiseAttendance(
                                  context,
                                  '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
                                  '',
                                  value,
                                  classDetailsProvider.classId,
                                  classDetailsProvider.sectionId,
                                  // widget.sub == null ? "" : widget.sub.toString(),
                                  widget.sub == null
                                      ? subjectList[0]['subject_id']
                                      : widget.sub,
                                );
                                if (response['status'] == "OK") {
                                  setState(() {
                                    data = response["details"];
                                    log(response['details'].toString());
                                  });
                                } else {
                                  setState(() {
                                    dataNOK = response["status"];
                                    log(response.toString());
                                  });
                                }

                                // getClassWiseAttendanceList(
                                //     status: value,
                                //     date: '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
                                //     search: '',
                                //     classId: classDetailsProvider.classId,
                                //     secId: classDetailsProvider.sectionId,
                                //     subjectId:
                                //         //  '${subjectList[selectedSubjectIndex]['id']}');
                                //         prefs.getString('SubjectId') == null
                                //             ? '${selectedSubjectIndex < subjectList.length ? subjectList[selectedSubjectIndex]['id'] : ''}'
                                //             : prefs.getString('SubjectId'));
                              } else {
                                log(widget.nextClassDetails.toString());
                                getAttendenceDetails(
                                  subTimeTable: widget.nextClassDetails == null
                                      ? ''
                                      : widget.nextClassDetails[
                                          'subject_timetable_id'],
                                  classId: classDetailsProvider.classId,
                                  secId: classDetailsProvider.sectionId,
                                  search: '',
                                  status: value,
                                );
                                // getAttendenceDetails(
                                //   subTimeTable: widget.nextClassDetails['subject_timetable_id'] ?? '',
                                //   classId: '',
                                //   secId: '',
                                //   search: '',
                                //   status: value,
                                // );
                              }
                            },
                            labelPadding: EdgeInsets.symmetric(
                                horizontal: 0, vertical: 0),
                            indicatorSize: TabBarIndicatorSize.label,
                            unselectedLabelColor: tGray,
                            labelColor: tWhite,
                            indicator: BoxDecoration(
                                color: tPrimaryColor,
                                borderRadius: BorderRadius.circular(0)),
                            isScrollable: false,
                            tabs: [
                              Tab(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(),
                                    Align(
                                        alignment: Alignment.center,
                                        child:
                                            //  attendenceProvider
                                            //             .totalStudentsCount ==
                                            //         0
                                            //     ?
                                            Text(
                                                "Total"
                                                // +
                                                //     " (" +
                                                //     attendenceProvider
                                                //         .totalCount
                                                //         .toString() +
                                                //     ")"
                                                ,
                                                style: TextStyle(
                                                    fontSize: isTab(context)
                                                        ? 12.sp
                                                        : 12.sp))
                                        //     :
                                        // Text(
                                        //     "Total" +
                                        //         " (" +
                                        //         attendenceProvider
                                        //             .totalStudentsCount
                                        //             .toString() +
                                        //         ")",
                                        //     style: TextStyle(
                                        //         fontSize:
                                        //             isTab(context)
                                        //                 ? 22
                                        //                 : 12.sp)),
                                        ),
                                    Container(
                                      color: tGray,
                                      height: isTab(context) ? 60 : 50,
                                      width: 1,
                                    ),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(),
                                    Align(
                                      alignment: Alignment.center,
                                      child:
                                          // Text(
                                          //     "Present" +
                                          //         " (" +
                                          //         attendenceProvider
                                          //             .presentStudentsCount
                                          //             .toString() +
                                          //         ")",
                                          //     style: TextStyle(
                                          //         fontSize: isTab(context)
                                          //             ? 22
                                          //             : 12.sp)),
                                          Text(
                                              "Present"
                                              //  +
                                              //     " (" +
                                              //     attendenceProvider
                                              //         .presentCount
                                              //         .toString() +
                                              //     ")"
                                              ,
                                              style: TextStyle(
                                                  fontSize: isTab(context)
                                                      ? 12.sp
                                                      : 12.sp)),
                                    ),
                                    Container(
                                      color: tGray,
                                      height: 50,
                                      width: 1,
                                    ),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Align(
                                  alignment: Alignment.center,
                                  child:
                                      // Text(
                                      //   "Absent" +
                                      //       " (" +
                                      //       attendenceProvider
                                      //           .absentStudentsCount
                                      //           .toString() +
                                      //       ")",
                                      //   style: TextStyle(
                                      //     fontSize:
                                      //         isTab(context) ? 22 : 12.sp,
                                      //   ),
                                      // ),
                                      Text(
                                    "Absent"
                                    // +
                                    //     " (" +
                                    //     attendenceProvider
                                    //         .absentCount
                                    //         .toString() +
                                    //     ")"
                                    ,
                                    style: TextStyle(
                                      fontSize: isTab(context) ? 12.sp : 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: isTab(context) ? 2.h : 10),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: isTab(context) ? 3.w : 10),
                          child: SearchBarStudent(
                            intaialText: '',
                            searchList: [],
                            getSearch: getSearchDetails,
                            getSort: showSortBottomSheet,
                          ),
                        ),
                        // Text(
                        //   widget.sub == null
                        //       ? subjectList[0]['subject_id'].toString()
                        //       : widget.sub.toString(),
                        // ),
                        FutureBuilder<void>(
                            future: _loadData,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return ListView.builder(
                                  itemCount: 5,
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10.0, horizontal: 16.0),
                                        width: double.infinity,
                                        height: 10.h,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadiusDirectional.only(
                                                  bottomStart:
                                                      Radius.circular(6),
                                                  topStart: Radius.circular(6),
                                                  topEnd: Radius.circular(6),
                                                  bottomEnd:
                                                      Radius.circular(6)),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              } else if (snapshot.hasError) {
                                return Center(
                                    child: Text('Error loading data'));
                              } else {
                                return Expanded(
                                  child: Container(
                                    child: TabBarView(
                                      physics: NeverScrollableScrollPhysics(),
                                      children: [
                                        // Column(
                                        //   children: [

                                        //     Text(selected_subject_id.toString()),
                                        //     Text(selected_attendance_date.toString()),
                                        //     Text(widget.isInClassDetails.toString()),
                                        //      Text("ssssssssssssssssssssssssssssssss"),
                                        //     Text(selected_class_id.toString()),
                                        //     Text(widget.sectionID.toString()),
                                        //     Text(widget.classID.toString()),
                                        //     Text(selected_section_id.toString()),
                                        //     Text("sssssssssssssssssssssssssssssssssssss"),
                                        //     Text(data.toString()),

                                        //     Text(widget.nextClassDetails.toString()),
                                        //     Text(widget.subject_title_table_id.toString()),

                                        //   ],
                                        // ),
                                        SingleChildScrollView(
                                          child: TotalStudentsList(
                                            shouldReload: (Function callback) {
                                              // Save the callback so it can be triggered later
                                              reloadCallback = callback;
                                            },
                                            subjectId: selected_subject_id,
                                            attendanceDate:
                                                selected_attendance_date,
                                            isInClassDetails:
                                                widget.isInClassDetails,
                                            classId: widget.classID.toString(),
                                            sectionId:
                                                widget.sectionID.toString(),
                                            // classId: selected_class_id,
                                            // sectionId: selected_section_id,
                                            // classAttendenceApi: data,
                                            nextClassDetails:
                                                widget.nextClassDetails,
                                            status: 0,
                                            subject_time_table_id:
                                                widget.subject_title_table_id,
                                          ),
                                        ),

                                        GestureDetector(
                                          onTap: (() {}),
                                          child: SingleChildScrollView(
                                            child: TotalStudentsList(
                                              shouldReload:
                                                  (Function callback) {
                                                // Save the callback so it can be triggered later
                                                reloadCallback = callback;
                                              },
                                              subjectId: selected_subject_id,
                                              attendanceDate:
                                                  selected_attendance_date,
                                              isInClassDetails:
                                                  widget.isInClassDetails,
                                              classId:
                                                  widget.classID.toString(),
                                              sectionId:
                                                  widget.sectionID.toString(),
                                              // classId: selected_class_id,
                                              // sectionId: selected_section_id,
                                              // classAttendenceApi: data,
                                              nextClassDetails:
                                                  widget.nextClassDetails,
                                              status: 1,
                                              subject_time_table_id:
                                                  widget.subject_title_table_id,
                                            ),
                                          ),
                                        ),
                                        SingleChildScrollView(
                                          child: TotalStudentsList(
                                            shouldReload: (Function callback) {
                                              // Save the callback so it can be triggered later
                                              reloadCallback = callback;
                                            },
                                            subjectId: selected_subject_id,
                                            attendanceDate:
                                                selected_attendance_date,
                                            isInClassDetails:
                                                widget.isInClassDetails,
                                            classId: widget.classID.toString(),
                                            sectionId:
                                                widget.sectionID.toString(),
                                            // classId: selected_class_id,
                                            // sectionId: selected_section_id,
                                            // classAttendenceApi: data,
                                            nextClassDetails:
                                                widget.nextClassDetails,
                                            status: 2,
                                            subject_time_table_id:
                                                widget.subject_title_table_id,

                                            // getTime: getClassTime,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              }
                            })
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: !widget.isInClassDetails
            ? FloatingActionButton(
                backgroundColor: tPrimaryColor,
                onPressed: () async {
                  // bool? result = await Estu.navigateTo(
                  //   context,
                  //   AttendanceApp(
                  //     subjecttimetableId: widget.subject_title_table_id,
                  //     sectionId: widget.sectionID.toString(),
                  //     date: selected_attendance_date,
                  //   ),
                  // );
                  bool? result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AttendanceApp(
                        subjecttimetableId: widget.subject_title_table_id,
                        sectionId: widget.sectionID.toString(),
                        date: selected_attendance_date,
                      ),
                    ),
                  );
                  print('resulttttttt>>>>>>>>>>>>>$result');
                  if (result == true) {
                    print(
                        'loadinggggg......................................reloadStudentsList...');
                     reloadCallback();
                  }
                },
                child: Icon(Icons.camera),
              )
            : Container());
  }

  showSortBottomSheet() {
    return showModalBottomSheet(
      // isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (ctx) {
        final attendenceProvider = Provider.of<AttendenceProvider>(ctx);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20),
            Text(
              'Sort Options',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ListTile(
              onTap: () {
                Estu.navigateBack(context);
                attendenceProvider.getSortDetails('RollNumber');
              },
              title: Text('By Role number'),
            ),
            ListTile(
              onTap: () {
                Estu.navigateBack(context);
                attendenceProvider.getSortDetails('Alphabet');
              },
              title: Text('By Name'),
            ),
            SizedBox(height: 20),
          ],
        );
      },
    );
  }

  showSubjectSelection() {
    return showModalBottomSheet(
      // isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (ctx) {
        HomeProvider homeProvider = Provider.of<HomeProvider>(context);
        return Column(
          children: [
            SizedBox(height: 20),
            Text(
              'Class list',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: subjectList.length,
                scrollDirection: Axis.vertical,
                // shrinkWrap: true,
                itemBuilder: (context, index) {
                  var details = subjectList[index];
                  return ListTile(
                    onTap: () async {
                      getNextClass();

                      setState(() {
                        selectedSubjectIndex = index;
                      });
                      log("PassingData to Attendance --  Updating Subject Id ${selected_subject_id.toString()}");

                      Estu.forceNavigateTo(
                        context,
                        AttendancePage(
                          isInClassDetails: homeProvider.enabledClassDetails,
                          isFromNextClass: false,
                          fromwhere: "Home",
                          sub: subjectList[selectedSubjectIndex]['subject_id']
                              .toString(),
                          subjectName: subjectList[selectedSubjectIndex]
                                  ['subject_name']
                              .toString(),
                          time: widget.time,
                          subject: widget.subject,
                          subject_title_table_id:
                              subjectList[selectedSubjectIndex]['subject_id']
                                  .toString(),
                          classID: widget.classID,
                          date: selected_attendance_date,
                        ),
                      );
                      getClassWiseAttendanceList(
                        status: tabIndex,
                        date:
                            '${attendanceDate.year}-${attendanceDate.month}-${attendanceDate.day}',
                        search: '',
                        classId: classDetailsProvider.classId,
                        secId: classDetailsProvider.sectionId,
                        subjectId:
                            '${subjectList[selectedSubjectIndex]['subject_id'].toString()}',
                      );

                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();

                      prefs.setString('SubjectId',
                          '${subjectList[selectedSubjectIndex]['subject_id']}');
                    },
                    title: Text(details['subject_name'].toString()),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  showSelectSectionBottomSheet() {
    return showModalBottomSheet(
      // isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (ctx) {
        return ClassAndSectionList(getAttendence: getClassAttendenceDetails);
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
                  // FlutterLogo(
                  //   size: 150,
                  // ),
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
