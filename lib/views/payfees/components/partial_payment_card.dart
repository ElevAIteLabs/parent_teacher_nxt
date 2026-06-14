import 'dart:convert';
import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/imageConstant.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../globalWidgets/button.dart';
import '../../../responsive.dart';
import 'partial_payment_bottomsheet.dart';
import 'paymentReciept.dart';

class PartialPaymentCard extends StatefulWidget {
  const PartialPaymentCard(
      {super.key, this.isAlreadyRegistered, required this.studentDetails});
  final isAlreadyRegistered;
  final Map<String, dynamic> studentDetails;
  @override
  State<PartialPaymentCard> createState() => _PartialPaymentCardState();
}

class _PartialPaymentCardState extends State<PartialPaymentCard> {
  // late Razorpay _razorpay;
  var feedetails;
  var dataNOK;
  var razorOrderId;
  var amount;
  getFeeDetailsData() async {
    var res = await UserAPI().getFeeStructureDetails(
        context, widget.studentDetails['student_id'].toString());
    log('message' + res.toString());
    if (res['status'] == 'OK') {
      setState(() {
        feedetails = res['data'];
      });
      print('feedetails>>>>>>>>>>>>>>>$feedetails');
    } else {
      setState(() {
        dataNOK = res["status"];
      });
    }
    print('Student Details' + widget.studentDetails['student_id'].toString());
  }

