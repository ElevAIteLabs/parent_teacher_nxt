import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

class ReportCard extends StatefulWidget {
  ReportCard({
    this.leaveDetails,
    Key? key,
    this.leaves,
  }) : super(key: key);
  final leaveDetails;
  final leaves;

  @override
  State<ReportCard> createState() => _ReportCardState();
}

class _ReportCardState extends State<ReportCard> {
  bool isRejected = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: tWhite,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [tBoxShadow]),
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.w),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.leaves['leaveType']['title'].toString(),
                      style: TextStyle(
                        color: tPrimaryColor,
                        fontSize: isTab(context) ? 10.sp : 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 3.w, vertical: 0.6.h),
                      decoration: BoxDecoration(
                        // boxShadow: isRejected ? [tBoxShadow] : null,
                        color: tWhite,
                        border: Border.all(
                            color: isRejected ? tredcolor : tPrimaryColor),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        getLeaveStatus(widget.leaves['leave_requests_status']),

                        // isRejected ? "rejected".tr : "approved".tr ,
                        style: TextStyle(
                            color: isRejected ? tredcolor : tPrimaryColor,
                            fontWeight: FontWeight.w500,
                            fontSize: isTab(context) ? 10.sp : 13.sp),
                      ),
                    ),
                    // GestureDetector(
                    //   onTap: () {
                    //     setState(() {
                    //       isRejected = !isRejected;
                    //     });
                    //   },
                    //   child:
                    //   Container(
                    //     padding: EdgeInsets.symmetric(
                    //         horizontal: 3.w, vertical: 0.6.h),
                    //     decoration: BoxDecoration(
                    //       // boxShadow: isRejected ? [tBoxShadow] : null,
                    //       color: tWhite,
                    //       border: Border.all(
                    //           color: isRejected ? tredcolor : tPrimaryColor),
                    //       borderRadius: BorderRadius.circular(6),
                    //     ),
                    //     alignment: Alignment.center,
                    //     child: Text(

                    //     getLeaveStatus(widget.leaves['status']),

                    //       // isRejected ? "rejected".tr : "approved".tr ,
                    //       style: TextStyle(
                    //           color: isRejected ? tredcolor : tPrimaryColor,
                    //           fontWeight: FontWeight.w500,
                    //           fontSize: isTab(context) ? 10.sp : 13.sp),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                SizedBox(height: 1.5.h),
                Text(
                  widget.leaves['leave_reason'].toString(),
                  // "I am not in a condition to come to the school since I am suffering from fever.",
                  style: TextStyle(
                      color: tGray,
                      fontWeight: FontWeight.w600,
                      fontSize: isTab(context) ? 9.sp : 11.sp),
                ),
                  SizedBox(height: 1.5.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                   'From :'+   widget.leaves['from_date'].toString(),
                      // "I am not in a condition to come to the school since I am suffering from fever.",
                      style: TextStyle(
                          color: tGray,
                          fontWeight: FontWeight.w500,
                          fontSize: isTab(context) ? 9.sp : 11.sp),
                    ),
                    Text(
                 'To :'+     widget.leaves['to_date'].toString(),
                      // "I am not in a condition to come to the school since I am suffering from fever.",
                      style: TextStyle(
                          color: tGray,
                          fontWeight: FontWeight.w500,
                          fontSize: isTab(context) ? 9.sp : 11.sp),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 1.h),
          if (isRejected)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.center,
                  height: 1.h,
                  child: Divider(
                      color: tLightGray, height: 0.5.h, thickness: 0.1.h),
                ),
                SizedBox(height: 1.5.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                  child: Text(
                    // ignore: unnecessary_null_comparison
                    "rejected_reason".tr + widget.leaves['rejection_reason'] !=
                                null &&
                            widget.leaves['rejection_reason'] != ''
                        ? widget.leaves['rejection_reason'].toString()
                        : "Reason is not acceptable",
                    style: TextStyle(
                        color: tGray,
                        fontWeight: FontWeight.w500,
                        fontSize: isTab(context) ? 9.sp : 11.sp),
                  ),
                ),
                SizedBox(height: 1.h),
              ],
            ),
        ],
      ),
    );
  }
}

getLeaveStatus(int status) {
  switch (status) {
    case STATUS_ACCEPTED:
      return 'Approved';
    case STATUS_REJECT:
      return 'Rejected';
    case STATUS_PENDING:
      return 'Pending';

    default:
      return 'Pending';
  }
}
