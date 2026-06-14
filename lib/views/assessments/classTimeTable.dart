import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';
import '../../../responsive.dart';

class AssignmentTimeTable extends StatefulWidget {
  const AssignmentTimeTable({Key? key, this.viewAssignmentDetails})
      : super(key: key);
  final viewAssignmentDetails;

  @override
  State<AssignmentTimeTable> createState() => _AssignmentTimeTableState();
}

class _AssignmentTimeTableState extends State<AssignmentTimeTable> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            // width: MediaQuery.of(context).size.width * 0.25,
            decoration: BoxDecoration(
                border: Border.all(color: tPrimaryColor, width: 2)),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 0.6.h, horizontal: 0.2.w),
              child: Center(
                child: Text(
                  widget.viewAssignmentDetails['student_details']
                      ['student_class']['title'],
                  style: TextStyle(
                      fontSize: isTab(context) ? 20.sp : 12.sp,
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
                widget.viewAssignmentDetails['assignment_details']
                    ['subject_details']['subject_name'],
                style: TextStyle(
                    color: tBlack,
                    fontSize: isTab(context) ? 10.sp : 9.sp,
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
                  Text(
                    widget.viewAssignmentDetails['student_details']
                        ['academic_year']['created_on'],
                    style: TextStyle(
                        color: tGray,
                        fontSize: isTab(context) ? 8.sp : 8.sp,
                        fontWeight: FontWeight.w500),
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
                    text: '',
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 9.sp : 11.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  //   WidgetSpan(
                  //     child: Transform.translate(
                  //       offset: const Offset(0.0, -1.0),
                  //       child: Text(
                  //         'th',
                  //         style: GoogleFonts.nunito(
                  //             color: tGray,
                  //             fontSize: isTab(context) ? 9.sp : 11.sp,
                  //             fontWeight: FontWeight.w600),
                  //       ),
                  //     ),
                  //   ),
                  //   TextSpan(
                  //     text: " March",
                  //     style: GoogleFonts.nunito(
                  //         color: tGray,
                  //         fontSize: isTab(context) ? 9.sp : 11.sp,
                  //         fontWeight: FontWeight.w600),
                  //   ),
                ]),
              ),

              // Text(
              //   '28th March',
              //   style: TextStyle(
              //       color: tGray,
              //       fontSize: isTab(context) ? 9.sp : 11.sp,
              //       fontWeight: FontWeight.w600),
              // ),
              SizedBox(
                height: 1.5.h,
              ),

              Container(
                margin: EdgeInsets.only(left: 10),
                child: RichText(
                  text: TextSpan(children: [
                    TextSpan(
                      text: widget.viewAssignmentDetails['student_details']
                          ['student_section']['section_name'],
                      style: GoogleFonts.nunito(
                          color: tPrimaryColor,
                          fontSize: isTab(context) ? 9.sp : 11.sp,
                          fontWeight: FontWeight.w700),
                    ),
                    // WidgetSpan(
                    //   child: Transform.translate(
                    //     offset: const Offset(0.0, -3.0),
                    //     child: Text(
                    //       'th',
                    //       style: GoogleFonts.nunito(
                    //           color: tPrimaryColor,
                    //           fontSize: isTab(context) ? 9.sp : 11.sp,
                    //           fontWeight: FontWeight.w700),
                    //     ),
                    //   ),
                    // ),
                    TextSpan(
                      text: '',
                      style: GoogleFonts.nunito(
                          color: tPrimaryColor,
                          fontSize: isTab(context) ? 9.sp : 11.sp,
                          fontWeight: FontWeight.w700),
                    ),
                  ]),
                ),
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
  }
}
