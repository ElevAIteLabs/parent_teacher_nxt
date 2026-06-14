import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/leaveReports/components/report_card.dart';
import 'package:NXT_School_managment_teacher_parent/views/requestLeave/request_leave.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../constants/imageConstant.dart';
import '../bottomNavigationParent.dart';

class LeaveReports extends StatefulWidget {
  const LeaveReports({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<LeaveReports> createState() => _LeaveReportsState();
}

class _LeaveReportsState extends State<LeaveReports> with WidgetsBindingObserver {
  var leaveDetails;
  var resNok;
  fetchLeavereports() async {
    var response = await UserAPI().getLeaveReports(
        context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        leaveDetails = response['details'];
      });
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    fetchLeavereports();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      fetchLeavereports();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.navigateTo(
            context,
            BottomNavigationParent(
              tabIndexId: 0,
              studntDetails: widget.studntDetails,
            ));
      },
      child: Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          backgroundColor: Colors.white,
          centerTitle: true,
          // leadingWidth: 25,
          elevation: 0,
          titleSpacing: 0,
          title: Text(
            'leave_report'.tr,
            style: TextStyle(
                fontSize: isTab(context) ? 12.sp : 14.sp,
                color: tBlack,
                fontWeight: FontWeight.w600),
          ),

          leading: IconButton(
            onPressed: () {
              Estu.navigateTo(
                  context,
                  BottomNavigationParent(
                    tabIndexId: 0,
                    studntDetails: widget.studntDetails,
                  ));
            },
            icon: Container(
                // margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  scale: 4,
                  color: tPrimaryColor,
                )),
          ),
        ),
        //  backgroundColor: tBackgraundColor,
        //  appBar: AppBar(

        //   centerTitle: true,
        //
        //   backgroundColor:  Colors.white,
        //   leading: GestureDetector(
        //     onTap: () {
        // Estu.navigateTo(
        //     context,
        //     HomeView(
        //       studntDetails: widget.studntDetails,
        //     ));
        //     },
        //     child: Container(
        //       margin: EdgeInsets.all(isTab(context) ? 0.5.h : 1.8.h),
        //       decoration: BoxDecoration(
        //           border: Border.all(color: tlightGray),
        //           borderRadius: BorderRadius.circular(6)),
        //       alignment: Alignment.center,
        //       child: Icon(
        //         Icons.arrow_back_ios_new_rounded,
        //         color: tBlack,
        //         size: isTab(context) ? null : 17,
        //       ),
        //     ),
        //   ),
        //   title: Text(
        //     'leave_report'.tr,
        //     style: TextStyle(
        //         color: tBlack,
        //         fontSize: isTab(context) ? 10.sp : 15.sp,
        //         fontWeight: FontWeight.w600),
        //   ),
        // ),
        body: Column(
          children: [
            resNok == 'NOK'
                ? Align(
                  alignment: Alignment.center,
                  child: Container(
                      height: 30.h,
                      child: Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )),
                )
                : leaveDetails == null
                    ? ListView.builder(
                        itemCount: 2,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  vertical: 8.0, horizontal: 16.0),
                              width: double.infinity,
                              height: 10.h,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          );
                        },
                      )
                    // Align(
                    //     alignment: Alignment.center,
                    //     child: CircularProgressIndicator(
                    //       color: tPrimaryColor,
                    //     ))
                    : Expanded(
                        child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 4.h),
                        itemBuilder: (context, int index) {
                          var leaves = leaveDetails[index];
                          return ReportCard(leaves: leaves);
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(height: isTab(context) ? 1.h : 1.h),
                        itemCount: leaveDetails.length,
                      )),
            SizedBox(height: isTab(context) ? 2.h : 2.h),
            GestureDetector(
              onTap: () {
                Estu.navigateTo(
                    context, RequestLeave(studntDetails: widget.studntDetails));
              },
              child: Container(
                margin: EdgeInsets.symmetric(
                    horizontal: isTab(context) ? 10.w : 15.w),
                height: isTab(context) ? 4.5.h : 5.5.h,
                decoration: BoxDecoration(
                  boxShadow: [tBoxShadow],
                  color: tPrimaryColor,
                  border: Border.all(color: tPrimaryColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  "request_leave".tr,
                  style: TextStyle(
                      color: tWhite,
                      fontWeight: FontWeight.w700,
                      fontSize: isDesktop(context)
                          ? 3.5.sp
                          : isTab(context)
                              ? 10.sp
                              : 13.sp),
                ),
              ),
            ),
            SizedBox(height: isTab(context) ? 5.h : 5.h),
          ],
        ),
      ),
    );
  }
}
