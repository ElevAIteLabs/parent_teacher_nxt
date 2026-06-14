import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/assignmentApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/cardWidget.dart';
// import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/snackBar.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/checkDiary.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/components/classWiseSubjectsDiary.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../responsive.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';
import 'writeDiary.dart';

class Assignment extends StatefulWidget {
  Assignment({Key? key, required this.isInClassDetails}) : super(key: key);
  final bool isInClassDetails;
  @override
  State<Assignment> createState() => _AssignmentState();
}

class _AssignmentState extends State<Assignment> {
  void initState() {
    super.initState();
    getAssignmentDetails();
  }

  List detailsList = [];
  bool isGetting = false;

  DateTime assignmentDate = DateTime.now();

  getAssignmentDetails() async {
    setState(() {
      isGetting = true;
    });
    var dairyListRes;
    if (widget.isInClassDetails) {
      dairyListRes = await AssignmentApi().getClassWiseAssignmentList(
          context, '$assignmentDate'.substring(0, 10));
    } else {
      dairyListRes = await AssignmentApi()
          .getAssignmentList(context, '$assignmentDate'.substring(0, 10));
    }
    if (dairyListRes['status'] == "OK") {
      log(dairyListRes.toString());
      detailsList = dairyListRes['details'];
      setState(() {
        isGetting = false;
      });
    } else {
      log(dairyListRes.toString());
      setState(() {
        isGetting = false;
      });
    }
  }

  DateTime? pickedDate;
  getDateformate(date) {
    var createDate = DateFormat('dd MMMM yyyy').format(DateTime.parse(date));

    return createDate;
  }

  dispayDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: assignmentDate,
      firstDate: DateTime.utc(2023),
      lastDate: DateTime.now(),
      confirmText: 'Ok',
      cancelText: 'Cancel',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: tPrimaryColor, // header background color
              onPrimary: tWhite, // header text color
              onSurface: tBlack, // body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: tBlack, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      setState(() {
        assignmentDate = pickedDate;
      });
      getAssignmentDetails();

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
    return WillPopScope(
      onWillPop: () {
        return Estu.forceNavigateTo(
            context,
            BottomNavigation(
              tabIndexId: 0,
            ));
      },
      child: Scaffold(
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
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  color: tPrimaryColor,
                  scale: 4,
                )
                //  Icon(
                //   Icons.keyboard_arrow_left,
                //   color: tPrimaryColor,
                //   size: isTab(context) ? 20 : 30,
                // ),
                ),
          ),
          automaticallyImplyLeading: false,
          backgroundColor: tWhite,
          title: Text(
            'assignment'.tr,
            style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 14.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
        ),
        body: Column(
          // mainAxisAlignment: isGettingDairyList || detaislList.isEmpty ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 1.h,
            ),
            Container(
              height: isTab(context) ? 70 : 40,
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
              padding: EdgeInsets.only(
                  left: isTab(context) ? 15 : 15,
                  right: isTab(context) ? 5 : 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${getTodayOrNot(assignmentDate)}, ${Estu().formatDate(assignmentDate)}',
                    style: TextStyle(
                      fontSize: isTab(context) ? 10.sp : 13.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    child: SizedBox(
                      height: isTab(context) ? 60 : 40,
                      child: IconButton(
                        onPressed: () {
                          dispayDatePicker();
                        },
                        icon: Image.asset(
                          Images.CALENDAR,
                          color: tPrimaryColor,
                          height: isTab(context) ? 60 : 30,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            // Expanded(
            //   child: FutureBuilder<DairyListModel>(
            //     future: DairyApi().getDairyList(context, '$dairyDate'.substring(0, 10)),
            //     builder: (context, snapshot) {
            //       if (snapshot.connectionState != ConnectionState.done) {
            //         return Center(
            //           child: SpinKitThreeBounce(
            //             color: tPrimaryColor,
            //             size: 30,
            //           ),
            //         );
            //       }
            //       if (snapshot.hasError) {
            //         log(' snapshot.hasError >>  ${snapshot.error}');
            //         return Center(child: Text('Something went wrong'));
            //       }
            //       if (snapshot.hasData) {
            //         List<DairyListDetails> detaislList = snapshot.data!.details;
            //         return
            Expanded(
              child: isGetting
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
                            height: 15.h,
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
                  : detailsList.isEmpty
                       
                ? Center(
                    child: Lottie.asset(
                      width:62.w,
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
                 
                      : ListView.builder(
                          itemCount: detailsList.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 1.h, horizontal: 4.5.w),
                              child: widget.isInClassDetails
                                  ? classWiseDairyWidget(detailsList[index])
                                  : CardWidget(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 3.w, vertical: 2.h),
                                        child: Column(
                                          children: [
                                            ClassWiseSubjectsDiary(
                                              classList: detailsList[index],
                                            ),
                                            Divider(
                                              color: tDivider,
                                              thickness: 1.3,
                                              height: 4.h,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                Container(
                                                  height: isTab(context)
                                                      ? 6.h
                                                      : 6.h,
                                                  width: 40.w,
                                                  child: Button(
                                                    borderSide: BorderSide(
                                                      color: tPrimaryColor,
                                                    ),
                                                    color: detailsList[index]
                                                            ['edit']
                                                        ? tPrimaryColor
                                                            .withOpacity(0.3)
                                                        : tPrimaryColor,
                                                    textcolor: tWhite,
                                                    bottonText:
                                                        'Write Assignment',
                                                    borderRadius: 5.0,
                                                    onTap: (startLoading,
                                                        stopLoading,
                                                        btnState) async {
                                                      if (detailsList[index]
                                                          ['edit']) {
                                                        GlobalSnackBar.showSnackBar(
                                                            context,
                                                            'Assignment already submitted');
                                                      } else {
                                                        Estu.navigateTo(
                                                          context,
                                                          WriteDiary(
                                                            getDetails:
                                                                getAssignmentDetails(),
                                                            isFromDairy: false,
                                                            currentDate:
                                                                DateTime.now(),
                                                            clasName:
                                                                detailsList[
                                                                        index]
                                                                    ['class'],
                                                            classId:
                                                                '${detailsList[index]['class_id']}',
                                                            fromTime:
                                                                '${detailsList[index]['time_from']}',
                                                            toTime:
                                                                '${detailsList[index]['time_to']}',
                                                            sectionId:
                                                                '${detailsList[index]['section_id']}',
                                                            sectionName:
                                                                '${detailsList[index]['section']}',
                                                            subjectName:
                                                                '${detailsList[index]['subject']}',
                                                            subjectTimetableId:
                                                                '${detailsList[index]['subject_timetable_id']}',
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 1.5.w,
                                                ),
                                                Container(
                                                  height: isTab(context)
                                                      ? 6.h
                                                      : 6.h,
                                                  width: 40.w,
                                                  child: Button(
                                                    borderSide: BorderSide(
                                                      color: tPrimaryColor,
                                                    ),
                                                    color: tWhite,
                                                    textcolor: tPrimaryColor,
                                                    bottonText:
                                                        'Check Assignment',
                                                    borderRadius: 5.0,
                                                    onTap: (startLoading,
                                                        stopLoading,
                                                        btnState) async {
                                                      if (detailsList[index]
                                                          .containsKey(
                                                              'StudentAssessmentDetails')) {
                                                        print('yessss');
                                                        Estu.navigateTo(
                                                          context,
                                                          CheckDiary(
                                                            isFromDairy: false,
                                                            dairyId:
                                                                '${detailsList[index]['StudentAssessmentDetails']['id'].toString()}',
                                                          ),
                                                        );
                                                      } else {
                                                        print('no');
                                                        GlobalSnackBar.showSnackBar(
                                                            context,
                                                            'Assignment not submitted');
                                                      }
                                                    },
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                            );
                          },
                        ),
            ),
            //       } else {
            //         return Center(child: Text('Something went wrong'));
            //       }
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget classWiseDairyWidget(details) {
    return Container(
      decoration: BoxDecoration(
          color: tWhite,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [tBoxShadow]),
      padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${details['subject_details']['subject_name']}',
                style: TextStyle(
                  color: tPrimaryColor,
                  fontSize: isTab(context) ? 10.sp : 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Estu.navigateTo(
                    context,
                    CheckDiary(
                      isFromDairy: false,
                      dairyId: '${details['id']}',
                    ),
                  );
                },
                child: Container(
                  // width: 10.h,
                  // height: 4.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.9.h),
                  decoration: BoxDecoration(
                    // boxShadow: [tBoxShadow],
                    color: tPrimaryColor,
                    border: Border.all(color: tPrimaryColor),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    children: [
                      Icon(
                        Icons.remove_red_eye,
                        color: tWhite,
                        size: isTab(context) ? 30 : 20,
                      ),
                      SizedBox(width: isTab(context) ? 1.w : 2.w),
                      Text(
                        "View",
                        style: TextStyle(
                            color: tWhite,
                            fontWeight: FontWeight.w600,
                            fontSize: isTab(context) ? 10.sp : 13.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),
          Text(
            '${details['assessment']}',
            // dairyListData.studentDairyDetails.dairy,
            style: TextStyle(
                color: tGray,
                fontWeight: FontWeight.w400,
                fontSize: isTab(context) ? 8.sp : 10.sp),
          ),
          SizedBox(height: 1.h),
          Container(
            alignment: Alignment.center,
            height: 1.h,
            child: Divider(color: tlightGray, height: 0.5.h, thickness: 0.1.h),
          ),
          SizedBox(height: 1.5.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    Images.TEACHER,
                    scale: isTab(context) ? 2.5 : 4,
                  ),
                  SizedBox(width: 1.w),
                  Text(
                    '${details['teacher_name']}',
                    // "Sai Murali",
                    style: TextStyle(
                        color: tGray,
                        fontWeight: FontWeight.w600,
                        fontSize: isTab(context) ? 9.sp : 11.sp),
                  ),
                ],
              ),
              Text(
                'Submission Date ' +
                    Estu().formatDate('${details['submission_date']}'),
                style: TextStyle(
                    color: tGray,
                    fontWeight: FontWeight.w600,
                    fontSize: isTab(context) ? 8.sp : 10.sp),
              ),
            ],
          ),
          SizedBox(height: 1.h),
        ],
      ),
    );
  }
}
