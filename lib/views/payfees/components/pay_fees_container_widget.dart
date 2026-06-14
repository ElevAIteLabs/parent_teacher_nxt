// ignore_for_file: must_be_immutable

import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import 'partial_payment_card.dart';

class PayFeesContainerWidget extends StatefulWidget {
  var balance;
  var dueDate;
  var totalFee;
  var paidFee;
  PayFeesContainerWidget({
    required this.balance,
    required this.dueDate,
    required this.totalFee,
    required this.paidFee,
    Key? key,
    this.studentDetails,
    this.onlineEnabled,
  }) : super(key: key);
  final studentDetails;
  final onlineEnabled;
  @override
  State<PayFeesContainerWidget> createState() => _PayFeesContainerWidgetState();
}

class _PayFeesContainerWidgetState extends State<PayFeesContainerWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: GestureDetector(
        onTap: () {
          print('here');
          print(widget.balance == 0 && widget.onlineEnabled != true);
        },
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.h),
            decoration: BoxDecoration(
                color: tWhite,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [tBoxShadow]),
            child: Column(
              children: [
                SizedBox(height: isTab(context) ? 1.h : 1.h),
                Text(
                  'balance'.tr,
                  style: TextStyle(
                    color: tBlack,
                    fontSize: isTab(context) ? 13.sp : 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: isTab(context) ? 1.h : 1.h),
                Row(
                  mainAxisAlignment: widget.balance == 0
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹ ' + '${widget.balance}',
                      style: TextStyle(
                        color: tPrimaryColor,
                        fontSize: isTab(context) ? 16.sp : 20.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    widget.balance == 0
                        ? Container()
                        : GestureDetector(
                            onTap: widget.onlineEnabled != true
                                ? () {
                                    showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Container(
                                              child: Text(
                                                  'Online Payment is not available'));
                                        });
                                  }
                                : () {
                                    print('herereeeeee');
                                    // _openCheckout();
                                    // _paymentBottomSheet(
                                    //     context, widget.studentDetails.toString());
                                    showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Container(
                                              child: PartialPaymentCard(
                                            studentDetails:
                                                widget.studentDetails,
                                          ));
                                        });
                                  },
                            child: Container(
                              height: isTab(context) ? 50 : 35,
                              width: MediaQuery.of(context).size.width * 0.3,
                              decoration: BoxDecoration(
                                color: tPrimaryColor,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    spreadRadius: 2,
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  'Pay now',
                                  style: GoogleFonts.nunito(
                                    color: tWhite,
                                    fontSize: isTab(context) ? 10.sp : 14.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
                // SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
                SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'total_fee'.tr,
                            style: TextStyle(
                              color: tGray,
                              fontSize: isTab(context) ? 8.sp : 10.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            ' : ${widget.totalFee}',
                            style: TextStyle(
                              color: tGray,
                              fontSize: isTab(context) ? 8.sp : 10.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'paid_fee'.tr,
                            style: TextStyle(
                              color: tGray,
                              fontSize: isTab(context) ? 8.sp : 10.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            ': ${widget.paidFee}',
                            style: TextStyle(
                              color: tGray,
                              fontSize: isTab(context) ? 8.sp : 10.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: isTab(context) ? 2.h : 2.h,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _paymentBottomSheet(BuildContext context, String studentDetails) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Payment Type',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 2.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      print('herereeeeee');
                      Navigator.pop(context);
                      showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Container(
                                child: PartialPaymentCard(
                              studentDetails: widget.studentDetails,
                            ));
                          });
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                      decoration: BoxDecoration(
                        color: tPrimaryColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            spreadRadius: 2,
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'Partial Payment',
                          style: GoogleFonts.nunito(
                            color: tWhite,
                            fontSize: isTab(context) ? 10.sp : 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      print('herereeeeee');
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
                      decoration: BoxDecoration(
                        color: tPrimaryColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            spreadRadius: 2,
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'Full Payment',
                          style: GoogleFonts.nunito(
                            color: tWhite,
                            fontSize: isTab(context) ? 10.sp : 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Add more content here as needed
            ],
          ),
        );
      },
    );
  }
}
