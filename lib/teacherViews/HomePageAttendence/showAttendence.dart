import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/HomePageAttendence/showTotalStudents.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalWidgets/teacherGlobalWidgets/button.dart';
// import '../../globalWidgets/teacherGlobalWidgets/dropDown2.dart';
import '../../responsive.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';

class ShowAttendence extends StatefulWidget {
  const ShowAttendence({Key? key, this.nextClassDetails}) : super(key: key);
  final nextClassDetails;
  @override
  State<ShowAttendence> createState() => _ShowAttendenceState();
}

class _ShowAttendenceState extends State<ShowAttendence> {
  bool isChecked = false;

  var status;
  var selectedIndex;
  var selected;

  /// List of Tab Bar Item
  List<String> items = [
    "Total(199) ",
    "Present (199)",
    "Absent (199)",
  ];

  /// List of body icon

  int current = 0;
  var select;

  final List<String> classes = [
    '10th Class(A)',
    '10th Class(B)',
    '9th Class(A)',
    '9th Class(B)',
    '8th Class(A)',
    '8th Class(B)',
    '7th Class(A)',
    '7th Class(B)',
  ];
  List<String> studentName = <String>[
    'Avinash',
    'Manikanta',
    'Vamsi',
    'Gopi',
    'Chandu',
    'Pavan',
    'Sai',
    'Nihil'
  ];
  List<bool> isPressed = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];
  var selectstudent;

  String? selectedValue;

  var studentDetails;
  var resNOK;
  var classId = '';
  var scetionId = '';
  fetchStudentClassAttendence(classId, scetionId) async {
    var res = await HomeScreenAPI().getStudentClassAttendenceList(
        context,
        widget.nextClassDetails['subject_timetable_id'].toString(),
        '',
        '',
        classId,
        scetionId);
    if (res != null && res['status'] == 'OK') {
      setState(() {
        studentDetails = res['details'];
      });
    } else {
      setState(() {
        resNOK = res['status'];
      });
    }
  }

  @override
  void initState() {
    fetchTeacherClassSection();
    fetchStudentClassAttendence(classId, scetionId);
    super.initState();
  }

  List<String> teacherClass = [];
  List<String> teacherClassId = [];
  List<String> teacherSection = [];
  List<String> teacherSectionID = [];
  List<String> teacherId = [];
  var classSectionDetails;

  fetchTeacherClassSection() async {
    var res = await HomeScreenAPI().getTeacherClassSection(context);
    if (res != null && res['status'] == 'OK') {
      for (var i = 0; i <= res['details'].length - 1; i++) {
        teacherId.add(res['details'][i]['id'].toString());
        teacherClass.add(res['details'][i]['class']);
        teacherClassId.add(res['details'][i]['class_id'].toString());
        teacherSection.add(res['details'][i]['section']);
        teacherSectionID.add(res['details'][i]['section_id'].toString());
        print(teacherId.toString());
        print(teacherClass.toString());
        print(teacherClassId.toString());
        print(teacherSection.toString());
        print(teacherSectionID.toString());
      }
      setState(() {
        classSectionDetails = res['details'];
      });
    } else {
      setState(() {
        resNOK = res['status'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: tWhite,
        leading: GestureDetector(
          onTap: () {
            Estu.forceNavigateTo(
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
                scale: 4,
              )),
        ),
        title: Text(
          'attendence'.tr,
          style: GoogleFonts.nunito(
            color: tBlack,
            fontSize: isTab(context) ? 10.sp : 15.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: WillPopScope(
        onWillPop: () {
          return Estu.forceNavigateTo(
              context,
              BottomNavigation(
                tabIndexId: 0,
              ));
        },
        child: studentDetails == null
            ? resNOK == 'NOK'
                ? Align(child: Text('no_da_found'.tr))
                : Container(
                    alignment: Alignment.center,
                    child: SpinKitThreeBounce(
                      size: 10,
                      color: tPrimaryColor,
                    ),
                  )
            : Column(
                children: [
                  SingleChildScrollView(
                    child: Column(children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // CustomDropdownButton2(
                            //   buttonDecoration: BoxDecoration(
                            //       borderRadius:
                            //           BorderRadius.all(Radius.circular(5)),
                            //       border: Border.all(
                            //           width: 1.5, color: tPrimaryColor)),
                            //   hint: "Select Class",
                            //   icon: Icon(
                            //     Icons.expand_more,
                            //     size: isTab(context) ? 15 : 20.sp,
                            //     color: tPrimaryColor,
                            //   ),
                            //   dropdownItems: teacherClass,
                            //   value: selectedValue,
                            //   onChanged: (value) {
                            //     setState(() {
                            //       // fetchStudentClassAttendence(classId, scetionId);

                            //       selectedValue = value;
                            //       print(selectedValue);
                            //       print(teacherSectionID[
                            //           teacherClass.indexOf(value!)]);
                            //       print(teacherClassId[
                            //           teacherClass.indexOf(value)]);
                            //       //Here function will rehit here
                            //       fetchStudentClassAttendence(
                            //           teacherClassId[
                            //                   teacherClass.indexOf(value)]
                            //               .toString(),
                            //           teacherSectionID[
                            //                   teacherClass.indexOf(value)]
                            //               .toString());
                            //     });
                            //   },
                            // ),
                          
                          
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5)),
                                  border: Border.all(
                                      width: 1.4, color: tPrimaryColor)),
                              child: Text(
                                "04:00pm to 05:00pm",
                                style: GoogleFonts.nunito(
                                    color: tGray, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: MediaQuery.of(context).size.height / 1.35,
                        child: DefaultTabController(
                          length: 3,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 0),
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  margin: EdgeInsets.symmetric(vertical: 1.5),
                                  decoration: BoxDecoration(
                                    boxShadow: [tBoxShadow],
                                    color: tWhite,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 0, right: 4),
                                    child: TabBar(
                                        labelPadding: EdgeInsets.symmetric(
                                            horizontal: 0,
                                            vertical: isTab(context) ? 10 : 4),
                                        indicatorSize:
                                            TabBarIndicatorSize.label,
                                        unselectedLabelColor: tGray,
                                        indicator: BoxDecoration(
                                            color: tPrimaryColor,
                                            borderRadius:
                                                BorderRadius.circular(10.0)),
                                        isScrollable: false,
                                        tabs: [
                                          Tab(
                                            child: Container(
                                              // width: 30.w,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Align(
                                                alignment: Alignment.center,
                                                child: Text("All",
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 22
                                                            : 12.sp)),
                                              ),
                                            ),
                                          ),
                                          Tab(
                                            child: Container(
                                              // width: 30.w,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Align(
                                                alignment: Alignment.center,
                                                child: Text("Completed",
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 22
                                                            : 12.sp)),
                                              ),
                                            ),
                                          ),
                                          Tab(
                                            child: Container(
                                              // width: 30.w,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Align(
                                                alignment: Alignment.center,
                                                child: Text("Cancelled",
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 22
                                                            : 12.sp)),
                                              ),
                                            ),
                                          ),
                                        ]),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    child: TabBarView(children: [
                                      SingleChildScrollView(
                                        child: ShowTotalAttendence(
                                          nextClassDetails:
                                              widget.nextClassDetails,
                                          // status: 0,
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        child: ShowTotalAttendence(
                                          nextClassDetails:
                                              widget.nextClassDetails,
                                          // status: 1,
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        child: ShowTotalAttendence(
                                          nextClassDetails:
                                              widget.nextClassDetails,
                                          // status: 2,
                                        ),
                                      )
                                    ]),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                  Container(
                    height: isTab(context) ? 6.h : 6.h,
                    width: 50.w,
                    child: Button2(
                        borderSide: BorderSide(
                          color: tPrimaryColor,
                        ),
                        color: tPrimaryColor,
                        textcolor: tWhite,
                        bottonText: 'submit'.tr,
                        onTap: (startLoading, stopLoading, btnState) async {
                          // startLoading();
                        }),
                  ),
                ],
              ),
      ),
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
                      "are_you_sure_this_student_is_present_today".tr,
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
