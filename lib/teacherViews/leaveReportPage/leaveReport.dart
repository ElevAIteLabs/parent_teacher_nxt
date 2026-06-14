import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/leaveReportApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
// import '../../globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import '../../globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import '../../globalWidgets/teacherGlobalWidgets/snackBar.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';
import 'components/rejectBottomsheet.dart';

class LeaveReport extends StatefulWidget {
  @override
  State<LeaveReport> createState() => _LeaveReportState();
}

class _LeaveReportState extends State<LeaveReport> {
  @override
  void initState() {
    super.initState();
    getAllLeaveRequests();
  }

  List leaveRequests = [];
  var isGettingLeaveRequests = false;
  getAllLeaveRequests() async {
    leaveRequests.clear();
    setState(() {
      isGettingLeaveRequests = true;
    });
    var response = await LeaveReportApi().getAllLeaveRequests(context);
    if (response['status'] == 'OK') {
      log('leave request response >>>> $response');
      leaveRequests = response['details'];
      setState(() {
        isGettingLeaveRequests = false;
      });
    } else {
      setState(() {
        isGettingLeaveRequests = false;
      });
    }
  }

  bool leaveStatusLoader = false;
  String leaveReuestId = '';
  String buttonText = '';

  acceptLeaveRequest(String requestId) async {
    setState(() {
      buttonText = 'Accept';
      leaveReuestId = requestId;
      leaveStatusLoader = true;
    });
    Map<String, String> params = {'leave_requests_id': requestId};
    var acceptRes = await LeaveReportApi().acceptLeaveRequest(context, params);
    setState(() {
      leaveStatusLoader = false;
    });
    getAllLeaveRequests();
    if (acceptRes != null && acceptRes['status'] == 'OK') {
      GlobalSnackBar.showSnackBar(context, 'Leave request accepted');
    } else {
      GlobalSnackBar.showSnackBar(context, 'Leave request accepted');
    }
    log('acceptRes >>' + acceptRes.toString());
  }

