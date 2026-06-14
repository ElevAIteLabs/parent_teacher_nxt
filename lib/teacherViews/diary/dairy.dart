// import 'dart:html';

// ignore_for_file: must_be_immutable

import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/dairyApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/components/classWiseSubjectsDiary.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/writeDiary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../globalWidgets/teacherGlobalWidgets/snackBar.dart';
import '../checkDiary/checkDiary.dart';

class Diary extends StatefulWidget {
  Diary({Key? key, required this.isInCLassDetails}) : super(key: key);
  bool isInCLassDetails = false;
  @override
  State<Diary> createState() => _DiaryState();
}

class _DiaryState extends State<Diary> {
  List<String> list = [
    'X',
    'IX',
    'VIII',
    'VII',
    'VI',
    'V',
  ];
  DateTime? pickedDate;
  getDateformate(date) {
    var createDate = DateFormat('dd MMMM yyyy').format(DateTime.parse(date));

    return createDate;
  }

  DateTime dairyDate = DateTime.now();
  @override
  void initState() {
    super.initState();
    getDairyDetails();
  }

  List detailsList = [];
  bool isGettingDairyList = false;

  getDairyDetails() async {
    setState(() {
      isGettingDairyList = true;
    });
    var dairyListRes;
    if (widget.isInCLassDetails) {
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

  // DateTime pickDate = DateTime.now();

  dispayDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: dairyDate,
      firstDate: DateTime.utc(2023),
      lastDate: DateTime.now(),
      confirmText: 'Ok',
      cancelText: 'Cancel',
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
    );
    if (pickedDate != null) {
      setState(() {
        dairyDate = pickedDate;
      });
      getDairyDetails();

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
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        leading: LeadingIcon(),
        automaticallyImplyLeading: false,
        backgroundColor: tWhite,
        title: Text(
          'diary'.tr,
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
                left: isTab(context) ? 15 : 15, right: isTab(context) ? 5 : 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${getTodayOrNot(dairyDate)}, ${Estu().formatDate(dairyDate)}',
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
            height: isTab(context) ? 2.h : 1.h,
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
            child: isGettingDairyList
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: ListView.builder(
                      itemCount: 3,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 12.0),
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
                    ),
                  )
                : detailsList.isEmpty
                    ?Center(
                    child: Lottie.asset(
                      width:62.w,
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
                    : Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: ListView.builder(
                          itemCount: detailsList.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: isTab(context) ? 1.h : 1.h,
                                  horizontal: isTab(context) ? 0.5.h : 0.4.w),
                              child: widget.isInCLassDetails
                                  ? classWiseDairyWidget(detailsList[index])
                                  : CardWidget(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                isTab(context) ? 3.w : 3.w,
                                            vertical:
                                                isTab(context) ? 2.h : 2.h),
                                        child: Column(
                                          children: [
                                            ClassWiseSubjectsDiary(
                                              classList: detailsList[index],
                                            ),
                                            Divider(
                                              color: tDivider,
                                              thickness: 1.3,
                                              height:
                                                  isTab(context) ? 4.h : 4.h,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                Container(
                                                  height: isTab(context)
                                                      ? 6.h
                                                      : 6.h,
                                                  width: isTab(context)
                                                      ? 40.w
                                                      : 40.w,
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
                                                    bottonText: 'Write diary',
                                                    borderRadius: 5.0,
                                                    onTap: (startLoading,
                                                        stopLoading,
                                                        btnState) async {
                                                      if (detailsList[index]
                                                          ['edit']) {
                                                        GlobalSnackBar.showSnackBar(
                                                            context,
                                                            'Diary already submitted');
                                                      } else {
                                                        Estu.navigateTo(
                                                          context,
                                                          WriteDiary(
                                                            getDetails:
                                                                getDairyDetails,
                                                            isFromDairy: true,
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
                                                  width: isTab(context)
                                                      ? 1.5.w
                                                      : 1.5.w,
                                                ),
                                                Container(
                                                  height: isTab(context)
                                                      ? 6.h
                                                      : 6.h,
                                                  width: isTab(context)
                                                      ? 40.w
                                                      : 40.w,
                                                  child: Button(
                                                    borderSide: BorderSide(
                                                      color: tPrimaryColor,
                                                    ),
                                                    color: tWhite,
                                                    textcolor: tPrimaryColor,
                                                    bottonText: 'Check diary',
                                                    borderRadius: 5.0,
                                                    onTap: (startLoading,
                                                        stopLoading,
                                                        btnState) async {
                                                      if (detailsList[index]
                                                          .containsKey(
                                                              'dairy_details')) {
                                                        Estu.navigateTo(
                                                            context,
                                                            CheckDiary(
                                                              isFromDairy: true,
                                                              dairyId:
                                                                  '${detailsList[index]['dairy_details']['id']}',
                                                            ));
                                                      } else {
                                                        GlobalSnackBar.showSnackBar(
                                                            context,
                                                            'Diary not submitted');
                                                      }
                                                    },
                                                  ),
                                                )
                                         
                                         
                                              ],
                                            ),
                                            SizedBox(
                                              height: isTab(context)
                                                  ? 0.5.h
                                                  : 0.0.h,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                            );
                          },
                        ),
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
    );
  }

  Widget classWiseDairyWidget(details) {
    return Container(
      decoration: BoxDecoration(
          color: tWhite,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [tBoxShadow]),
      padding: EdgeInsets.symmetric(
          vertical: isTab(context) ? 1.h : 1.h,
          horizontal: isTab(context) ? 3.w : 3.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${details['subject']}',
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
                      isFromDairy: true,
                      dairyId: '${details['id']}',
                    ),
                  );
                },
                child: Container(
                  // width: 10.h,
                  // height: 4.h,
                  padding: EdgeInsets.symmetric(
                      horizontal: isTab(context) ? 3.w : 3.w,
                      vertical: isTab(context) ? 0.9.h : 0.9.h),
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
          SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
          Text(
            '${details['dairy']}',
            // dairyListData.studentDairyDetails.dairy,
            style: TextStyle(
                color: tGray,
                fontWeight: FontWeight.w400,
                fontSize: isTab(context) ? 8.sp : 10.sp),
          ),
          SizedBox(height: isTab(context) ? 1.h : 1.h),
          Container(
            alignment: Alignment.center,
            height: 1.h,
            child: Divider(
                color: tlightGray,
                height: isTab(context) ? 0.5.h : 0.5.h,
                thickness: 0.1.h),
          ),
          SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    Images.TEACHER,
                    scale: isTab(context) ? 2.5 : 4,
                  ),
                  SizedBox(width: isTab(context) ? 1.w : 1.w),
                  Text(
                    '${details['teacher_details']['name']}',
                    overflow:TextOverflow.ellipsis,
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
          SizedBox(height: isTab(context) ? 1.h : 1.h),
        ],
      ),
    );
  }
}
