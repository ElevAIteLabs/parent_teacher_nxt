import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';
import '../../../responsive.dart';

class ClassTimeTable extends StatefulWidget {
  const ClassTimeTable({Key? key, this.viewDairyDetails}) : super(key: key);
  final viewDairyDetails;

  @override
  State<ClassTimeTable> createState() => _ClassTimeTableState();
}

class _ClassTimeTableState extends State<ClassTimeTable> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(
                border: Border.all(color: tPrimaryColor, width: 2)),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 0.6.h, horizontal: 0.w),
              child: Center(
                child: Text(
                  widget.viewDairyDetails['student_dairy_details']['class']
                      .toString(),
                  style: TextStyle(
                      fontSize: isTab(context) ? 12.sp : 12.sp,
                      color: tPrimaryColor),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 2.w,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.viewDairyDetails['student_dairy_details']['subject']
                    .toString(),
                style: TextStyle(
                    color: tBlack,
                    fontSize: isTab(context) ? 10.sp : 10.sp,
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(
                height: 1.h,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    Images.TIME2,
                    scale: isTab(context) ? 2 : 3.5,
                  ),
                  SizedBox(width: 1.5.w),
                  Container(
                    // width: MediaQuery.of(context).size.width * 0.3,
                    child: Text(
                      '10am to 11am',
                      style: TextStyle(
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 8.sp,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                    text: widget.viewDairyDetails['student_dairy_details']
                            ['submission_date']
                        .toString(),
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 9.sp : 8.sp,
                        fontWeight: FontWeight.w600),
                  ),
                ]),
              ),

              SizedBox(
                height: 1.h,
              ),
              Container(
                margin: EdgeInsets.only(left: 10),
                child: Container(
                  // width: MediaQuery.of(context).size.width * 0.2,
                  child: Text(
                    '(${widget.viewDairyDetails['student_dairy_details']['section'].toString()})',
                    style: GoogleFonts.nunito(
                        color: tPrimaryColor,
                        fontSize: isTab(context) ? 9.sp : 8.sp,
                        fontWeight: FontWeight.w700),
                  ),
                ),

                // RichText(
                //   text: TextSpan(children: [
                //     TextSpan(
                //       text: widget.viewDairyDetails['student_dairy_details']
                //               ['class']
                //           .toString(),
                //       style: GoogleFonts.nunito(
                //           color: tPrimaryColor,
                //           fontSize: isTab(context) ? 9.sp : 11.sp,
                //           fontWeight: FontWeight.w700),
                //     ),
                //     // WidgetSpan(
                //     //   child: Transform.translate(
                //     //     offset: const Offset(0.0, -3.0),
                //     //     child: Text(
                //     //       'th',
                //     //       style: GoogleFonts.nunito(
                //     //           color: tPrimaryColor,
                //     //           fontSize: isTab(context) ? 9.sp : 11.sp,
                //     //           fontWeight: FontWeight.w700),
                //     //     ),
                //     //   ),
                //     // ),
                //     TextSpan(
                //       text:
                //           '(${widget.viewDairyDetails['student_dairy_details']['section'].toString()})',
                //       style: GoogleFonts.nunito(
                //           color: tPrimaryColor,
                //           fontSize: isTab(context) ? 9.sp : 11.sp,
                //           fontWeight: FontWeight.w700),
                //     ),
                //   ]),
                // ),
              ),
              // Text(
              //   '9th (B)',
              //   style: TextStyle(
              //       color: tPrimaryColor,
              //       fontSize: isTab(context) ? 9.sp : 11.sp,
              //       fontWeight: FontWeight.w700),
              // ),
            ],
          ),
        ],
      ),
    );

    // Padding(
    //   padding: EdgeInsets.symmetric(vertical: 2.h),
    //   child: Row(
    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //     children: [
    //       Container(
    //         decoration: BoxDecoration(
    //             border: Border.all(color: tPrimaryColor, width: 2)),
    //         child: Padding(
    //           padding: EdgeInsets.symmetric(vertical: 0.6.h, horizontal: 0.1.w),
    //           child: Center(
    //             child: Text(
    //               widget.viewDairyDetails['student_dairy_details']['class']
    //                   .toString(),
    //               style: TextStyle(
    //                   fontSize: isTab(context) ? 24.sp : 22.sp,
    //                   color: tPrimaryColor),
    //             ),
    //           ),
    //         ),
    //       ),
    //       SizedBox(
    //         width: 1.w,
    //       ),
    //       Container(
    //         width: MediaQuery.of(context).size.width * 0.3,
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Text(
    //               widget.viewDairyDetails['student_dairy_details']['subject']
    //                   .toString(),
    //               style: TextStyle(
    //                   color: tBlack,
    //                   fontSize: isTab(context) ? 10.sp : 14.sp,
    //                   fontWeight: FontWeight.w700),
    //             ),
    //             SizedBox(
    //               height: 1.h,
    //             ),
    //             Row(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 Image.asset(
    //                   Images.TIME2,
    //                   scale: isTab(context) ? 2 : 3.5,
    //                 ),
    //                 SizedBox(width: 1.5.w),
    //                 Text(
    //                   '10:00am to 11:00am',
    //                   style: TextStyle(
    //                       color: tGray,
    //                       fontSize: isTab(context) ? 8.sp : 11.sp,
    //                       fontWeight: FontWeight.w500),
    //                 ),
    //               ],
    //             ),
    //           ],
    //         ),
    //       ),
    //       Spacer(),
    //       Container(
    //         width: MediaQuery.of(context).size.width * 0.3,
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             RichText(
    //               text: TextSpan(children: [
    //                 TextSpan(
    //                   text: widget.viewDairyDetails['student_dairy_details']
    //                           ['submission_date']
    //                       .toString(),
    //                   style: GoogleFonts.nunito(
    //                       color: tGray,
    //                       fontSize: isTab(context) ? 9.sp : 11.sp,
    //                       fontWeight: FontWeight.w600),
    //                 ),
    //                 //   WidgetSpan(
    //                 //     child: Transform.translate(
    //                 //       offset: const Offset(0.0, -1.0),
    //                 //       child: Text(
    //                 //         'th',
    //                 //         style: GoogleFonts.nunito(
    //                 //             color: tGray,
    //                 //             fontSize: isTab(context) ? 9.sp : 11.sp,
    //                 //             fontWeight: FontWeight.w600),
    //                 //       ),
    //                 //     ),
    //                 //   ),
    //                 //   TextSpan(
    //                 //     text: " March",
    //                 //     style: GoogleFonts.nunito(
    //                 //         color: tGray,
    //                 //         fontSize: isTab(context) ? 9.sp : 11.sp,
    //                 //         fontWeight: FontWeight.w600),
    //                 //   ),
    //               ]),
    //             ),

    //             // Text(
    //             //   '28th March',
    //             //   style: TextStyle(
    //             //       color: tGray,
    //             //       fontSize: isTab(context) ? 9.sp : 11.sp,
    //             //       fontWeight: FontWeight.w600),
    //             // ),
    //             SizedBox(
    //               height: 1.5.h,
    //             ),

    //             Container(
    //               margin: EdgeInsets.only(left: 10),
    //               child: RichText(
    //                 text: TextSpan(children: [
    //                   TextSpan(
    //                     text: widget.viewDairyDetails['student_dairy_details']
    //                             ['class']
    //                         .toString(),
    //                     style: GoogleFonts.nunito(
    //                         color: tPrimaryColor,
    //                         fontSize: isTab(context) ? 9.sp : 11.sp,
    //                         fontWeight: FontWeight.w700),
    //                   ),
    //                   // WidgetSpan(
    //                   //   child: Transform.translate(
    //                   //     offset: const Offset(0.0, -3.0),
    //                   //     child: Text(
    //                   //       'th',
    //                   //       style: GoogleFonts.nunito(
    //                   //           color: tPrimaryColor,
    //                   //           fontSize: isTab(context) ? 9.sp : 11.sp,
    //                   //           fontWeight: FontWeight.w700),
    //                   //     ),
    //                   //   ),
    //                   // ),
    //                   TextSpan(
    //                     text:
    //                         '(${widget.viewDairyDetails['student_dairy_details']['section'].toString()})',
    //                     style: GoogleFonts.nunito(
    //                         color: tPrimaryColor,
    //                         fontSize: isTab(context) ? 9.sp : 11.sp,
    //                         fontWeight: FontWeight.w700),
    //                   ),
    //                 ]),
    //               ),
    //             ),
    //             // Text(
    //             //   '9th (B)',
    //             //   style: TextStyle(
    //             //       color: tPrimaryColor,
    //             //       fontSize: isTab(context) ? 9.sp : 11.sp,
    //             //       fontWeight: FontWeight.w700),
    //             // ),
    //           ],
    //         ),
    //       ),

    //     ],
    //   ),
    // );
  }
}