  var checkDetails;
  var resNOK;
  fetchCheck() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    var check =
        await UserAPI().checkApi(sharedPrefs.getString('authCode').toString());
    print(check);
    if (check != null && check['status'] == 'OK') {
      setState(() {
        checkDetails = check['detail'];
      });
    } else {
      setState(() {
        resNOK = check['status'];
      });
    }
  }

  void initState() {
    getFeeDetailsData();
    fetchCheck();
    super.initState();
    // _razorpay = Razorpay();
    // _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    // _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    // _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    // _razorpay.clear();
    super.dispose();
  }

  String? razorPaymentId;
  String? paymentSignature;
  // void _handlePaymentSuccess(PaymentSuccessResponse response) async {
  //   // Handle successful payment here
  //   print('hereee success>>>');
  //   Get.snackbar('Payment Success', 'Payment ID: ${response.paymentId}');
  //   setState(() {
  //     razorPaymentId = response.paymentId;
  //     paymentSignature = response.signature;
  //   });
  //   print('PAYMENT ID>>>>');
  //   print(response.paymentId);
  //   print('PAYMENT SU+IGNATURE>>');
  //   print(response.signature);
  //   print("PAYMENT SUCCESSSSSSS>>>>>>>>>>>>>");
  //   // Navigator.pop(context);
  //   var capturePayRes = await UserAPI().getCapturePaymentApi(context,
  //       razorOrderId.toString(), razorPaymentId.toString(), amount.toString());
  //   if (capturePayRes != null && capturePayRes['status'] == 'OK') {
  //     print("OKkkkkkkkkkkkkkkkkkkkkkk");
  //     print("OK");
  //     print('herereeeeee');
  //     print('capturePayRes_______________________________$capturePayRes');
  //     Navigator.pop(context);
  //     // Estu.navigateTo(
  //     //     context, PaymentDoneScreen(studntDetails: widget.studentDetails));
  //     Estu.navigateTo(
  //         context,
  //         PaymentReciept(
  //           studntDetails: widget.studentDetails,
  //           payNowId: 'ID',
  //           paymentDate: "today",
  //           paymentRefNumber: '11223545',
  //           paymentTotal: amount / 100,
  //         ));
  //   } else {
  //     Estu.createAlert(context, 'Oops', capturePayRes['error'].toString());
  //   }

  //   // Estu.navigateTo(
  //   //     context,
  //   //     Container(
  //   //       color: tWhite,
  //   //       child: Center(child: Text('SUccesss paymeny')),
  //   //     ));
  // }

  // void _handlePaymentError(PaymentFailureResponse response) {
  //   // Handle payment failure here
  //   print('hereee error>>>');

  //   Get.snackbar('Payment Failed', 'Error: ${response.message}');
  //   Navigator.pop(context);
  // }

  // void _handleExternalWallet(ExternalWalletResponse response) {
  //   // Handle external wallet here
  //   Get.snackbar('External Wallet', 'Wallet Name: ${response.walletName}');
  //   Navigator.pop(context);
  // }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        return Future.value(false);
      },
      child: Dialog(
        insetPadding: EdgeInsets.all(10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        elevation: 0.0,
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 2.w),
          decoration: ShapeDecoration(
            color: tWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Fee Structure',
                style: GoogleFonts.nunito(
                  fontSize: isTab(context) ? 10.sp : 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
              feedetails == null
                  ? ListView.builder(
                      itemCount: 2,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return FittedBox(
                            fit: BoxFit.fill, child: ListTileShimmer());
                      })
                  : dataNOK == "NOK"
                      ? Center(
                          child: Lottie.asset(
                            Images.NO_DATA_LOTTIE,
                          ),
                        )
                      : Column(
                          children: [
                            ListView.builder(
                              itemCount: feedetails.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                var feeData = feedetails[index];
                                return GestureDetector(
                                  onTap: () {
                                    print('hereee');
                                    print(feedetails);
                                    print(feedetails['title']);
                                  },
                                  child: feeData['balance_fee'] == 0
                                      ? Container()
                                      : Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 0.5.h),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                feeData['title'],
                                                style: GoogleFonts.nunito(
                                                  fontSize: isTab(context)
                                                      ? 10.sp
                                                      : 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    feeData['balance_fee']
                                                            .toString() +
                                                        '/-',
                                                    style: GoogleFonts.nunito(
                                                      fontSize: isTab(context)
                                                          ? 10.sp
                                                          : 12.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 2.w,
                                                  ),
                                                  Button(
                                                      // height:  "20",
                                                      width: 20.w,
                                                      borderSide: BorderSide(
                                                        color: tPrimaryColor,
                                                      ),
                                                      color: tPrimaryColor,
                                                      textcolor: tWhite,
                                                      bottonText: 'Pay',
                                                      onTap: (startLoading,
                                                          stopLoading,
                                                          btnState) async {
                                                        showModalBottomSheet(
                                                            isScrollControlled:
                                                                true,
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius.vertical(
                                                                      top: Radius
                                                                          .circular(
                                                                              15)),
                                                            ),
                                                            context: context,
                                                            builder:
                                                                (context) =>
                                                                    Padding(
                                                                      padding: EdgeInsets.only(
                                                                          top:
                                                                              20,
                                                                          right:
                                                                              20,
                                                                          left:
                                                                              20,
                                                                          bottom: MediaQuery.of(context)
                                                                              .viewInsets
                                                                              .bottom),
                                                                      child: PartialPaymentBottomSheet(
                                                                          studentDetails: widget
                                                                              .studentDetails,
                                                                          feeData:
                                                                              feeData),
                                                                    ));
                                                      }),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                );
                              },
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Button(
                                // height:  "20",
                                width: isTab(context) ? 100.w : 50.w,
                                borderSide: BorderSide(
                                  color: tPrimaryColor,
                                ),
                                color: tPrimaryColor,
                                textcolor: tWhite,
                                bottonText: 'Pay All',
                                onTap: (startLoading, stopLoading,
                                    btnState) async {
                                  startLoading();
                                  // List<int> ids = feedetails
                                  //     // .where((item) =>
                                  //     //     (item['balance_fee'] as num) > 0)
                                  //     .map<int>((item) =>
                                  //         item['fee_structure_id'] as int)
                                  //     .toList();
                                  // print('ids>>>>>>>>>>>>>>>>>>>$ids');
                                  List<Map<String, int>> paymentIdList = [];
                                  for (var item in feedetails) {
                                    if (item['balance_fee'] != 0) {
                                      paymentIdList.add({
                                        item['id'].toString():
                                            item['balance_fee'],
                                      });
                                    }
                                  }
                                  String paymentId = jsonEncode(paymentIdList);
                                  print(
                                      'paymentId>>>>>>>>>>>>>>>>>>>>$paymentId');
                                  var response = await UserAPI()
                                      .getFullPaymentApi(
                                          context,
                                          widget.studentDetails['student_id']
                                              .toString(),
                                          paymentId);
                                  if (response != null &&
                                      response['status'] == 'OK') {
                                    print("OKkkkkkkkkkkkkkkkkkkkkkk");
                                    print("OK");
                                    print('herereeeeee');
                                    print(response);
                                    print(response['orderId']);
                                    setState(() {
                                      razorOrderId = response['orderId'];
                                      amount = response['amount'];
                                    });

                                    var options = {
                                      'key': response['keyId'],
                                      'amount': (response['amount']).toString(),
                                      'name': 'School Fees Payment',
                                      'description': 'Payment for school fees',
                                      'order_id': response['orderId'],
                                      'prefill': {
                                        'contact':
                                            checkDetails['contact_no'] != null
                                                ? checkDetails['contact_no']
                                                    .toString()
                                                : '8888888888',
                                        'email': checkDetails['email'] != null
                                            ? checkDetails['email'].toString()
                                            : 'test@razorpay.com'
                                      },
                                    };

                                    try {
                                      // _razorpay.open(options);
                                    } catch (e) {
                                      print('catching hereeee');
                                      print(e.toString());
                                    }
                                  } else {
                                    Estu.createAlert(context, 'Oops',
                                        response['error'].toString());
                                    stopLoading();
                                  }

                                  // stopLoading();
                                  // Navigator.pop(context);
                                }),
                          ],
                        ),
            ],
          ),
        ),
      ),
    );
  }
}
