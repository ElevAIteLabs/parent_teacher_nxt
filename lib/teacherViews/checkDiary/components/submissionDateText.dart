import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';

import 'package:flutter/material.dart';
// import 'package:calendar_date_picker2/calendar_date_picker2.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:date_picker_timeline/date_picker_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

class SubmissionDateText extends StatefulWidget {
  final DateTime submissionDate;
  final Function getDubmissionDate;
  const SubmissionDateText(
      {required this.submissionDate, required this.getDubmissionDate});

  @override
  State<SubmissionDateText> createState() => _SubmissionDateTextState();
}

class _SubmissionDateTextState extends State<SubmissionDateText> {
  TextEditingController textarea = TextEditingController();
  DateTime? pickedDate;
  getDateformate(date) {
    var createDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(date));

    return createDate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
          left: isTab(context) ? 3.5.w : 3.5.w,
          right: isTab(context) ? 3.5.w : 3.5.w,
          top: isTab(context) ? 2.5.h : 2.h),
      padding: EdgeInsets.symmetric(
          horizontal: isTab(context) ? 3.5.w : 3.5.w,
          vertical: isTab(context) ? 2.h : 2.h),
      decoration: BoxDecoration(
          color: tBackground, borderRadius: BorderRadius.circular(6)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            getDateformate(widget.submissionDate.toString()),
            style: TextStyle(
                color: Colors.black,
                fontSize: isTab(context) ? 9.sp : 12.sp,
                fontWeight: FontWeight.w500),
          ),
          InkWell(
            onTap: () async {
              pickedDate = await showDatePicker(
                  context: context,
                  initialDate: widget.submissionDate,
                   builder: (BuildContext context, Widget? child) {
      return Theme(
        data: ThemeData.light().copyWith(
          primaryColor: tPrimaryColor, // Header background color
          // Selected date color
          colorScheme: ColorScheme.light(primary: tPrimaryColor), // Header text color
          buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary), // Button text color
          dialogBackgroundColor: Colors.white, // Background color of the calendar
        ),
        child: child!,
      );
    },
                  firstDate: DateTime(1950),
                  //DateTime.now() - not to allow to choose before today.
                  lastDate: DateTime(2100));
                  
              if (pickedDate != null) {
                widget.getDubmissionDate(pickedDate);
              }
            },
            child: Image.asset(
              Images.CALENDARICON,
              scale: isTab(context) ? 3 : 4,
              color: tPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
