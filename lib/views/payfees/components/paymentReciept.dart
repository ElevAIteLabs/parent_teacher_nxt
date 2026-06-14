import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../feesPaymentPage.dart';

// ignore: must_be_immutable
class PaymentReciept extends StatefulWidget {
  var paymentTotal;
  var paymentDate;
  var paymentRefNumber;
  var payNowId;
  PaymentReciept({
    required this.paymentDate,
    required this.paymentRefNumber,
    required this.paymentTotal,
    required this.payNowId,
    Key? key,
    this.studntDetails,
  }) : super(key: key);
  final studntDetails;
  @override
  State<PaymentReciept> createState() => _PaymentRecieptState();
}

class _PaymentRecieptState extends State<PaymentReciept> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.forceNavigateTo(
            context,
            FeesPaymentPage(
              studntDetails: widget.studntDetails,
            ));
      },
      child: Scaffold(
        appBar:
            // globalAppBar(context, "Fees reciept"),
            AppBar(
          backgroundColor: tWhite,
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              // Estu.navigateBack(context);

              Estu.forceNavigateTo(
                  context,
                  FeesPaymentPage(
                    studntDetails: widget.studntDetails,
                  ));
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
          title: Text(
            'Fees reciept',
            style: TextStyle(
                color: tBlack,
                fontSize: isTab(context) ? 11.sp : 14.sp,
                fontWeight: FontWeight.w600),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 4.h),
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 5.w),
                    height: MediaQuery.of(context).size.height * 0.6,
                    // width: MediaQuery.of(context).size.width * 0.6,
                    padding: EdgeInsets.symmetric(horizontal: 2.w),
                    decoration: BoxDecoration(
                        // color: tredcolor,
                        // boxShadow: [tBoxShadow],
                        image: DecorationImage(
                            image: AssetImage(Images.SUBTRACT),
                            fit: BoxFit.fill)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 3.h),
                        Text(
                          'Payment Success!',
                          style: TextStyle(
                            color: tBlack,
                            fontSize: isTab(context) ? 11.sp : 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Your payment has been successfully done.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: tBlack,
                            fontSize: isTab(context) ? 9.sp : 10.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Divider(
                          color: tBlack.withOpacity(0.16),
                          indent: 2.w,
                          endIndent: 2.w,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'total_payment'.tr,
                          style: TextStyle(
                            color: tBlack,
                            fontSize: isTab(context) ? 9.sp : 11.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          '₹ ${widget.paymentTotal}',
                          style: TextStyle(
                            color: tBlack,
                            fontSize: isTab(context) ? 14.sp : 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                flex: 5,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.5.w, vertical: 1.5.h),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: tlightGray),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'ref_number'.tr,
                                        style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 7.sp : 10.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(height: 1.h),
                                      Text(
                                        '${widget.paymentRefNumber}',
                                        style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 8.sp : 10.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                flex: 5,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 2.w, vertical: 1.5.h),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: tlightGray),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'payment_time'.tr,
                                        style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 7.sp : 10.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(height: 1.h),
                                      Text(
                                        '${widget.paymentDate}',
                                        style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 8.sp : 10.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Divider(
                          color: tBlack.withOpacity(0.16),
                          indent: 2.w,
                          endIndent: 2.w,
                        ),
                        SizedBox(height: 2.h),
                        GestureDetector(
                          onTap: () async {
                            // SharedPreferences sharedPrefs =
                            //     await SharedPreferences.getInstance();
                            // launch(apiBaseUrl +
                            //     DOWNLOAD_FEE_PAY_RECEIPT +
                            //     sharedPrefs.getString('authCode')! +
                            //     '&id=' +
                            //     '${widget.payNowId}');
                            Estu.forceNavigateTo(
                                context,
                                FeesPaymentPage(
                                    studntDetails: widget.studntDetails));
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 10.w : 13.w),
                            // height: isTab(context) ? 4.5.h : 5.h,
                            padding: EdgeInsets.symmetric(vertical: 1.h),
                            decoration: BoxDecoration(
                              boxShadow: [tBoxShadow],
                              color: tPrimaryColor,
                              border: Border.all(color: tPrimaryColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Image.asset(
                                //   Images.DOWNLOAD_RECIEPT,
                                //   scale: isTab(context) ? 3 : 4,
                                // ),
                                // SizedBox(width: 2.w),
                                Text(
                                  // "get_pdf_receipt".tr,
                                  'Done',
                                  style: TextStyle(
                                      color: tWhite,
                                      fontWeight: FontWeight.w700,
                                      fontSize: isDesktop(context)
                                          ? 3.5.sp
                                          : isTab(context)
                                              ? 10.sp
                                              : 12.sp),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned.fill(
                    top: -30,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        decoration: BoxDecoration(boxShadow: [
                          BoxShadow(
                            color: Color(0x1e000000),
                            blurRadius: 6,
                            offset: Offset(0, 5),
                          )
                        ], shape: BoxShape.circle),
                        child: CircleAvatar(
                          backgroundColor: tWhite,
                          radius: isTab(context) ? 40 : 25,
                          child: CircleAvatar(
                            backgroundColor: tGreen,
                            radius: 12,
                            child: Icon(
                              Icons.check,
                              color: tWhite,
                              size: 15,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
