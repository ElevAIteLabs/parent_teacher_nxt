import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/profileApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/dairyProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/examinations.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/student_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

class TotalStudents extends StatefulWidget {
  TotalStudents({
    Key? key,
    this.className,
    this.examName,
    this.markType,
  }) : super(key: key);
  final className;
  final examName;
  final markType;

  @override
  State<TotalStudents> createState() => _TotalStudentsState();
}

class _TotalStudentsState extends State<TotalStudents> {
  final searchController = TextEditingController();

  // final List<String> StudentName = <String>[
  //   "Avinash naidu",
  //   'Robert Fox',
  //   'Darrell Steward',
  //   "Avinash naidu",
  //   'Robert Fox',
  //   'Darrell Steward',
  //   'Robert Fox',
  // ];

  DairyProvider dairyProvider = DairyProvider();

  @override
  void initState() {
    super.initState();
    dairyProvider = Provider.of<DairyProvider>(context, listen: false);
    fetchTeacherDetails();
    print('dfewfwewwdqwwewevwwecweve');
  }

  List studentList = [];

  bool isGettingStudents = false;

  var teacherDetails;
  var resNOK;
  fetchTeacherDetails() async {
    var responce = await ProfileApi().teacherProfile(context);
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        teacherDetails = responce['details'];
      });
      fetchStudentListByclassWise('');
    } else {
      setState(() {
        resNOK = responce['details'];
      });
    }
  }

  fetchStudentListByclassWise(searchValue) async {
    setState(() {
      isGettingStudents = true;
    });
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var studentListRes = await HomeScreenAPI().studentListByClass(context,
        sharedPreferences.getString('EXAM_ID').toString(), searchValue);
    if (studentListRes['status'] == "OK") {
      setState(() {
        studentDetails = studentListRes['details'];
        pendingStudentList = studentListRes['exams_result_pending'];
      });

      log(studentListRes.toString());
      dairyProvider.studentsList = studentListRes['details'];
      studentList = studentListRes['details'];
      dairyProvider.selectedStudentList.clear();
      for (int i = 0; i < dairyProvider.studentsList.length; i++) {
        Map<String, dynamic> map = {
          'student_id': '${dairyProvider.studentsList[i]['student_id']}',
          'status': false,
        };
        dairyProvider.selectedStudentList.add(map);
      }
      setState(() {
        isGettingStudents = false;
      });
    } else {
      log(studentListRes.toString());
      setState(() {
        isGettingStudents = false;
      });
    }
  }

  var studentDetails;
  var pendingStudentList;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.forceNavigateTo(
            context,
            ExaminationsScreen(
              className: widget.className,
            ));
      },
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          backgroundColor: tWhite,
          leading: GestureDetector(
            onTap: () {
              Estu.forceNavigateTo(
                  context,
                  ExaminationsScreen(
                    className: widget.className,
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
                )
                //  Icon(
                //   Icons.keyboard_arrow_left,
                //   color: tPrimaryColor,
                //   size: isTab(context) ? 20 : 30,
                // ),
                ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.examName == null ? 'Annual' : widget.examName.toString(),
                style: GoogleFonts.nunito(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                widget.className == null
                    ? '7th (B) - 2023'
                    : widget.className.toString(),
                style: GoogleFonts.nunito(
                  color: tGray,
                  fontSize: isTab(context) ? 10.sp : 10.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        body: studentDetails == null
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 5.h,
                            decoration: BoxDecoration(
                                boxShadow: [tBoxShadow],
                                color: tWhite,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(6))),
                            child: TextFormField(
                              controller: searchController,
                              // onEditingComplete: () {
                              //   log(searchController.text);
                              //   // var text = searchController..text;
                              //   // log(text.toString());
                              //   if (widget.searchList.isNotEmpty) {
                              //     widget.getSearch(widget.searchList, searchController.text);
                              //   } else {
                              //     widget.getSearch(searchController.text);
                              //   }
                              // },
                              onEditingComplete: () {
                                fetchStudentListByclassWise(
                                    searchController.text);
                              },
                              maxLines: 1,
                              textInputAction: TextInputAction.search,
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: tWhite.withOpacity(0.5),
                                      width: 1.5),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 12),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: tWhite.withOpacity(0.5),
                                      width: 1.5),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: tWhite.withOpacity(0.5),
                                      width: 1.5),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: tWhite.withOpacity(0.5),
                                      width: 1.5),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                      color: tWhite.withOpacity(0.5),
                                      width: 1.5),
                                ),
                                filled: true,
                                fillColor: tWhite,
                                isDense: true,
                                hintText: 'Search students',
                                hintStyle: TextStyle(
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    color: tGray),
                                prefixIcon: Image.asset(
                                  Images.SEARCH,
                                  scale: 3,
                                ),
                                // IconButton(
                                //     onPressed: () {},
                                //     icon: Icon(
                                //       Icons.search,
                                //       size: 35,
                                //       color: tGray,
                                //     ))
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 2.w,
                        ),
                        InkWell(
                          onTap: () {
                            // widget.getSort();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: isTab(context) ? 0.1.h : 0.7.h,
                                horizontal: isTab(context) ? 1.5.w : 2.5.w),
                            decoration: BoxDecoration(
                                color: tWhite,
                                borderRadius: BorderRadius.circular(6),
                                boxShadow: [tBoxShadow]),
                            child: Row(
                              children: [
                                Image.asset(
                                  Images.ARROWDOWN,
                                  scale: isTab(context) ? 3 : 4,
                                ),
                                SizedBox(
                                  width: 2.w,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      'A',
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 7.sp : 8.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(
                                      height: 0.1.h,
                                    ),
                                    Text(
                                      'Z',
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 7.sp : 8.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(
                                      height: 0.5.h,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 1.5.h),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 152, 189, 224),
                          boxShadow: [tBoxShadow],
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(
                              color: Color.fromARGB(255, 152, 189, 224)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.error_outline_outlined),
                            SizedBox(
                              width: 0.5.w,
                            ),
                            Text(
                              pendingStudentList.toString(),
                              style: TextStyle(
                                  fontSize: 12.sp, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              " Student’s Marksheets are pending to upload",
                              style: TextStyle(
                                fontSize: 10.sp,
                              ),
                            ),
                            // Icon(
                            //   Icons.arrow_forward_ios_rounded,
                            //   size: 12,
                            //   color: tPrimaryColor,
                            // ),
                          ],
                        )),
                    SizedBox(
                      height: 2.h,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: studentDetails.length,
                        itemBuilder: (BuildContext context, int index) {
                          var student = studentDetails[index];
                          return Column(
                            children: [
                              StudentCard(
                                showButton: index >= 0,
                                studentDetail: student,
                                examName: widget.examName,
                                className: widget.className,
                                markType: widget.markType,
                              ),
                              SizedBox(
                                height: 2.h,
                              )
                            ],
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}