  rejectLeaveRequest(String requestId, String reason) async {
    Estu.navigateBack(context);
    setState(() {
      buttonText = 'Reject';
      leaveReuestId = requestId;
      leaveStatusLoader = true;
    });
    Map<String, String> params = {
      'leave_requests_id': requestId,
      'rejection_reason': reason
    };
    var acceptRes = await LeaveReportApi().rejectLeaveRequest(context, params);
    setState(() {
      leaveStatusLoader = false;
    });
    getAllLeaveRequests();
    if (acceptRes != null && acceptRes['status'] == 'OK') {
      GlobalSnackBar.showSnackBar(context, 'Leave request Rejected');
    } else {
      GlobalSnackBar.showSnackBar(context, 'Leave request Rejected');
    }
    log('rejectRes >>' + acceptRes.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,

        leading: LeadingIcon(),
        // leading: GestureDetector(
        //   onTap: () {
        //     Estu.forceNavigateTo(context, HomePageView());
        //   },
        //   child: Container(
        //     margin: EdgeInsets.all(12),
        //     decoration: BoxDecoration(
        //         borderRadius: BorderRadius.circular(4),
        //         border: Border.all(color: tGray, width: 1)),
        //     child: Icon(
        //       Icons.keyboard_arrow_left,
        //       color: tBlack,
        //       size: isTab(context) ? 20 : 30,
        //     ),
        //   ),
        // ),
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "leave_report".tr,
          style: GoogleFonts.nunito(
              color: tlightblack,
              fontWeight: FontWeight.bold,
              fontSize: isTab(context) ? 10.sp : 14.sp),
        ),
      ),
      body: isGettingLeaveRequests
          ? ListView.builder(
              itemCount: 5,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    margin:
                        EdgeInsets.symmetric(vertical: 1.h, horizontal: 16.0),
                    width: double.infinity,
                    height: 15.h,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8)),
                  ),
                );
              },
            )
          : leaveRequests.isEmpty
              ? Center(
                  child: Lottie.asset(
                    width: 62.w,
                    Images.NO_DATA_LOTTIE,
                  ),
                )
              : WillPopScope(
                  onWillPop: () {
                    return Estu.forceNavigateTo(
                        context,
                        BottomNavigation(
                          tabIndexId: 0,
                        ));
                  },
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 1.3.h);
                    },
                    itemCount: leaveRequests.length,
                    itemBuilder: (context, index) {
                      var studentDetails = leaveRequests[index];
                      return CardWidget(
                        child: Column(
                          children: [
                            SizedBox(height: 1.h),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 3.w, vertical: 3),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 55,
                                    width: 55,
                                    child: ClipOval(
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            '${studentDetails['student_profile_photo']}',
                                        progressIndicatorBuilder:
                                            (context, url, progress) {
                                          return CircularProgressIndicator(
                                            color: tPrimaryColor,
                                          );
                                        },
                                        errorWidget: (context, url, error) {
                                          return Icon(
                                            Icons.person,
                                            color: Colors.grey,
                                          );
                                        },
                                        fit: BoxFit
                                            .cover, // Ensures the image fills the container properly
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 2.w),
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
                                              "${studentDetails['student_name']}",
                                              style: GoogleFonts.nunito(
                                                color: tlightblack,
                                                fontSize: isTab(context)
                                                    ? 8.sp
                                                    : 13.sp,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            // Container(
                                            //   child: Text(
                                            //     "${studentDetails['student_class']} ${studentDetails['student_section']}",
                                            //     style: GoogleFonts.nunito(
                                            //       fontWeight: FontWeight.w700,
                                            //       fontSize: isTab(context)
                                            //           ? 6.sp
                                            //           : 9.sp,
                                            //       color: tPrimaryColor,
                                            //     ),
                                            //   ),
                                            // ),
                                          ],
                                        ),
                                        Container(
                                          child: Text(
                                            "Class : " +
                                                "${studentDetails['student_class']} ${studentDetails['student_section']}",
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w700,
                                              fontSize:
                                                  isTab(context) ? 6.sp : 9.sp,
                                              color: tPrimaryColor,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 6,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "roll_no".tr +
                                                  " :" +
                                                  "${studentDetails['role_number']}",
                                              style: GoogleFonts.nunito(
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 6.sp
                                                    : 9.sp,
                                                color: tPrimaryColor,
                                              ),
                                            ),
                                            // Text(
                                            //   "${Estu().monthDateFormat(studentDetails['from_date'])} to ${Estu().monthDateFormat(studentDetails['to_date'])}",
                                            //   style: GoogleFonts.nunito(
                                            //     fontWeight: FontWeight.w500,
                                            //     fontSize: isTab(context)
                                            //         ? 6.sp
                                            //         : 10.sp,
                                            //     color: tGray,
                                            //   ),
                                            // ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              height: 2.h,
                              color: tDivider,
                              thickness: 1.5,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 5),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Leave reason : ${studentDetails['leave_reason']}.",
                                  style: GoogleFonts.nunito(
                                    color: tlightblack,
                                    fontSize: isTab(context) ? 8.sp : 10.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 4.w),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "From Date : ${studentDetails['from_date']}",
                                    style: GoogleFonts.nunito(
                                      color: tlightblack,
                                      fontSize: isTab(context)
                                          ? 8.sp
                                          : isDesktop(context)
                                              ? 3.5.sp
                                              : 10.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                  Text(
                                    "To Date : ${studentDetails['to_date']}",
                                    style: GoogleFonts.nunito(
                                      color: tlightblack,
                                      fontSize: isTab(context)
                                          ? 8.sp
                                          : isDesktop(context)
                                              ? 3.5.sp
                                              : 10.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.start,
                                  )
                                ],
                              ),
                            ),
                            studentDetails['leave_requests_status'] == 3
                                ? Divider(
                                    height: 2.h,
                                    color: tDivider,
                                    thickness: 1.5,
                                  )
                                : Container(),
                            studentDetails['leave_requests_status'] == 3
                                ? Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        SizedBox(
                                          width: 40.w,
                                          height: 40,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: studentDetails[
                                                              'leave_requests_status'] !=
                                                          2 &&
                                                      studentDetails[
                                                              'leave_requests_status'] !=
                                                          1
                                                  ? tred
                                                  : tred.withOpacity(0.3),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            onPressed: () {
                                              if (studentDetails[
                                                      'leave_requests_status'] ==
                                                  3) {
                                                // log('${studentDetails['leave_requests_id']}');
                                                // acceptLeaveRequest('${studentDetails['leave_requests_id']}');
                                                if (!leaveStatusLoader) {
                                                  showModalBottomSheet(
                                                    context: context,
                                                    isScrollControlled: true,
                                                    enableDrag: true,
                                                    isDismissible: true,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.only(
                                                              topLeft: Radius
                                                                  .circular(10),
                                                              topRight: Radius
                                                                  .circular(
                                                                      10)),
                                                    ),
                                                    builder: (context) {
                                                      return Padding(
                                                        padding: MediaQuery.of(
                                                                context)
                                                            .viewInsets,
                                                        child: Container(
                                                          child: Wrap(
                                                            children: [
                                                              RejectBottomsheet(
                                                                rejectRequest:
                                                                    rejectLeaveRequest,
                                                                requestId:
                                                                    '${studentDetails['leave_requests_id']}',
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                } else {
                                                  GlobalSnackBar.showSnackBar(
                                                      context, 'Please wait..');
                                                }
                                              }
                                              // else {
                                              //   GlobalSnackBar.showSnackBar(
                                              //       context, 'Alredy Rejected');
                                              // }
                                            },
                                            child: buttonText == 'Reject' &&
                                                    leaveStatusLoader &&
                                                    leaveReuestId ==
                                                        '${studentDetails['leave_requests_id']}'
                                                ? SpinKitThreeBounce(
                                                    color: tWhite,
                                                    size: 20,
                                                  )
                                                : Text(
                                                    studentDetails[
                                                                'leave_requests_status'] !=
                                                            2
                                                        ? 'Reject'
                                                        : 'Rejected',
                                                    style: TextStyle(
                                                      color: tWhite,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 1.5.w,
                                        ),
                                        SizedBox(
                                          width: 40.w,
                                          height: 40,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: studentDetails[
                                                              'leave_requests_status'] !=
                                                          2 &&
                                                      studentDetails[
                                                              'leave_requests_status'] !=
                                                          1
                                                  ? tPrimaryColor
                                                  : tPrimaryColor
                                                      .withOpacity(0.3),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            onPressed: () {
                                              if (studentDetails[
                                                      'leave_requests_status'] ==
                                                  3) {
                                                if (!leaveStatusLoader) {
                                                  log('${studentDetails['leave_requests_id']}');
                                                  acceptLeaveRequest(
                                                      '${studentDetails['leave_requests_id']}');
                                                } else {
                                                  GlobalSnackBar.showSnackBar(
                                                      context, 'Please wait');
                                                }
                                              }
                                              //  else {
                                              //   GlobalSnackBar.showSnackBar(
                                              //       context, 'Alredy Accepted');
                                              // }
                                            },
                                            child: buttonText == 'Accept' &&
                                                    leaveStatusLoader &&
                                                    leaveReuestId ==
                                                        '${studentDetails['leave_requests_id']}'
                                                ? SpinKitThreeBounce(
                                                    color: tWhite,
                                                    size: 20,
                                                  )
                                                : Text(
                                                    studentDetails[
                                                                'leave_requests_status'] !=
                                                            1
                                                        ? 'Accept'
                                                        : 'Accepted',
                                                    style: TextStyle(
                                                      color: tWhite,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : Container(),
                            // SizedBox(height: 1.h),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
