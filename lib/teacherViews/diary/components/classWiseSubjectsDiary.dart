import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../responsive.dart';

class ClassWiseSubjectsDiary extends StatefulWidget {
  ClassWiseSubjectsDiary({Key? key, required this.classList}) : super(key: key);

  final classList;

  @override
  State<ClassWiseSubjectsDiary> createState() => _ClassWiseSubjectsDiaryState();
}

class _ClassWiseSubjectsDiaryState extends State<ClassWiseSubjectsDiary> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            '${widget.classList['subject']}',
            style: GoogleFonts.nunito(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 14.sp,
                fontWeight: FontWeight.w700),
          ),
          SizedBox(
            height: 1.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Image.asset(
              //   Images.VECTOR,
              //   scale: isTab(context) ? 2 : 4,
              // ),
              Row(
                children: [
                  Icon(Icons.timelapse ,size:     isTab(context) ? 3.5.h : 4.h,),
                  SizedBox(width: 2),
                  Text(
                    '${widget.classList['time_from']} to ${widget.classList['time_to']}',
                    style: GoogleFonts.nunito(
                        color: tGray,
                        fontSize: isTab(context) ? 10.sp : 9.5.sp,
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                  ),
                ],
              ),

              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: isTab(context) ? 40.w : 40.w,
                      child: Text(
                        // 'hhhhh',
                        '${widget.classList['class']}',
                        style: GoogleFonts.nunito(
                          color: tPrimaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
