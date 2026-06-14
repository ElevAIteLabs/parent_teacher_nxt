// ignore_for_file: library_prefixes

import 'dart:developer';

// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/views/attendence/attendence.dart';

import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/userApi.dart';
import '../../constants/constants.dart';
// import '../../globalWidgets/button.dart';
// import '../../models/notificationModel.dart' as NOTIFICATION;
import '../../constants/imageConstant.dart';
import '../../responsive.dart';
import '../choose_student_card/choose_studentcard.dart';

class StudentsAttendenceList extends StatefulWidget {
  const StudentsAttendenceList({Key? key}) : super(key: key);

  @override
  State<StudentsAttendenceList> createState() => _StudentsAttendenceListState();
}

class _StudentsAttendenceListState extends State<StudentsAttendenceList> {
  var response;
  var studentDetails;
  var resNok;

  fetchStudentDetails() async {
    response = await UserAPI().getStudentDetails(context);
    if (response['status'] != null && response['status'] == 'OK') {
      setState(() {
        studentDetails = response['details'];
        log('StudentsAttendenceList.......>>>>>>>>>$studentDetails');
      });
    } else {
      setState(() {
        resNok = response['status'];
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    fetchStudentDetails();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: tWhite,
        centerTitle: true,
        title: Text('student_list'.tr,
            style: TextStyle(
                color: tBlack,
                fontSize: isTab(context) ? 13.sp : 16.sp,
                fontWeight: FontWeight.w500)),
        leading: GestureDetector(
          onTap: () {
            Estu.forceNavigateTo(context, StudentCard());
          },
          child: Container(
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
          onWillPop: () async {
            return await Estu.forceNavigateTo(context, StudentCard());
          },
          child: studentDetails == null
              ? resNok != 'NOK'
                  ? Align(
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(
                        color: tPrimaryColor,
                      ))
                  : Center(
                      child: Lottie.asset(
                        Images.NO_DATA_LOTTIE,
                      ),
                    )
              : ListView.builder(
                  itemCount: studentDetails.length,
                  itemBuilder: (context, index) {
                    var students = studentDetails[index];
                    return GestureDetector(
                      onTap: () {
                        Estu.navigateTo(context,
                            Attendence(studentDetails: studentDetails[index]));
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 0.8.h),
                        child: Container(
                          decoration: BoxDecoration(
                              boxShadow: [tBoxShadow],
                              color: tWhite,
                              borderRadius: BorderRadius.circular(10)),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 2.w, horizontal: 1.5.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: CircleAvatar(
                                    radius: isTab(context) ? 18.sp : 23.sp,
                                    backgroundImage: students['profile_photo'],
                                    // AssetImage(Images.PROFILE)
                                  ),
                                ),
                                SizedBox(
                                  width: 2.8.w,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            students['student_name'],
                                            style: TextStyle(
                                                fontSize: isTab(context)
                                                    ? 9.sp
                                                    : 12.sp,
                                                fontWeight: FontWeight.w500,
                                                // fontFamily: 'nonito',
                                                color: tBlack,
                                                fontStyle: FontStyle.normal),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                'class'.tr,
                                                style: TextStyle(
                                                  fontSize: isTab(context)
                                                      ? 7.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'nonito',
                                                  color: tGray,
                                                  fontStyle: FontStyle.normal,
                                                  // color: tprimaryGray
                                                ),
                                              ),
                                              Text(
                                                ' : ${students['student_class']['title']}',
                                                style: TextStyle(
                                                  fontSize: isTab(context)
                                                      ? 7.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'nonito',
                                                  color: tGray,
                                                  fontStyle: FontStyle.normal,
                                                  // color: tprimaryGray
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 0.8.h,
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'section'.tr,
                                            style: TextStyle(
                                              color: tBlack,
                                              fontSize:
                                                  isTab(context) ? 8.sp : 9.sp,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'nonito',
                                              fontStyle: FontStyle.normal,
                                            ),
                                          ),
                                          students['student_section'] != null &&
                                                  students['student_section'] !=
                                                      ''
                                              ? Text(
                                                  ' : ${students['student_section']['section_name']}',
                                                  style: TextStyle(
                                                    color: tBlack,
                                                    fontSize: isTab(context)
                                                        ? 8.sp
                                                        : 9.sp,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'nonito',
                                                    fontStyle: FontStyle.normal,
                                                  ),
                                                )
                                              : Text(
                                                  'section'.tr,
                                                  style: TextStyle(
                                                    color: tBlack,
                                                    fontSize: isTab(context)
                                                        ? 8.sp
                                                        : 9.sp,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'nonito',
                                                    fontStyle: FontStyle.normal,
                                                  ),
                                                ),
                                          Spacer(),
                                          Container(
                                            alignment: Alignment.center,
                                            width: 40.w,
                                            height: 3.3.h,
                                            decoration: BoxDecoration(
                                                color: tPrimaryColor,
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(10.0),
                                                )),
                                            child: Text(
                                              'view_attendence'.tr,
                                              style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: tWhite),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                )),
    );
  }
}
