import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

// ignore: must_be_immutable
class PayFeeHistoryCard extends StatelessWidget {
  PayFeeHistoryCard({
    required this.dueDate,
    required this.tuitionFee,
    required this.summary,
    required this.tranId,
    required this.index,
    required this.isPaymentFailed,
    required this.tuitionFeePeriod,
    required this.statusConstant,
    Key? key,
  }) : super(key: key);
  var summary;
  var tuitionFee;
  var tuitionFeePeriod;
  var tranId;
  int index;
  var dueDate;
  var isPaymentFailed;
  var statusConstant;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: isTab(context) ? 1.h : 1.h),
              Text(
                "transaction_id".tr + ': $tranId',
                style: TextStyle(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
              Container(
                width: MediaQuery.of(context).size.width * 0.45,
                child: Text(
                  'summary'.tr + ': $summary',
                  maxLines: 2,
                  style: TextStyle(
                    color: tGray,
                    fontSize: isTab(context) ? 8.sp : 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
              Text(
                '₹ $tuitionFee',
                style: TextStyle(
                  color: tGray,
                  fontSize: isTab(context) ? 12.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                // width: 10.h,
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),

                // height: 5.h,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: getStatusColors(statusConstant),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                alignment: Alignment.center,
                child: Text(
                  getFeeStatus(statusConstant),
                  // isPaymentFailed || index == 1 ? "failed".tr : "paid".tr,
                  style: TextStyle(
                      color: getStatusColors(statusConstant),
                      fontWeight: FontWeight.w700,
                      fontSize: isDesktop(context)
                          ? 3.5.sp
                          : isTab(context)
                              ? 10.sp
                              : 12.sp),
                ),
              ),
              SizedBox(height: isTab(context) ? 6.h : 6.h),
              Text(
                '$dueDate',
                style: TextStyle(
                  color: tGray,
                  fontSize: isTab(context) ? 8.sp : 10.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

getFeeStatus(int status) {
  switch (status) {
    case status_failed:
      return 'Failed';
    case status_pending:
      return 'Pending';
    case status_success:
      return 'Success';

    default:
      return 'Pending';
  }
}

getStatusColors(int status) {
  switch (status) {
    case status_failed:
      return tredcolor;
    case status_pending:
      return tBlue;
    case status_success:
      return tGreen;

    default:
      return 'Pending';
  }
}
