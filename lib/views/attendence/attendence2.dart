// ignore_for_file: override_on_non_overriding_member, unused_field

import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../constants/constants.dart';
import '../../constants/imageConstant.dart';

class Attendence2 extends StatefulWidget {
  const Attendence2({Key? key, this.studentDetails}) : super(key: key);
  final studentDetails;

  @override
  State<Attendence2> createState() => _Attendence2State();
}

class _Attendence2State extends State<Attendence2> {
  @override
  DateTime selectedDate = DateTime.now();
  DateTime? _selectedDay;
  DateTime? _focusedDay;
  _getHolidays(day) {
    return day == DateTime.utc(2021, 12, 02);
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tWhite,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: tWhite,
        centerTitle: true,
        title: Text('Attendence',
            style: TextStyle(
                color: tBlack,
                fontSize: isTab(context) ? 13.sp : 16.sp,
                fontWeight: FontWeight.w500)),
        leading: GestureDetector(
          onTap: () {
            Estu.navigateBack(context);
          },
          child: Container(
              margin: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: Image.asset(
                Images.ARROWLEFT,
                scale: 4,
              )),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 3.h,
            ),
            Container(
              decoration: BoxDecoration(color: tWhite, boxShadow: [tBoxShadow]),
              child: Column(children: [
                Stack(
                  children: [
                    SizedBox(
                      height: 4.h,
                    ),
                    Positioned(
                      top: -20,
                      right: -30,
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                            color: tWhite,
                            border: Border.all(color: tWhite, width: 4),
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [tBoxShadow]),
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                              color: tPrimaryColor,
                              borderRadius: BorderRadius.circular(40)),
                          child: Image.asset(
                            Images.ATTENDENCE,
                            scale: 4,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                Text(
                  'Attendence',
                  style: TextStyle(
                      color: tBlack,
                      fontFamily: 'nonito',
                      fontSize: isTab(context) ? 10.sp : 14.sp,
                      fontWeight: FontWeight.w500),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10, left: 25, right: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: tPrimaryColor,
                                  borderRadius: BorderRadius.circular(70),
                                ),
                              ),
                              SizedBox(
                                width: 0.8.w,
                              ),
                              Text(
                                'Present',
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: tredcolor,
                                  borderRadius: BorderRadius.circular(70),
                                ),
                              ),
                              SizedBox(
                                width: 0.8.w,
                              ),
                              Text(
                                'Absent',
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: tGray,
                                  borderRadius: BorderRadius.circular(70),
                                ),
                              ),
                              SizedBox(
                                width: 0.8.w,
                              ),
                              Text(
                                'Holiday',
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Center(
                  child: TableCalendar(
                      focusedDay: DateTime.now(),
                      firstDay: DateTime.utc(1990, 10, 20),
                      lastDay: DateTime.utc(2050, 10, 20),
                      headerVisible: true,
                      sixWeekMonthsEnforced: true,
                      weekendDays: [DateTime.sunday, 6],
                      holidayPredicate: (day) => _getHolidays(day),
                      selectedDayPredicate: (day) {
                        return isSameDay(_selectedDay, day);
                      },
                      onDaySelected: (selectedDay, focusedDay) {
                        if (!isSameDay(_selectedDay, selectedDay)) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });
                        }
                      },
                      rowHeight: 42,
                      daysOfWeekVisible: true,
                      shouldFillViewport: false,
                      headerStyle: HeaderStyle(
                        leftChevronIcon: Card(
                          color: Color(0xfff5f5f5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              width: 1,
                              color: Color(0xffc4c4c4),
                            ),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Icon(
                            Icons.chevron_left,
                            color: tBlack,
                            size: 28,
                          ),
                        ),
                        formatButtonVisible: false,
                        rightChevronIcon: Card(
                          color: Color(0xfff5f5f5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              width: 1,
                              color: Color(0xffc4c4c4),
                            ),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Icon(
                            Icons.chevron_right,
                            color: tBlack,
                            size: 28,
                          ),
                        ),
                        titleCentered: true,
                        titleTextStyle: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w600),
                      ),
                      calendarStyle: CalendarStyle(
                          defaultTextStyle: TextStyle(
                              color: tPrimaryColor,
                              fontWeight: FontWeight.w400),
                          weekendDecoration: BoxDecoration(
                            color: tWhite,
                            //                     gradient: LinearGradient(colors: [tGray, tGray],    begin: Alignment.bottomLeft,
                            //  end: Alignment.topRight,)
                          ),
                          holidayTextStyle: TextStyle(
                            backgroundColor: tPrimaryColor,
                            color: tWhite,
                          ),
                          selectedDecoration: BoxDecoration(
                            color: tPrimaryColor,
                            shape: BoxShape.circle,
                          ),
                          holidayDecoration: BoxDecoration(
                            color: tGray,
                            shape: BoxShape.circle,
                          ),
                          todayDecoration: BoxDecoration(
                            color: tWhite,
                            shape: BoxShape.circle,
                          ),
                          isTodayHighlighted: true,
                          weekendTextStyle: TextStyle(color: tGray),
                          todayTextStyle: TextStyle(
                              fontSize: 15,
                              color: tredcolor,
                              fontWeight: FontWeight.w600))),
                ),
              ]),
            ),
            SizedBox(
              height: 2.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                        color: tWhite,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [tBoxShadow]),
                    child: ListView.builder(
                        itemCount: 4,
                        shrinkWrap: true,
                        physics: ScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (BuildContext Context, int index) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                index == 0
                                    ? 'Picked'
                                    : index == 1
                                        ? 'Reaches'
                                        : index == 2
                                            ? 'Left'
                                            : 'Dropped',
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                width: index == 0
                                    ? 15.w
                                    : index == 1
                                        ? 11.3.w
                                        : index == 2
                                            ? 20.7.w
                                            : 11.w,
                              ),
                              Column(
                                children: [
                                  SizedBox(
                                    height: index == 0 ? 0.7.h : 0,
                                  ),
                                  Container(
                                    height: 15,
                                    width: 15,
                                    decoration: BoxDecoration(
                                        color: tPrimaryColor,
                                        border: Border.all(
                                            color:
                                                Colors.green.withOpacity(0.9),
                                            width: 2),
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                  ),
                                  index == 3
                                      ? Container()
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 3,
                                              height: index == 0
                                                  ? 16.h
                                                  : index == 1
                                                      ? 16.h
                                                      : 14.h,
                                              color: tPrimaryColor,
                                            )
                                          ],
                                        )
                                ],
                              ),
                              SizedBox(
                                width: 7.w,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    index == 0
                                        ? '08:00 AM'
                                        : index == 1
                                            ? '08:00 AM'
                                            : '08:00 PM',
                                    style: TextStyle(
                                        color: tGray,
                                        fontSize: isTab(context) ? 9.sp : 12.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: 0.5.h,
                                  ),
                                  Text(
                                    index == 0
                                        ? 'Ayyappa Society, Madhapu'
                                        : index == 1
                                            ? 'at School'
                                            : index == 2
                                                ? 'at School'
                                                : 'Ayyappa Society, Madhapu',
                                    style: TextStyle(
                                        color: tGray,
                                        fontSize: isTab(context) ? 7.sp : 10.sp,
                                        fontWeight: FontWeight.w500),
                                  )
                                ],
                              )
                            ],
                          );
                        })),
              ),
            )
          ],
        ),
      ),
    );
  }
}
