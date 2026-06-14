//murali

import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/feebalance.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
// import 'package:sliver_tools/sliver_tools.dart';

import '../../../api_services/userApi.dart';
import '../../../constants/imageConstant.dart';
import '../../../models/feeStructureModel.dart';
import 'feepaymenthistory.dart';

class FeeDetails extends StatefulWidget {
  const FeeDetails({Key? key, this.studntDetails, this.tabindex})
      : super(key: key);
  final studntDetails;
  final tabindex;
  @override
  State<FeeDetails> createState() => _FeeDetailsState();
}

bool isChargesSelecteds = true;

class _FeeDetailsState extends State<FeeDetails> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 3.w),
          child: Column(
            children: [
              SizedBox(
                height: 2.h,
              ),
              Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  child: Container(
                    decoration: BoxDecoration(
                        color: tWhite,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [tBoxShadow]),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 3.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'fees_structure'.tr,
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 11.sp : 14.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                              IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (!isChargesSelecteds) {
                                        isChargesSelecteds = true;
                                      } else {
                                        isChargesSelecteds = false;
                                      }
                                    });
                                  },
                                  icon: isChargesSelecteds == false
                                      ? Icon(Icons.keyboard_arrow_up, size: 35)
                                      : Icon(Icons.keyboard_arrow_down,
                                          color: tBlack, size: 35))
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 1.5.h,
                        ),
                        if (!isChargesSelecteds)
                          Container(
                            height: 30.h,
                            padding: EdgeInsets.only(bottom: 10),
                            child: FutureBuilder<FeeStructureModel>(
                                future: UserAPI().getFeeStructure(
                                  context,
                                  widget.studntDetails['student_id'].toString(),
                                ),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState !=
                                      ConnectionState.done) {
                                    return Column(
                                      children: [
                                        Container(
                                          height: 130,
                                          child: SpinKitThreeBounce(
                                            color: tPrimaryColor,
                                            size: 30.0,
                                          ),
                                        )
                                      ],
                                    );
                                  }
                                  if (snapshot.hasError) {
                                    // return Text(snapshot.error.toString());
                                    print(snapshot.error.toString());
                                  }
                                  if (snapshot.hasData) {
                                    return Text("data");
                                    
                                    // CustomScrollView(slivers: [
                                    //   SliverPinnedHeader(
                                    //       child: Container(
                                    //           height: 5.h,
                                    //           child: Table(
                                    //               border: TableBorder(
                                    //                   verticalInside:
                                    //                       BorderSide(
                                    //                           width: 1,
                                    //                           color: tGray,
                                    //                           style: BorderStyle
                                    //                               .solid)),
                                    //               children: [
                                    //                 TableRow(
                                    //                     decoration: BoxDecoration(
                                    //                         border: Border
                                    //                             .fromBorderSide(
                                    //                                 BorderSide(
                                    //                                     color:
                                    //                                         tGray,
                                    //                                     width:
                                    //                                         1))),
                                    //                     children: [
                                    //                       TableCell(
                                    //                           child: Container(
                                    //                               padding: EdgeInsets.symmetric(
                                    //                                   vertical:
                                    //                                       10,
                                    //                                   horizontal:
                                    //                                       10),
                                    //                               child: Text(
                                    //                                 'type'.tr,
                                    //                                 textAlign:
                                    //                                     TextAlign
                                    //                                         .center,
                                    //                                 style: TextStyle(
                                    //                                     fontSize: isTab(context)
                                    //                                         ? 9
                                    //                                             .sp
                                    //                                         : 12
                                    //                                             .sp,
                                    //                                     color:
                                    //                                         tBlack,
                                    //                                     fontWeight:
                                    //                                         FontWeight.bold),
                                    //                               ))),
                                    //                       TableCell(
                                    //                           child: Container(
                                    //                               padding: EdgeInsets
                                    //                                   .symmetric(
                                    //                                       vertical:
                                    //                                           10,
                                    //                                       horizontal:
                                    //                                           6),
                                    //                               child: Center(
                                    //                                   child:
                                    //                                       Text(
                                    //                                 'amount'.tr,
                                    //                                 textAlign:
                                    //                                     TextAlign
                                    //                                         .center,
                                    //                                 style: TextStyle(
                                    //                                     fontSize: isTab(context)
                                    //                                         ? 9
                                    //                                             .sp
                                    //                                         : 12
                                    //                                             .sp,
                                    //                                     color:
                                    //                                         tBlack,
                                    //                                     fontWeight:
                                    //                                         FontWeight.bold),
                                    //                               )))),
                                    //                       TableCell(
                                    //                           child: Container(
                                    //                               padding: EdgeInsets
                                    //                                   .symmetric(
                                    //                                       vertical:
                                    //                                           10,
                                    //                                       horizontal:
                                    //                                           6),
                                    //                               child: Center(
                                    //                                   child:
                                    //                                       Text(
                                    //                                 'max_deduction'
                                    //                                     .tr,
                                    //                                 textAlign:
                                    //                                     TextAlign
                                    //                                         .center,
                                    //                                 style: TextStyle(
                                    //                                     fontSize: isTab(context)
                                    //                                         ? 9
                                    //                                             .sp
                                    //                                         : 12
                                    //                                             .sp,
                                    //                                     color:
                                    //                                         tBlack,
                                    //                                     fontWeight:
                                    //                                         FontWeight.bold),
                                    //                               )))),
                                    //                     ]),
                                    //               ]))),
                                    //   SliverAnimatedPaintExtent(
                                    //     duration:
                                    //         const Duration(milliseconds: 150),
                                    //     child: SliverList(
                                    //       delegate: SliverChildBuilderDelegate(
                                    //         (BuildContext context, int index) {
                                    //           var feeDetailsList =
                                    //               snapshot.data!.details[index];
                                    //           return Table(
                                    //             border: TableBorder(
                                    //                 verticalInside: BorderSide(
                                    //                     width: 1,
                                    //                     color: tGray,
                                    //                     style:
                                    //                         BorderStyle.solid)),
                                    //             children: [
                                    //               TableRow(children: [
                                    //                 TableCell(
                                    //                     child: Container(
                                    //                         padding: EdgeInsets
                                    //                             .symmetric(
                                    //                                 vertical:
                                    //                                     10,
                                    //                                 horizontal:
                                    //                                     10),
                                    //                         child: Text(
                                    //                           feeDetailsList
                                    //                               .title,
                                    //                           textAlign:
                                    //                               TextAlign
                                    //                                   .center,
                                    //                           style: TextStyle(
                                    //                               fontSize: isTab(
                                    //                                       context)
                                    //                                   ? 9.sp
                                    //                                   : 11.sp,
                                    //                               color: tGray,
                                    //                               fontWeight:
                                    //                                   FontWeight
                                    //                                       .w500),
                                    //                         ))),
                                    //                 TableCell(
                                    //                     child: Container(
                                    //                         padding: EdgeInsets
                                    //                             .symmetric(
                                    //                                 vertical:
                                    //                                     10,
                                    //                                 horizontal:
                                    //                                     6),
                                    //                         child: Center(
                                    //                             child: Text(
                                    //                           feeDetailsList.fee
                                    //                               .toString(),
                                    //                           textAlign:
                                    //                               TextAlign
                                    //                                   .center,
                                    //                           style: TextStyle(
                                    //                               fontSize: isTab(
                                    //                                       context)
                                    //                                   ? 9.sp
                                    //                                   : 11.sp,
                                    //                               color: tGray,
                                    //                               fontWeight:
                                    //                                   FontWeight
                                    //                                       .w500),
                                    //                         )))),
                                    //                 TableCell(
                                    //                     child: Container(
                                    //                         padding: EdgeInsets
                                    //                             .symmetric(
                                    //                                 vertical:
                                    //                                     10,
                                    //                                 horizontal:
                                    //                                     6),
                                    //                         child: Center(
                                    //                             child: Text(
                                    //                           feeDetailsList
                                    //                               .payFees
                                    //                               .feesCut
                                    //                               .toString(),
                                    //                           textAlign:
                                    //                               TextAlign
                                    //                                   .center,
                                    //                           style: TextStyle(
                                    //                               fontSize: isTab(
                                    //                                       context)
                                    //                                   ? 9.sp
                                    //                                   : 11.sp,
                                    //                               color: tGray,
                                    //                               fontWeight:
                                    //                                   FontWeight
                                    //                                       .w500),
                                    //                         )))),
                                    //               ]),
                                    //             ],
                                    //           );
                                    //         },
                                    //         childCount:
                                    //             snapshot.data!.details.length,
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ]);
                               
                                  } else {
                                    return Center(
                                      child: Lottie.asset(
                                        Images.NO_DATA_LOTTIE,
                                      ),
                                    );
                                  }
                                }),
                          )
                      ],
                    ),
                  )),
              SizedBox(
                height: 3.h,
              ),
              FeeBalance(
                  studntDetails: widget.studntDetails,
                  tabindex: widget.tabindex),
              SizedBox(
                height: 2.h,
              ),
              FeePaymentHistory(
                  studntDetails: widget.studntDetails,
                  tabindex: widget.tabindex)
            ],
          ),
        ),
      ),
    );
  }
}
