// import 'package:NXT_School_managment_teacher_parent/views/diary/components/attachDocumentField.dart';
import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/snackBar.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/classTimeTable.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/submissionDateText.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/assignment.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/components/attachDocumentField.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/dairy.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/teacherApiServices/assignmentApi.dart';
import '../../api_services/teacherApiServices/dairyApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../../globalWidgets/teacherGlobalWidgets/testFormField.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';
import '../selectStudent/selectStudent.dart';

class WriteDiary extends StatefulWidget {
  final bool isFromDairy;
  final String clasName;
  final String fromTime;
  final String toTime;
  final String subjectName;
  final String sectionName;
  final String sectionId;
  final String classId;
  final String subjectTimetableId;
  final DateTime currentDate;
  final getDetails;
  WriteDiary({
    required this.currentDate,
    required this.clasName,
    required this.fromTime,
    required this.toTime,
    required this.subjectName,
    required this.sectionName,
    required this.sectionId,
    required this.classId,
    required this.subjectTimetableId,
    required this.isFromDairy,
    required this.getDetails,
  });

  @override
  State<WriteDiary> createState() => _WriteDiaryState();
}

class _WriteDiaryState extends State<WriteDiary> {
  TextEditingController messageTextController = TextEditingController();
  TextEditingController remarksTextController = TextEditingController();
  bool isSendAllStudents = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    messageTextController.dispose();
    remarksTextController.dispose();
    super.dispose();
  }

  DateTime submissionDate = DateTime.now();
  getSubMissionDate(DateTime date) {
    setState(() {
      submissionDate = date;
    });
  }

  enableAllStudents(bool value) {
    setState(() {
      isSendAllStudents = value;
    });
  }

  bool isSubmitting = false;
  String document = '';
  getDocument(String value) {
    setState(() {
      document = value;
    });
  }

  List detailsList = [];
  bool isGettingDairyList = false;
  bool isInCLassDetails = false;
  DateTime dairyDate = DateTime.now();
  getDairyDetails() async {
    setState(() {
      isGettingDairyList = true;
    });
    var dairyListRes;
    if (isInCLassDetails) {
      dairyListRes = await DairyApi()
          .getClassWiseDairyList(context, '$dairyDate'.substring(0, 10));
    } else {
      dairyListRes =
          await DairyApi().getDairyList(context, '$dairyDate'.substring(0, 10));
    }
    if (dairyListRes['status'] == "OK") {
      log(dairyListRes.toString());
      detailsList = dairyListRes['details'];
      setState(() {
        isGettingDairyList = false;
      });
    } else {
      log(dairyListRes.toString());
      setState(() {
        isGettingDairyList = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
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
                border: Border.all(color: tGray, width: 1)),
            child: Icon(
              Icons.keyboard_arrow_left,
              color: tBlack,
              size: isTab(context) ? 20 : 30,
            ),
          ),
        ),
        centerTitle: true,
        title: Text(
          widget.isFromDairy ? 'Write Diary' : 'Write Assignment',
          style: GoogleFonts.nunito(
            color: tBlack,
            fontSize: isTab(context) ? 10.sp : 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: CardWidget(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClassTimeTable(
                            className: widget.clasName,
                            fromTime: widget.fromTime,
                            sectionName: widget.sectionName,
                            subject: widget.subjectName,
                            toTime: widget.toTime,
                            currentDate: widget.currentDate,
                          ),
                          Divider(
                            color: tDivider,
                            thickness: 1.3,
                            height: 30,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                widget.isFromDairy
                                    ? 'Write diary '
                                    : 'Write Assignment',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          TestForm(
                            controllers: messageTextController,
                            validators: (String? v) {
                              if (v!.isEmpty) {
                                return widget.isFromDairy
                                    ? "Dairy field can't be empty"
                                    : "Assignment field can't be empty";
                              } else {
                                return null;
                              }
                            },
                            maxLines: 4,
                            hinttext: 'Write Here',
                            hintStyle: TextStyle(fontSize: 10.sp),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Remarks',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          TestForm(
                            validators: (String? v) {
                              if (v!.isEmpty) {
                                return "Remarks field can't be empty";
                              } else {
                                return null;
                              }
                            },
                            controllers: remarksTextController,
                            maxLines: 1,
                            hinttext: 'Write Here',
                            hintStyle: TextStyle(fontSize: 10.sp),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Submission date',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          SubmissionDateText(
                            getDubmissionDate: getSubMissionDate,
                            submissionDate: submissionDate,
                          ),
                          SizedBox(height: 2.h),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 3.w, vertical: 0.h),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Attached document',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          AttachDocument(
                            sendDoc: getDocument,
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                isSendAllStudents
                    ? ListTile(
                        onTap: () {
                          setState(() {
                            isSendAllStudents = !isSendAllStudents;
                          });
                        },
                        leading: Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: MaterialStateBorderSide.resolveWith(
                              (Set<MaterialState> states) {
                                if (states.contains(MaterialState.selected)) {
                                  return BorderSide(
                                      width: 1.5, color: tPrimaryColor);
                                }
                                return BorderSide(
                                    width: 1.5, color: tPrimaryColor);
                              },
                            ),
                            checkColor: tPrimaryColor,
                            activeColor: tWhite,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(3)),
                            ),
                            value: isSendAllStudents,
                            onChanged: (bool? value) {
                              setState(() {
                                isSendAllStudents = value!;
                              });
                            },
                          ),
                        ),
                        horizontalTitleGap: 0,
                        title: Text(
                          "Send to all students",
                          style: GoogleFonts.nunito(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 12.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : Container(),
                SizedBox(height: 50),
              ],
            ),
          ),
          Container(
            height: isTab(context) ? 70 : 50,
            width: 50.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: tPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  FocusScope.of(context).unfocus();
                  // if (document == '') {
                  //   GlobalSnackBar.showSnackBar(context, 'Please select document');
                  // } else {

                  // }
                  if (isSendAllStudents) {
                    if (widget.isFromDairy) {
                      submitDairy('');
                    } else {
                      submitAssignment('');
                    }
                  } else {
                    log('${widget.classId} ${widget.sectionId}');
                    Estu.navigateTo(
                      context,
                      SelectStudent(
                        getDetails: widget.getDetails,
                        isFromDairy: widget.isFromDairy,
                        submitAssignmentStudents: submitAssignment,
                        enableAllStudents: enableAllStudents,
                        submitDairyStudents: submitDairy,
                        sectionId: '${widget.sectionId}',
                        classId: '${widget.classId}',
                      ),
                    );
                  }
                }
              },
           
           
              child: isSubmitting
                  ? SpinKitThreeBounce(
                      color: tWhite,
                      size: 20,
                    )
                  : Text(
                      isSendAllStudents ? 'Submit' : 'Next',
                      style: GoogleFonts.nunito(
                        color: tWhite,
                        fontSize: isTab(context) ? 12.sp : 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
          SizedBox(
            height: 2.h,
          ),
        ],
      ),
    );
  }

  submitDairy(String studentsList) async {
    setState(() {
      isSubmitting = true;
    });
    Map<String, String> params = {
      'dairy': messageTextController.text,
      'remarks': remarksTextController.text,
      'submission_date': '${submissionDate}'.substring(0, 10),
      'document': '$document',
      'subject_timetable_id': '${widget.subjectTimetableId}',
      'send_all': '$isSendAllStudents',
      'selected_student_id': studentsList
    };
    log(params.toString());
    var res = await DairyApi().submitDairy(context, params);
    log('res>>>' + res.toString());

    if (res['status'] == "OK") {
      // widget.getDetails();
      getDairyDetails();
      setState(() {
        isSubmitting = false;
      });
      // Estu.navigateBack(context);
      Estu.forceNavigateTo(context, Diary(isInCLassDetails: false));
      GlobalSnackBar.showSnackBar(context, 'Dairy succesfully submitted');
    } else {
      setState(() {
        isSubmitting = false;
      });
      GlobalSnackBar.showSnackBar(context, 'Dairy submitted Failed!');
    }
  }

  submitAssignment(String studentsList) async {
    setState(() {
      isSubmitting = true;
    });
    Map<String, String> params = {
      'assessment': messageTextController.text,
      'remarks': remarksTextController.text,
      'submission_date': '${submissionDate}'.substring(0, 10),
      'document': '$document',
      'subject_timetable_id': '${widget.subjectTimetableId}',
      'send_all': '$isSendAllStudents',
      'selected_student_id': studentsList
    };
    log(params.toString());
    var res = await AssignmentApi().submitAssignment(context, params);
    log('res>>>' + res.toString());

    if (res['status'] == "OK") {
      // widget.getDetails();
      getDairyDetails();
      setState(() {
        isSubmitting = false;
      });
      // Estu.forceNavigateTo(context, Assignment(isInClassDetails: false));
      GlobalSnackBar.showSnackBar(context, 'Assignment succesfully submitted');
    } else {
      setState(() {
        isSubmitting = false;
      });
      GlobalSnackBar.showSnackBar(context, 'Assignment submitted Failed!');
    }
  }
}
