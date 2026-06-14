import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../globalWidgets/button.dart';
import '../../../responsive.dart';
import '../feesPaymentPage.dart';

class PaymentDoneScreen extends StatefulWidget {
  const PaymentDoneScreen({Key? key, this.payment, this.studntDetails})
      : super(key: key);
  final payment;
  final studntDetails;

  @override
  State<PaymentDoneScreen> createState() => _PaymentDoneScreenState();
}

class _PaymentDoneScreenState extends State<PaymentDoneScreen> {
  void initState() {
    super.initState();
    // Timer(
    //     Duration(seconds: 4),
    //     () => Navigator.pushReplacement(
    // context, Estu.forceNavigateTo(context, MyAdmits())));
  }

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
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
                child: Column(
              children: [
                Image.asset(Images.RIGHTICON,
                    scale: isTab(context) ? 2.5 : 3.5),
                SizedBox(
                  height: 2.5.h,
                ),
                // Text(
                //   currencySymbol + widget.payment,
                //   style: TextStyle(
                //       fontWeight: FontWeight.w700,
                //       color: tBlack,
                //       fontSize: isTab(context) ? 20.sp : 22.sp),
                // ),
                SizedBox(
                  height: 2.0.h,
                ),
                Text(
                  "Payment Done",
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: tGreen,
                      fontSize: isTab(context) ? 18.sp : 20.sp),
                ),
                SizedBox(
                  height: 2.0.h,
                ),
                Text(
                  "Your payment is successfully completed",
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: tGray,
                      fontSize: isTab(context) ? 12.sp : 14.sp),
                ),
                SizedBox(
                  height: 1.5.h,
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Button(
                      // height:  "20",
                      width: isTab(context) ? 100.w : 80.w,
                      borderSide: BorderSide(
                        color: tPrimaryColor,
                      ),
                      color: tPrimaryColor,
                      textcolor: tWhite,
                      bottonText: 'Done',
                      onTap: (startLoading, stopLoading, btnState) async {
                        Estu.forceNavigateTo(
                            context,
                            FeesPaymentPage(
                                studntDetails: widget.studntDetails));
                      }),
                ),
              ],
            ))
          ],
        ),
      ),
    );
  }
}
 
// class FeesBtmSheet extends StatelessWidget {
//   FeesBtmSheet({
//     Key? key,
//   }) : super(key: key);
//   final _formKey = new GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }
 
 