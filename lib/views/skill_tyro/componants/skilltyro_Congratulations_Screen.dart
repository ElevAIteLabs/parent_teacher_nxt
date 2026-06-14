import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// ignore_for_file: must_be_immutable
import 'package:percent_indicator/percent_indicator.dart';
import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/components/feepaymenthistory.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/pay_fees_container_widget.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeTab/payFeeLIst.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/payment_tabs.dart';
// import 'package:NXT_School_managment_teacher_parent/views/studentcard/studentcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../api_services/SkilltyroApiServices/skillTyroApiServices.dart';
import '../../../globalWidgets/grasiant_color_text.dart';
import '../skill_tyro_homepage.dart';

class SkillTyroCongratulationsScreen extends StatefulWidget {
  const SkillTyroCongratulationsScreen({
    Key? key,
    required this.onlineassismentId,
    this.subjectName,
    this.studntDetails,
  }) : super(key: key);
  final String onlineassismentId;

  final String? subjectName;
  final studntDetails;

  @override
  _SkillTyroCongratulationsScreenState createState() =>
      _SkillTyroCongratulationsScreenState();
}

class _SkillTyroCongratulationsScreenState
    extends State<SkillTyroCongratulationsScreen> {
  Map<String, dynamic> assessmentResultData = {};
  double _rating = 4.5;

  bool _showAll = false;

  void initState() {
    super.initState();
    fetchonlineassismentresult();
  }

  var resNOK;
  Future<void> fetchonlineassismentresult() async {
    try {
      // Extract required parameters with null checks
      final studentId = widget.studntDetails['student_id']?.toString();
      final assessmentId =   widget.onlineassismentId.toString();

      // Check if required parameters are missing
      if (studentId == null ||
          studentId.isEmpty ||
          assessmentId == null ||
          assessmentId.isEmpty) {
        setState(() {
          resNOK = 'NOK';
        });
        print('Error: Missing required parameters (student_id or section_id)');
        return;
      }

      var res = await SkillTyroApi()
          .onlineassismentresult(context, studentId, assessmentId);

      if (res['status'] == 'OK') {
        setState(() {
          assessmentResultData = Map<String, dynamic>.from(res['data'] ?? {});
        });

        print('Online assessment response: $res');
        print('Assessment Data: $assessmentResultData');
      } else {
        setState(() {
          resNOK = res["status"];
//             log(response.toString());
          print('Error status: ${res["status"]}');
        });
      }
    } catch (error) {
      setState(() {
        resNOK = 'NOK';
      });
      print("Error: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    double _rating = 4.5;
    return WillPopScope(
        // Add this widget
        onWillPop: () async {
          Estu.navigateTo(
              context,
              SkillTyroHomepageScreen(
                studntDetails: widget.studntDetails,
              ));

          return false;
        },
        child: Scaffold(
          backgroundColor: tWhite,
          appBar: AppBar(
            scrolledUnderElevation: 0.0,
            leadingWidth: 80,
            leading: GestureDetector(
              onTap: () {
                Estu.navigateTo(
                    context,
                    SkillTyroHomepageScreen(
                      studntDetails: widget.studntDetails,
                    ));
              },
              child: Container(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                  decoration: BoxDecoration(
                    boxShadow: [tBoxShadow],
                    color: Color.fromRGBO(249, 227, 234, 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    Images.ARROWLEFT,
                    color: tBlack,
                    scale: 5,
                  )),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Image.asset(
                          Images.CONGRATULATION_ICON,
                          scale: 4,
                        ),
                      
                        GradientText(
                          "Congratulations",
                          gradient: LinearGradient(
                            colors: [
                              Color(0XFF3A86FF),
                              Color(0XFF06D6A0),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          style: GoogleFonts.amaranth(
                              fontSize: isTab(context) ? 19.sp : 23.sp,
                              fontWeight: FontWeight.w700),
                        ),
                        GradientText(
                       
                             (widget.studntDetails['student_name']?.toString().isNotEmpty == true 
                                ? widget.studntDetails['student_name'].toString() 
                                : 'Student'),
                          
                       
                          gradient: LinearGradient(
                            colors: [
                              Color(0XFF4F4FED),
                              Color(0XFF5936E4),
                              Color(0XFF854DFC),
                              Color(0XFFAD86FF),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          style: GoogleFonts.wixMadeforDisplay(
                              fontSize: isTab(context) ? 12.sp : 14.sp,
                              fontWeight: FontWeight.w400),
                        ),

                        // SizedBox(
                        //   height: 0.5.h,
                        // ),
                        // RatingBar.builder(
                        //   initialRating: _rating,
                        //   minRating: 1,
                        //   glow: true,
                        //   ignoreGestures: true,
                        //   itemSize: 20,
                        //   direction: Axis.horizontal,
                        //   allowHalfRating: true,
                        //   itemCount: 5,
                        //   itemPadding: EdgeInsets.symmetric(horizontal: 1.0),
                        //   itemBuilder: (context, _) => Icon(
                        //     Icons.star,
                        //     color: Color.fromARGB(255, 255, 163, 51),
                        //   ),
                        //   onRatingUpdate: (rating) {
                        //     setState(() {
                        //       _rating = rating;
                        //     });
                        //   },
                        // ),
                        // SizedBox(height: 20),
                        // Text("Selected Rating: $_rating"),
                        SizedBox(
                          height: 0.5.h,
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.watch_later_outlined,
                              color: tBlack,
                              size: 15,
                            ),
                            Row(
                              children: [
                                Text("Time Taken : ",
                                    style: GoogleFonts.wixMadeforDisplay(
                                        fontSize: isTab(context) ? 8.sp : 9.sp,
                                        fontWeight: FontWeight.w500,
                                        color: tBlack)),
                                // Text("${assessmentResultData['end_time']}",
                                //     style: GoogleFonts.wixMadeforDisplay(
                                //         fontSize: isTab(context) ? 8.sp : 9.sp,
                                //         fontWeight: FontWeight.w500,
                                //         color: tBlack)),
                                Text(
                                    assessmentResultData['end_time'] != null
                                        ? DateFormat('hh:mm a').format(
                                            DateTime.parse(assessmentResultData[
                                                    'end_time'])
                                                .toLocal())
                                        : 'N/A',
                                    style: GoogleFonts.wixMadeforDisplay(
                                        fontSize: isTab(context) ? 8.sp : 9.sp,
                                        fontWeight: FontWeight.w500,
                                        color: tBlack)),
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: tWhite,
                        boxShadow: [tBoxShadow],
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            topRight: Radius.circular(40)),
                        border: Border.all(color: tWhite, width: 1)),
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 1.h,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 15, horizontal: 15),
                          decoration: BoxDecoration(
                            color: tWhite,
                            boxShadow: [tBoxShadow],
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.subjectName.toString(),
                                  style: GoogleFonts.wixMadeforDisplay(
                                      fontSize: isTab(context) ? 11.sp : 12.sp,
                                      fontWeight: FontWeight.w900,
                                      color: tBlack)),
                              SizedBox(
                                height: 0.5.h,
                              ),
                              Row(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                        Images.SQAURE_TYRO_ICON,
                                        scale: 4,
                                      ),
                                      SizedBox(
                                        width: 1.w,
                                      ),
                                      Text("Total Questions : ",
                                          style: GoogleFonts.wixMadeforDisplay(
                                              fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                                              fontWeight: FontWeight.w600,
                                              color: tGray)),
                                      Text("20",
                                          style: GoogleFonts.wixMadeforDisplay(
                                              fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                                              fontWeight: FontWeight.w600,
                                              color: tBlack)),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        Images.SQAURE_TYRO_ICON,
                                        scale: 4,
                                      ),
                                      SizedBox(
                                        width: 1.w,
                                      ),
                                      // Icon(Icons.tro),
                                      // Image.asset(
                                      //   Images.CONGRATULATION_ICON,
                                      //   scale: 20,
                                      // ),
                                      Text("Score : ",
                                          style: GoogleFonts.wixMadeforDisplay(
                                              fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                                              fontWeight: FontWeight.w600,
                                              color: tGray)),
                                      Text(
                                          "${assessmentResultData['marks_scored']}",
                                          style: GoogleFonts.wixMadeforDisplay(
                                              fontSize:
                                                  isTab(context) ? 8.sp : 10.sp,
                                              fontWeight: FontWeight.w600,
                                              color: tBlack)),
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                              color: tWhite,
                              boxShadow: [tBoxShadow],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    // crossAxisAlignment: CROS,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GradientText(
                                        "${assessmentResultData['totalPercentage']}%",
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0XFFFF006E),
                                            Color(0XFFFFBE0B),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        style: GoogleFonts.amaranth(
                                            fontSize:
                                                isTab(context) ? 18.sp : 20.sp,
                                            fontWeight: FontWeight.w800),
                                      ),
                                      //     Row(
                                      //       children: [
                                      //         Text("Excellent!",
                                      //             style: GoogleFonts.mulish(
                                      //                 fontSize: isTab(context)
                                      //                     ? 6.sp
                                      //                     : 9.sp,
                                      //                 fontWeight: FontWeight.w700,
                                      //                 color: tSecondaryGreen)),
                                      //         SizedBox(
                                      //           width: 2.w,
                                      //         ),
                                      //         Container(
                                      //           padding: EdgeInsets.symmetric(
                                      //               vertical: 0, horizontal: 6),
                                      //           decoration: BoxDecoration(
                                      //               borderRadius:
                                      //                   BorderRadius.circular(8),
                                      //               color: tSecondaryGreen),
                                      //           child: Row(
                                      //             children: [
                                      //               Container(
                                      //                 padding: EdgeInsets.all(5),
                                      //                 decoration: BoxDecoration(
                                      //                   color: tWhite,
                                      //                   shape: BoxShape.circle,
                                      //                   // borderRadius: BorderRadius.circular(60)
                                      //                 ),
                                      //                 child: Text(
                                      //                   "A",
                                      //                   style: GoogleFonts
                                      //                       .wixMadeforDisplay(
                                      //                           fontSize:
                                      //                               isTab(context)
                                      //                                   ? 8.sp
                                      //                                   : 10.sp,
                                      //                           fontWeight:
                                      //                               FontWeight.w600,
                                      //                           color:
                                      //                               tSecondaryGreen),
                                      //                 ),
                                      //               ),
                                      //               SizedBox(
                                      //                 width: 1.w,
                                      //               ),
                                      //               Text(
                                      //                 "Grade",
                                      //                 style: GoogleFonts
                                      //                     .wixMadeforDisplay(
                                      //                         fontSize: isTab(context)
                                      //                             ? 7.sp
                                      //                             : 9.sp,
                                      //                         fontWeight:
                                      //                             FontWeight.w600,
                                      //                         color: tWhite),
                                      //               )
                                      //             ],
                                      //           ),
                                      //         )
                                      //       ],
                                      //     )
                                    ],
                                  ),
                                  Text(
                                    "Your Score",
                                    style: GoogleFonts.wixMadeforDisplay(
                                        fontSize: isTab(context) ? 8.sp : 9.sp,
                                        fontWeight: FontWeight.w600,
                                        color: tGray),
                                  ),
                                  // Padding(
                                  //   padding: EdgeInsets.symmetric(vertical: 5),
                                  //   child: Row(
                                  //     children: [
                                  //       Icon(
                                  //         Icons.trending_up_outlined,
                                  //         color: tSecondaryGreen,
                                  //         size: 20,
                                  //       ),
                                  //       Text(
                                  //         "+10% Progress This Week",
                                  //         style: GoogleFonts.wixMadeforDisplay(
                                  //             fontSize:
                                  //                 isTab(context) ? 8.sp : 10.sp,
                                  //             fontWeight: FontWeight.w600,
                                  //             color: tSecondaryGreen),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // )
                                ])),
                        SizedBox(
                          height: 2.h,
                        ),
                        Row(
                          children: [
                            Flexible(
                              flex: 6,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                decoration: BoxDecoration(
                                    color: tWhite,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [tBoxShadow]),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                          color:
                                              tSecondaryGreen.withOpacity(0.1),
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: Container(
                                        padding: EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: tSecondaryGreen,
                                          shape: BoxShape.circle,
                                          // borderRadius: BorderRadius.circular(60)
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          color: tWhite,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              "${assessmentResultData['marks_scored']}",
                                              style: GoogleFonts.amaranth(
                                                  color: tSecondaryGreen,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: isTab(context)
                                                      ? 14.sp
                                                      : 16.sp),
                                            ),
                                            Text(
                                              "/${assessmentResultData['total_marks']}",
                                              style: GoogleFonts.amaranth(
                                                  color: tGray,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: isTab(context)
                                                      ? 10.sp
                                                      : 12.sp),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Correct",
                                          style: GoogleFonts.wixMadeforDisplay(
                                              color: tBlack,
                                              fontWeight: FontWeight.w500,
                                              fontSize: isTab(context)
                                                  ? 8.sp
                                                  : 10.sp),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                            // SizedBox(
                            //   width: 2.w,
                            // ),
                            // Flexible(
                            //   flex: 6,
                            //   child: Container(
                            //     padding: EdgeInsets.symmetric(
                            //         vertical: 10, horizontal: 10),
                            //     decoration: BoxDecoration(
                            //         color: tWhite,
                            //         borderRadius: BorderRadius.circular(15),
                            //         boxShadow: [tBoxShadow]),
                            //     child: Row(
                            //       children: [
                            //         Container(
                            //           padding: EdgeInsets.all(10),
                            //           decoration: BoxDecoration(
                            //               color: tredcolor.withOpacity(0.1),
                            //               borderRadius:
                            //                   BorderRadius.circular(12)),
                            //           child: Container(
                            //             padding: EdgeInsets.all(4),
                            //             decoration: BoxDecoration(
                            //               color: tredcolor,
                            //               shape: BoxShape.circle,
                            //               // borderRadius: BorderRadius.circular(60)
                            //             ),
                            //             child: Icon(
                            //               Icons.close,
                            //               color: tWhite,
                            //               size: 20,
                            //             ),
                            //           ),
                            //         ),
                            //         SizedBox(
                            //           width: 2.w,
                            //         ),
                            //         Column(
                            //           crossAxisAlignment:
                            //               CrossAxisAlignment.start,
                            //           children: [
                            //             Row(
                            //               crossAxisAlignment:
                            //                   CrossAxisAlignment.end,
                            //               children: [
                            //                 Text(
                            //                   "17",
                            //                   style: GoogleFonts.amaranth(
                            //                       color: tSecondaryGreen,
                            //                       fontWeight: FontWeight.w900,
                            //                       fontSize: isTab(context)
                            //                           ? 14.sp
                            //                           : 16.sp),
                            //                 ),
                            //                 Text(
                            //                   "/20",
                            //                   style: GoogleFonts.amaranth(
                            //                       color: tGray,
                            //                       fontWeight: FontWeight.w900,
                            //                       fontSize: isTab(context)
                            //                           ? 10.sp
                            //                           : 12.sp),
                            //                 ),
                            //               ],
                            //             ),
                            //             Text(
                            //               "Incorrect",
                            //               style: GoogleFonts.wixMadeforDisplay(
                            //                   color: tBlack,
                            //                   fontWeight: FontWeight.w500,
                            //                   fontSize:
                            //                       isTab(context) ? 8.sp : 10.sp),
                            //             ),
                            //           ],
                            //         )
                            //       ],
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),

                        SizedBox(
                          height: 2.h,
                        ),
                        // Row(
                        //   children: [
                        //     Flexible(
                        //       flex: 6,
                        //       child: Container(
                        //         padding: EdgeInsets.symmetric(
                        //             vertical: 1, horizontal: 1),
                        //         decoration: BoxDecoration(
                        //             // border: Border.all(color: Colors.pink, width: 2),
                        //             color: tWhite,
                        //             gradient: LinearGradient(
                        //               colors: [
                        //                 Color(0XFFA855F7),
                        //                 Color(0XFFEC4899),
                        //               ],
                        //               begin: Alignment.topLeft,
                        //               end: Alignment.bottomRight,
                        //             ),
                        //             borderRadius: BorderRadius.circular(16),
                        //             boxShadow: [tBoxShadow]),
                        //         child: Container(
                        //           padding: EdgeInsets.symmetric(
                        //               vertical: 15, horizontal: 10),
                        //           decoration: BoxDecoration(
                        //               // border: Border.all(color: Colors.pink, width: 2),
                        //               color: tWhite,
                        //               borderRadius: BorderRadius.circular(16),
                        //               boxShadow: [tBoxShadow]),
                        //           child: Column(
                        //             crossAxisAlignment: CrossAxisAlignment.start,
                        //             children: [
                        //               Row(
                        //                 // crossAxisAlignment: CrossAxisAlignment.start,
                        //                 mainAxisAlignment:
                        //                     MainAxisAlignment.spaceBetween,
                        //                 children: [
                        //                   Text(
                        //                     "MCQs",
                        //                     style: GoogleFonts.wixMadeforDisplay(
                        //                         color: tBlack,
                        //                         fontWeight: FontWeight.w600,
                        //                         fontSize: isTab(context)
                        //                             ? 8.sp
                        //                             : 10.sp),
                        //                   ),
                        //                   Text(
                        //                     "12/15",
                        //                     style: GoogleFonts.wixMadeforDisplay(
                        //                         color: tBlack,
                        //                         fontWeight: FontWeight.w600,
                        //                         fontSize: isTab(context)
                        //                             ? 8.sp
                        //                             : 10.sp),
                        //                   ),
                        //                 ],
                        //               ),
                        //               SizedBox(
                        //                 height: 1.h,
                        //               ),
                        //               Padding(
                        //                 padding: EdgeInsets.all(0.0),
                        //                 child: LinearProgressIndicator(
                        //                   backgroundColor:
                        //                       Colors.grey.withOpacity(0.4),
                        //                   borderRadius: BorderRadius.circular(20),
                        //                   color: tSecondaryGreen,
                        //                   minHeight: 10,
                        //                   value: 0.5,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 4.w,
                        //     ),
                        //     Flexible(
                        //       flex: 6,
                        //       child: Container(
                        //         padding: EdgeInsets.symmetric(
                        //             vertical: 1, horizontal: 1),
                        //         decoration: BoxDecoration(
                        //             // border: Border.all(color: Colors.pink, width: 2),
                        //             color: tWhite,
                        //             gradient: LinearGradient(
                        //               colors: [
                        //                 Color(0XFFA855F7),
                        //                 Color(0XFFEC4899),
                        //               ],
                        //               begin: Alignment.topLeft,
                        //               end: Alignment.bottomRight,
                        //             ),
                        //             borderRadius: BorderRadius.circular(16),
                        //             boxShadow: [tBoxShadow]),
                        //         child: Container(
                        //           padding: EdgeInsets.symmetric(
                        //               vertical: 15, horizontal: 10),
                        //           decoration: BoxDecoration(
                        //               // border: Border.all(color: Colors.pink, width: 2),
                        //               color: tWhite,
                        //               borderRadius: BorderRadius.circular(16),
                        //               boxShadow: [tBoxShadow]),
                        //           child: Column(
                        //             crossAxisAlignment: CrossAxisAlignment.start,
                        //             children: [
                        //               Row(
                        //                 // crossAxisAlignment: CrossAxisAlignment.start,
                        //                 mainAxisAlignment:
                        //                     MainAxisAlignment.spaceBetween,
                        //                 children: [
                        //                   Text(
                        //                     "Written",
                        //                     style: GoogleFonts.wixMadeforDisplay(
                        //                         color: tBlack,
                        //                         fontWeight: FontWeight.w600,
                        //                         fontSize: isTab(context)
                        //                             ? 8.sp
                        //                             : 10.sp),
                        //                   ),
                        //                   Text(
                        //                     "Under Review",
                        //                     style: GoogleFonts.wixMadeforDisplay(
                        //                         color: tBlack,
                        //                         fontWeight: FontWeight.w600,
                        //                         fontSize: isTab(context)
                        //                             ? 8.sp
                        //                             : 10.sp),
                        //                   ),
                        //                 ],
                        //               ),
                        //               SizedBox(
                        //                 height: 1.h,
                        //               ),
                        //               Padding(
                        //                 padding: EdgeInsets.all(0.0),
                        //                 child: LinearProgressIndicator(
                        //                   backgroundColor:
                        //                       Colors.grey.withOpacity(0.4),
                        //                   borderRadius: BorderRadius.circular(25),
                        //                   color: Color(0XFFEC4899),
                        //                   minHeight: 10,
                        //                   value: 0.5,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        // SizedBox(
                        //   height: 2.h,
                        // ),
                        GradientText(
                          "Keep practicing to master your skills!",
                          gradient: LinearGradient(
                            colors: [
                              Color(0XFFA855F7),
                              Color(0XFFEC4899),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          style: TextStyle(
                              fontSize: isTab(context) ? 10.sp : 12.sp,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                      ],
                    ),
                  ),

                  // Text("Keep practicing to master your skills!")
                ],
              ),
            ),
          ),
        ));
  }
}
