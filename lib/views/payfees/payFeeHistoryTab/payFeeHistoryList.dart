import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeHistoryTab/components/paymentFeeHistoryCard.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/userApi.dart';
import '../../../constants/imageConstant.dart';
import '../../../models/feePaymentHistory.dart';

class PayFeeHistory extends StatefulWidget {
  const PayFeeHistory({Key? key, this.studentDetails}) : super(key: key);

  final studentDetails;

  @override
  State<PayFeeHistory> createState() => _PayFeeHistoryState();
}
class _PayFeeHistoryState extends State<PayFeeHistory> {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.h),
        decoration: BoxDecoration(
          color: tWhite,
          boxShadow: [tBoxShadow],
        ),
        child: FutureBuilder<FeePaymentHistoryModel>(
          future: UserAPI().getFeePaymentHistory(
            context,
            widget.studentDetails['student_id'].toString(),
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                    boxShadow: [tBoxShadow],
                    color: tWhite,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.details.isEmpty) {
              // Show No Data animation
              return Column(
                children: [
                  SizedBox(height: isTab(context) ? 100 : 100),
                  Container(
                    height: isTab(context) ? 230 : 230,
                    child: Center(
                      child: Lottie.asset(
                        Images.NO_DATA_LOTTIE,
                      ),
                    ),
                  ),
                ],
              );
            } else {
              // Display the list if data is available
              return ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  var feeHistoryDetails = snapshot.data!.details[index];
                  return GestureDetector(
                    onTap: () {
                      print(snapshot.data!.details.length);
                      print('hiiii');
                    },
                    child: PayFeeHistoryCard(
                      summary: feeHistoryDetails.feeType.toString(),
                      dueDate: feeHistoryDetails.createdOn,
                      tuitionFee: feeHistoryDetails.paidAmount.toString(),
                      index: index,
                      isPaymentFailed: false,
                      tranId: feeHistoryDetails.paidReferenceNumber,
                      tuitionFeePeriod: feeHistoryDetails.feeType,
                      statusConstant: feeHistoryDetails.status,
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Container(
                    alignment: Alignment.center,
                    height: 1.h,
                    child: Divider(
                      color: tLightGray,
                      height: 0.5.h,
                      thickness: 0.1.h,
                    ),
                  );
                },
                itemCount: snapshot.data!.details.length,
              );
            }
          },
        ),
      ),
    );
  }
}
