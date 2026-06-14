import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeTab/components/payFeeCard.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/userApi.dart';
import '../../../constants/imageConstant.dart';
import '../../../models/feeStructureModel.dart';
class PayFeeList extends StatefulWidget {
  const PayFeeList({Key? key, this.studentDetails}) : super(key: key);

  final studentDetails;

  @override
  State<PayFeeList> createState() => _PayFeeListState();
}

class _PayFeeListState extends State<PayFeeList> {
  getfeedetails() {}
  var feeRes;
  var feeResNok;
  var feeDetils;
  var payFeeId;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.h),
        decoration: BoxDecoration(
            color: tWhite,
            borderRadius: BorderRadius.circular(0),
            boxShadow: [tBoxShadow]),
        child: FutureBuilder<FeeStructureModel>(
            future: UserAPI().getFeeStructure(
                context, widget.studentDetails['student_id'].toString()),
            builder: (context, snapshot) {
              //  if (!snapshot.hasData) {
              //   return Column(
              //     children: [
              //       SizedBox(height: isTab(context) ? 100 : 100),
              //       Container(
              //           height: isTab(context) ? 120 : 130,
              //           child: Center(
              //             child: Lottie.asset(
              //               Images.NO_DATA_LOTTIE,
              //             ),
              //           )),
              //     ],
              //   );
              // }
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
              // else if(!snapshot.hasData){
     if (!snapshot.hasData || snapshot.data!.details.isEmpty) {
                //  if (!snapshot.hasData) {
                return Column(
                  children: [
                    SizedBox(height: isTab(context) ? 100 : 100),
                    Container(
                        height: isTab(context) ?220 : 230,
                        child: Center(
                          child: Lottie.asset(
                            Images.NO_DATA_LOTTIE,
                          ),
                        )),
                  ],
                );
              // }
              }
              
              
                            else {
                return ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var feeDetailsList = snapshot.data!.details[index];
                    // int tutionFee = feeDetailsList.fee;
                    // int tutionFeePeriod = feeDetailsList.payFees.feesCut;

                    // int result = tutionFee - tutionFeePeriod;
                    return PayFeeCard(
                        dueDate: feeDetailsList.payFees.dueDate == null
                            ? '-'
                            : feeDetailsList.payFees.dueDate,
                        tutionFee: feeDetailsList.payFees.balance.toString(),
                        tutionFeePeriod: feeDetailsList.title.toString(),
                        index: feeDetailsList.fee,
                        paidStatus: feeDetailsList.paid,
                        payFeeId: feeDetailsList.payFees.id,
                        studentId: widget.studentDetails['student_id'],
                        studentDetails: widget.studentDetails);
                  },
                  separatorBuilder: (context, index) {
                    return Container(
                      alignment: Alignment.center,
                      height: isTab(context) ? 1.h : 1.h,
                      child: Divider(
                          color: tLightGray, height: 0.5.h, thickness: 0.1.h),
                    );
                  },
                  itemCount: snapshot.data!.details.length,
                );
              }
            }),
      ),
    );
  }
}
