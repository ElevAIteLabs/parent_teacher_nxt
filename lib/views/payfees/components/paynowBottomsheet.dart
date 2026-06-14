import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/global_textformfield_widegt.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:sizer/sizer.dart';

class PayNowBottomSheet extends StatefulWidget {
  PayNowBottomSheet({
    Key? key,
    this.feeDetails,
    this.payFeeId,
    this.studentId,
    this.razorpayKeys,
    this.studentDetails,
  }) : super(key: key);
  final feeDetails;
  final payFeeId;
  final studentId;
  final razorpayKeys;
  final studentDetails;
  @override
  State<PayNowBottomSheet> createState() => _PayNowBottomSheetState();
}

class _PayNowBottomSheetState extends State<PayNowBottomSheet> {
  TextEditingController _amountTED = TextEditingController();
  bool _checkVal = false;
  bool isLoading = false;
  var paidAmount;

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
    // PartnerProvider _data = Provider.of<PartnerProvider>(context);
    return isLoading
        ? Center(child: CircularProgressIndicator())
        : Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            // height: MediaQuery.of(context).size.height * 0.4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SizedBox(
                  height: 10,
                ),
                Center(
                  child: Container(
                    height: 4,
                    width: 70,
                    decoration: BoxDecoration(
                        color: tBlack,
                        borderRadius: BorderRadius.all(Radius.circular(10))),
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  'enter_amount'.tr,
                  style: TextStyle(
                    color: tGray,
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                _checkVal == true
                    ? GlobalUnderLineTextFieldWidget(
                        inputType: TextInputType.number,
                        readOnly: true,
                        prefix: Text(
                          "₹  ",
                          style: TextStyle(
                            color: tPrimaryColor,
                            fontSize: isTab(context) ? 15.sp : 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        validators: (val) {
                          if (val.toString().isEmpty) {
                            return 'amount_cant_be_empty'.tr;
                          }
                        },
                        textStyle: TextStyle(
                          color: tPrimaryColor,
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        controller: _amountTED
                          ..text = widget.feeDetails.toString(),
                        hinttext: 'amount'.tr,
                      )
                    : GlobalUnderLineTextFieldWidget(
                        inputType: TextInputType.number,
                        readOnly: false,
                        prefix: Text(
                          "₹  ",
                          style: TextStyle(
                            color: tPrimaryColor,
                            fontSize: isTab(context) ? 15.sp : 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        validators: (val) {
                          if (val.toString().isEmpty) {
                            return 'amount_cant_be_empty'.tr;
                          }
                        },
                        textStyle: TextStyle(
                          color: tPrimaryColor,
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        controller: _amountTED,
                        hinttext: 'amount'.tr,
                      ),
                // TextFormField(
                //   controller: _amountTED,
                //   decoration: InputDecoration(
                //     contentPadding: EdgeInsets.zero,
                //     prefix: Text(
                //       "₹  ",
                //       style: TextStyle(
                //         color: tPrimaryColor,
                //         fontSize: isTab(context) ? 10.sp : 12.sp,
                //         fontWeight: FontWeight.w600,
                //       ),
                //     ),
                //     border: UnderlineInputBorder(
                //       borderSide: BorderSide(color: tlightGray),
                //       borderRadius: BorderRadius.all(Radius.circular(5.0)),
                //     ),
                //     // fillColor: tBackground,
                //     // fillColor: tBackground,
                //     // filled: true,
                //     focusedBorder: UnderlineInputBorder(
                //       borderSide: BorderSide(color: tlightGray),
                //       borderRadius: BorderRadius.all(Radius.circular(5.0)),
                //     ),
                //   ),
                // ),
                SizedBox(height: 2.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Transform.scale(
                      scale: isTab(context) ? 1.5 : 1,
                      child: Checkbox(
                        visualDensity:
                            VisualDensity(horizontal: -4, vertical: -4),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        side: MaterialStateBorderSide.resolveWith(
                          (Set<MaterialState> states) {
                            if (states.contains(MaterialState.selected)) {
                              return BorderSide(
                                  width: 1.5, color: tPrimaryColor);
                            }
                            return BorderSide(width: 1.5, color: tPrimaryColor);
                          },
                        ),
                        checkColor: tPrimaryColor,
                        activeColor: tWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        value: _checkVal,
                        onChanged: (bool? value) {
                          setState(() {
                            _checkVal = value!;
                          });
                        },
                      ),
                    ),
                    SizedBox(width: 1.5.w),
                    InkWell(
                      onTap: () {
                        if (_checkVal == true) {
                          _checkVal = false;
                        } else {
                          _checkVal = true;
                        }
                        setState(() {});
                      },
                      child: Text(
                        "pay_total".tr,
                        style: TextStyle(
                          color: tBlack,
                          fontSize: isTab(context) ? 8.sp : 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 1.h),
                // Container(
                //   padding: EdgeInsets.only(left: 25.w, right: 25.w),
                //   child: Button(
                //     height: 5.h,
                //     borderSide: BorderSide(
                //       color: tPrimaryColor,
                //     ),
                //     color: tPrimaryColor,
                //     textcolor: tWhite,
                //     bottonText: 'pay_now'.tr,
                //     onTap: (startLoading, stopLoading, btnState) async {
                //       startLoading();
                //       isLoading = true;
                //       var res = await UserAPI().getRazarpayOrder(
                //         context,
                //         _amountTED.text,
                //         widget.payFeeId.toString(),
                //         widget.studentId.toString(),
                //         1.toString(),
                //         // feesRecipt == null
                //         //     ? ''
                //         //     : feesRecipt.toString(),
                //       );
                //       // Map<String, String> params = {
                //       //   'amount': _amountTED.text,
                //       //   'pay_fees_id': widget.payFeeId.toString(),
                //       //   'student_id': widget.studentId.toString(),
                //       //   'payment_mode': '1'
                //       // };
                //       // print('vijaya${params}');
                //       // var res = await UserAPI().payFeeNow(context, params);
                //       print(res);
                //       if (res != null && res['status'] == 'OK') {
                //         print('success');
                //         print(
                //             'asdfgh${widget.razorpayKeys['razorpay_key_id']}');
                //         setState(() {
                //           _data.clearPayMentValues();
                //           _data.clearPayMentId();
                //         });
                //         Razorpay razorpay = Razorpay();
                //         var options = {
                //           'key': '${widget.razorpayKeys['razorpay_key_id']}',
                //           //  'rzp_test_a9H3kNxPc0V1n5',

                //           'amount': res['details']['amount'] / 100,
                //           'order_id': res['details']['id'],
                //           'name': 'School Management App',
                //           'description': '',
                //           'send_sms_hash': true,
                //           // 'external': {
                //           //   'wallets': ['paytm']
                //           // }
                //         };
                //         // razorpay.on(
                //         //     Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
                //         razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS,
                //             handlePaymentSuccessResponse);
                //         // razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET,
                //         //     handleExternalWalletSelected);
                //         razorpay.open(options);
                //       } else {
                //         isLoading = false;
                //         Estu.createAlert(
                //             context, 'Oops', res['error'].toString());
                //       }
                //       // Estu.navigateTo(
                //       //     context,
                //       //     PaymentReciept(
                //       //       paymentDate: "25 Feb 2023, 13:22",
                //       //       paymentRefNumber: '000085752257',
                //       //       paymentTotal: '40,000',
                //       //     ));
                //       stopLoading();
                //     },
                //   ),
                // ),

                SizedBox(height: 3.h),
              ],
            ),
          );
  }

//   Future<void> handlePaymentSuccessResponse(
//       PaymentSuccessResponse response) async {
//     setState(() {
//       isLoading = true;
//     });
//     print('object');
//     /*
//     * Payment Success Response contains three values:
//     * 1. Order ID
//     * 2. Payment ID
//     * 3. Signature
//     * */
//     print('asdfgh${(response.paymentId.toString())}');
//     debugPrint('response.paymentId: ${response.paymentId}');
//     var paymentStatus = await UserAPI().getParentPayNow(
//       context,
//       response.paymentId.toString(),
//       response.orderId.toString(),
//     );
//     print(paymentStatus);
//     if (paymentStatus != null && paymentStatus['status'] == 'OK') {
//       setState(() {
//         isLoading = false;
//       });

//       Estu.forceNavigateTo(
//           context,
//           PaymentDone(
//               payment: paymentStatus['details'],
//               studntDetails: widget.studentDetails));
//     } else {
//       Estu.createAlert(context, "Oops", paymentStatus['error'].toString());
//     }
//   }

//   _PayNowBottomSheetState() {
//     print('hi');
//   }
//   void handleExternalWalletSelected(ExternalWalletResponse response) {
//     print('External Wallet Selected');
//     Estu.createAlert(context, "error", "External Wallet Selected");
//   }

//   void handlePaymentErrorResponse(PaymentFailureResponse response) {
//     print('Payment Faied');
//     Estu.createAlert(context, "error", "Payment Failed");
//   }
}
