import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

// ignore: must_be_immutable
class PayFeeCard extends StatefulWidget {
  PayFeeCard({
    required this.dueDate,
    required this.tutionFee,
    required this.index,
    required this.tutionFeePeriod,
    required this.paidStatus,
    required this.studentId,
    required this.payFeeId,
    required this.studentDetails,
    Key? key,
  }) : super(key: key);
  var tutionFeePeriod;
  var tutionFee;
  var dueDate;
  int index;
  var paidStatus;
  var studentId;
  var payFeeId;
  var studentDetails;
  @override
  State<PayFeeCard> createState() => _PayFeeCardState();
}

class _PayFeeCardState extends State<PayFeeCard> {
  bool isPaid = false;
  var razorpayRes;
  var razorpayKeysNOK;
  var razorpayKeys;
  fetchRazorpayKeys() async {
    razorpayRes =
        await UserAPI().getRazorpayKeys(context, widget.studentId.toString());
    if (razorpayRes['status'] == 'OK') {
      setState(() {
        razorpayKeys = razorpayRes['details'];
      });
      print('sfsgdfgdf${razorpayKeys}');
    } else {
      setState(() {
        razorpayKeysNOK = razorpayRes['status'];
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchRazorpayKeys();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.index == 2
                      ? '${widget.tutionFeePeriod}'
                      : '${widget.tutionFeePeriod}',
                  style: TextStyle(
                    color: tBlack,
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                // GestureDetector(
                //   onTap: () {
                //     showModalBottomSheet(
                //         context: context,
                //         isScrollControlled: true,
                //         enableDrag: true,
                //         isDismissible: true,
                //         shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(15.0),
                //         ),
                //         builder: (context) {
                //           return Padding(
                //             padding: MediaQuery.of(context).viewInsets,
                //             child: PayNowBottomSheet(
                //                 feeDetails: widget.tutionFee,
                //                 payFeeId: widget.payFeeId,
                //                 studentId: widget.studentId,
                //                 razorpayKeys: razorpayKeys,
                //                 studentDetails: widget.studentDetails),
                //           );
                //         });
                //   },
                // child: Container(
                //   // width: 10.h,
                //   height: isTab(context) ? 4.5.h :  4.5.h,
                //   padding: EdgeInsets.symmetric(horizontal: 3.w),
                //   decoration: BoxDecoration(
                //     boxShadow: widget.index == 2 ? null : [tBoxShadow],
                //     color: widget.index == 2 ? tWhite : tPrimaryColor,
                //     border: widget.index == 2
                //         ? Border.all(color: tPrimaryColor)
                //         : null,
                //     borderRadius: BorderRadius.circular(6),
                //   ),
                //   alignment: Alignment.center,
                //   child: Text(
                //     widget.paidStatus == true ? "paid".tr : "pay_now".tr,
                //     style: TextStyle(
                //         color: widget.index == 2 ? tPrimaryColor : tWhite,
                //         fontWeight: widget.index == 2
                //             ? FontWeight.w700
                //             : FontWeight.w500,
                //         fontSize: isDesktop(context)
                //             ? 3.5.sp
                //             : isTab(context)
                //                 ? 10.sp
                //                 : 12.sp),
                //   ),
                // ),
                // ),
                widget.paidStatus == true
                    ? Container(
                        // width: 10.h,
                        height: isTab(context) ? 4.5.h : 4.5.h,
                        padding: EdgeInsets.symmetric(horizontal: 3.w),
                        decoration: BoxDecoration(
                          boxShadow: widget.index == 2 ? null : [tBoxShadow],
                          color: widget.index == 2 ? tWhite : tPrimaryColor,
                          border: widget.index == 2
                              ? Border.all(color: tPrimaryColor)
                              : null,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          widget.paidStatus == true ? "paid".tr : "pay_now".tr,
                          style: TextStyle(
                              color: widget.index == 2 ? tPrimaryColor : tWhite,
                              fontWeight: widget.index == 2
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              fontSize: isDesktop(context)
                                  ? 3.5.sp
                                  : isTab(context)
                                      ? 10.sp
                                      : 12.sp),
                        ),
                      )
                    : Container()
              ],
            ),
            SizedBox(height: isTab(context) ? 1.h : 1.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹ ${widget.tutionFee}',
                  style: TextStyle(
                    color: tGray,
                    fontSize: isTab(context) ? 12.sp : 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'due_on'.tr,
                      style: TextStyle(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      ' ${widget.dueDate}',
                      style: TextStyle(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ));
  }
}
