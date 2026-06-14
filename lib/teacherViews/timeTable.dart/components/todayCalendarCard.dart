import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
// import 'package:intl/intl.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../responsive.dart';

class TodayCalendarcard extends StatefulWidget {
  const TodayCalendarcard({Key? key}) : super(key: key);

  @override
  State<TodayCalendarcard> createState() => _TodayCalendarcardState();
}

class _TodayCalendarcardState extends State<TodayCalendarcard> {
  DateTime? pickedDate;
  // getDateformate(date) {
  //   var createDate = DateFormat('dd MMMM, yyyy').format(DateTime.parse(date));

  //   return createDate;
  // }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isTab(context) ? 3.5.w : 3.5.w,
          vertical: isTab(context) ? 1.5.h : 1.5.h),
      margin: EdgeInsets.only(
          bottom: isTab(context) ? 2.h : 2.h, top: isTab(context) ? 0.h : 0.h),
      decoration: BoxDecoration(
          color: tWhite,
          borderRadius: BorderRadius.circular(0),
          boxShadow: [tBoxShadow]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Text(
          //   'Today, 08 March, 2023',
          //   style: GoogleFonts.nunito(
          //       color: tBlack,
          //       fontSize: isTab(context) ? 10.sp : 14.sp,
          //       fontWeight: FontWeight.w700),
          // ),
          // Text(
          //   pickedDate == null
          //       ? getDateformate(DateTime.now().toString()).toString()
          //       : getDateformate(pickedDate.toString()),
          //   style: TextStyle(
          //       color: Colors.black,
          //       fontSize: isTab(context) ? 9.sp : 12.sp,
          //       fontWeight: FontWeight.w500),
          // ),
          GestureDetector(
              onTap: () async {
                pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1950),
                    //DateTime.now() - not to allow to choose before today.
                    lastDate: DateTime(2100));
                setState(() {});
              },
              child: Image.asset(
                Images.CALENDAR,
                scale: isTab(context) ? 2 : 3,
              ))
        ],
      ),
    );
  }
}
