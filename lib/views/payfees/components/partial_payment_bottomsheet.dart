import 'package:NXT_School_managment_teacher_parent/views/payfees/components/paymentReciept.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/userApi.dart';
import '../../../constants/constants.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../globalWidgets/button.dart';
import '../../../responsive.dart';

class PartialPaymentBottomSheet extends StatefulWidget {
  const PartialPaymentBottomSheet(
      {super.key, this.feeData, this.studentDetails});
  final feeData;
  final studentDetails;

  @override
  State<PartialPaymentBottomSheet> createState() =>
      _PartialPaymentBottomSheetState();
}

class _PartialPaymentBottomSheetState extends State<PartialPaymentBottomSheet> {
  bool isCustomPaymentSelected = false;
  // late Razorpay _razorpay;

  var razorOrderId;
  var amount;
  var checkDetails;
  var resNOK;
  TextEditingController _amountController = TextEditingController();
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
  //           paymentRefNumber: '11223545',
  //           paymentTotal: amount / 100,
  //         ));
  //   } else {
  //     Estu.createAlert(context, 'Oops', capturePayRes['error'].toString());
  //   }     context,
  //         PaymentReciept(
  //           studntDetails: widget.studentDetails,
  //           payNowId: 'ID',
  //           paymentDate: "today",
     

    // Estu.navigateTo(
    //     context,
    //     Container(
    //       color: tWhite,
    //       child: Center(child: Text('SUccesss paymeny')),
    //     ));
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

  final _formKey = new GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.feeData['title'],
                  style: GoogleFonts.nunito(
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  widget.feeData['balance_fee'].toString() + '/-',
                  style: GoogleFonts.nunito(
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: isCustomPaymentSelected,
                  onChanged: (value) {
                    setState(() {
                      isCustomPaymentSelected = value!;
                    });
                  },
                ),
                Text(
                  'Custom Payment',
                  style: GoogleFonts.nunito(
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 2.h,
            ),
            isCustomPaymentSelected
                ? Form(
                    key: _formKey,
                    child: TextFormField(
                      controller: _amountController,

                      validator: (value) {
                        int enteredValue = int.tryParse(value!) ?? 0;
                        if (value.isEmpty) {
                          return "please_enter_amount".tr;
                        } else if (enteredValue >
                            widget.feeData['balance_fee']) {
                          return "Amount can't be greater than Balance fee".tr;
                        } else {
                          return null;
                        }
                      },
                      // controller: _usernumbercontroller,
                      keyboardType: TextInputType.number,
                      style:
                          TextStyle(fontSize: isTab(context) ? 12.sp : 14.sp),
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(RegExp(
                          "[0-9]",
                        )),
                        LengthLimitingTextInputFormatter(10),
                      ],
                      decoration: InputDecoration(
                        hintText: 'Enter Amount',
                        hintStyle: TextStyle(
                            fontSize: isTab(context) ? 8.sp : 12.sp,
                            color: tlightGray,
                            fontWeight: FontWeight.w400),
                        fillColor: tWhite,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(10.0),
                          ),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: tBlack, width: 0.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  )
                : Container(),
            SizedBox(
              height: 2.h,
            ),
            Button(
                // height:  "20",
                width: isTab(context) ? 100.w : 50.w,
                borderSide: BorderSide(
                  color: tPrimaryColor,
                ),
                color: tPrimaryColor,
                textcolor: tWhite,
                bottonText: 'Pay Now',
                onTap: (startLoading, stopLoading, btnState) async {
                  print(widget.feeData['balance_fee']);

                  if (isCustomPaymentSelected) {
                    // Validate the custom amount if "Custom Payment" is selected
                    if (_formKey.currentState!.validate()) {
                      FocusScope.of(context).unfocus();
                      startLoading();
                      String enteredAmount = _amountController.text;
                      String amountToSend = enteredAmount.isNotEmpty
                          ? enteredAmount
                          : widget.feeData['balance_fee'].toString();
                      await _processPayment(
                          amountToSend, startLoading, stopLoading);
                      print('Success');
                    }
                  } else {
                    // If "Custom Payment" is not selected, proceed with the default amount
                    FocusScope.of(context).unfocus();
                    startLoading();
                    String amountToSend =
                        widget.feeData['balance_fee'].toString();
                    await _processPayment(
                        amountToSend, startLoading, stopLoading);
                  }
                }),
            SizedBox(
              height: 2.h,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _processPayment(
      String amountToSend, Function startLoading, Function stopLoading) async {
    var response = await UserAPI().getPartialPaymentApi(
      context,
      widget.studentDetails['student_id'].toString(),
      widget.feeData['id'].toString(),
      amountToSend,
    );

    if (response != null && response['status'] == 'OK') {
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
          'contact': checkDetails['contact_no'] ?? '8888888888',
          'email': checkDetails['email'] ?? 'test@razorpay.com',
        },
      };

      try {
        // _razorpay.open(options);
      } catch (e) {
        print('Error opening Razorpay: ${e.toString()}');
      }
    } else {
      Estu.createAlert(context, 'Oops', response['error'].toString());
    }
    // stopLoading();
  }
}
