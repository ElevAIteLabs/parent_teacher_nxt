import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
// import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

class SubmissionDateText extends StatefulWidget {
  const SubmissionDateText({Key? key, this.submissionDate}) : super(key: key);
  final submissionDate;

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
      // margin: EdgeInsets.only(top: 2.h),
      padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 2.h),
      decoration: BoxDecoration(
          color: tBackground, borderRadius: BorderRadius.circular(6)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.submissionDate,
            style: TextStyle(
                color: tGray,
                fontSize: isTab(context) ? 9.sp : 12.sp,
                fontWeight: FontWeight.w500),
          ),
          // InkWell(
          //     onTap: () async {
          //       pickedDate = await showDatePicker(
          //           context: context,
          //           initialDate: DateTime.now(),
          //           firstDate: DateTime(1950),
          //           //DateTime.now() - not to allow to choose before today.
          //           lastDate: DateTime(2100));
          //       setState(() {});
          //     },
          //     child: Image.asset(
          //       Images.CALENDER_ICON,
          //       color: tGray,
          //       scale: isTab(context) ? 3 : 3.5,
          //     )
          //     //  Icon(
          //     //   Icons.calendar_month,
          //     //   color: tGray,
          //     // ),
          //     ),
        ],
      ),
    );
  }
}
