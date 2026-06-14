import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/assignmentApi.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/dairyApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/testFormField.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/attachedDocument.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/submissionDateText.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/imageConstant.dart';

class CheckDiary extends StatefulWidget {
  final bool isFromDairy;
  final String dairyId;
  const CheckDiary({required this.dairyId, required this.isFromDairy});

  @override
  State<CheckDiary> createState() => _CheckDiaryState();
}

class _CheckDiaryState extends State<CheckDiary> {
  Map detailsList = {};
  bool isGetting = false;

  getCheckDairyDetails() async {
    setState(() {
      isGetting = true;
    });
    var checkDairyRes = await DairyApi().getCheckDairy(context, widget.dairyId);
    if (checkDairyRes['status'] == "OK") {
      log(' sfewvwcascecewwecwe' + checkDairyRes.toString());
      detailsList = checkDairyRes['details'];
      messageController.text = detailsList['dairy'];
      remarksController.text = detailsList['remarks'];
      setState(() {
        isGetting = false;
      });
    } else {
      log(checkDairyRes.toString());
      setState(() {
        isGetting = false;
      });
    }
  }

  getCheckAssignmentDetails() async {
    setState(() {
      isGetting = true;
    });
    var checkAssignmentRes =
        await AssignmentApi().checkAssignment(context, widget.dairyId);
    if (checkAssignmentRes['status'] == "OK") {
      log(' sfewvwcascecewwecwe' + checkAssignmentRes.toString());
      detailsList = checkAssignmentRes['details'];
      messageController.text = detailsList['assessment'] ?? '';
      remarksController.text = detailsList['remarks'] ?? '';
      setState(() {
        isGetting = false;
      });
    } else {
      log(checkAssignmentRes.toString());
      setState(() {
        isGetting = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.isFromDairy) {
      getCheckDairyDetails();
    } else {
      getCheckAssignmentDetails();
    }
  }

  TextEditingController messageController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tWhite,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Estu.navigateBack(context);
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
        backgroundColor: tWhite,
        title: Text(
          widget.isFromDairy ? 'Check Diary' : 'Check Assignment',
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 14.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(4.0),
        child: isGetting
            ? SpinKitThreeBounce(
                color: tPrimaryColor,
                size: 30,
              )
            : detailsList.isEmpty
                ? Center(
                    child: Lottie.asset(
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
                : Container(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w,
                                vertical: isTab(context) ? 2.h : 2.h),
                            decoration: BoxDecoration(
                                color: tWhite,
                                borderRadius: BorderRadius.circular(6),
                                boxShadow: [tBoxShadow]),
                            child: Column(
                              children: [
                                // ClassTimeTable(),
                                Divider(
                                  color: tGray,
                                  height: isTab(context) ? 40 : 40,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: isTab(context) ? 3.w : 3.w),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      'Write diary ',
                                      style: GoogleFonts.nunito(
                                          color: tGray,
                                          fontSize:
                                              isTab(context) ? 9.sp : 11.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                                TestForm(
                                  readOnly: true,
                                  controllers: messageController,
                                  maxLines: 8,
                                  hinttext: 'Write Here',
                                  hintStyle: TextStyle(
                                      fontSize: isTab(context) ? 8.sp : 10.sp),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: isTab(context) ? 3.w : 3.w),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      'Remarks',
                                      style: GoogleFonts.nunito(
                                          color: tGray,
                                          fontSize:
                                              isTab(context) ? 9.sp : 11.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                                TestForm(
                                  readOnly: true,
                                  controllers: remarksController,
                                  maxLines: 1,
                                  hinttext: 'Write Here',
                                  hintStyle: TextStyle(
                                      fontSize: isTab(context) ? 8.sp : 10.sp),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 3.w),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      'Submission date',
                                      style: GoogleFonts.nunito(
                                          color: tGray,
                                          fontSize:
                                              isTab(context) ? 9.sp : 11.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                                SubmissionDateText(
                                  submissionDate: DateTime.parse(
                                      detailsList['submission_date']
                                          .toString()),
                                  getDubmissionDate: () {},
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: isTab(context) ? 3.w : 3.w,
                                      vertical: isTab(context) ? 2.h : 2.h),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      'Attached document',
                                      style: GoogleFonts.nunito(
                                          color: tGray,
                                          fontSize:
                                              isTab(context) ? 9.sp : 11.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                                AttachedDocument(
                                  details: detailsList,
                                ),
                                SizedBox(height: isTab(context) ? 2.h : 2.h),
                                // Container(
                                //   height: isTab(context) ? 70 : 50,
                                //   width: 50.w,
                                //   child: ElevatedButton(
                                //     style: ElevatedButton.styleFrom(
                                //       backgroundColor: tPrimaryColor,
                                //       shape: RoundedRectangleBorder(
                                //         borderRadius: BorderRadius.circular(8),
                                //       ),
                                //     ),
                                //     onPressed: () {},
                                //     child: Text('Update Dairy'),
                                //   ),
                                // ),
                                // SizedBox(height: 2.h),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: CheckDairyStudentsList(
                                isFromDairy: widget.isFromDairy,
                                studentsList: detailsList['student_details'],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
      ),
    );
  }
}
