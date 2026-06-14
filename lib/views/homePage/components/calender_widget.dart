// import 'dart:developer';

// import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:flutter/material.dart';

// import 'package:flutter_calendar_carousel/flutter_calendar_carousel.dart'
//     show CalendarCarousel;
// import 'package:flutter_calendar_carousel/classes/event.dart';
// import 'package:flutter_calendar_carousel/classes/event_list.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart' show DateFormat;
// import 'package:sizer/sizer.dart';

// const STATUS_PRESENT = 1;
// const STATUS_ABSENT = 2;
// const STATUS_LEAVE = 3;

// class CalendarPage extends StatefulWidget {
//   CalendarPage({
//     Key? key,
//     this.attendanceData,
//   }) : super(key: key);
//   final attendanceData;
//   @override
//   _CalendarPageState createState() => new _CalendarPageState();
// }

// class _CalendarPageState extends State<CalendarPage> {
//   // List<Map<String, dynamic>> dates = [
//   //   {"date": "2024-01-10", "attendance": "Present"},
//   //   {"date": "2024-01-11", "attendance": "Absent"},
//   //   {"date": "2024-01-12", "attendance": "Present"},
//   //   {"date": "2024-01-13", "attendance": "Present"},
//   //   {"date": "2024-01-14", "attendance": "Absent"},
//   //   {"date": "2024-01-15", "attendance": "Present"},
//   //   {"date": "2024-01-16", "attendance": "Absent"},
//   //   {"date": "2024-01-17", "attendance": "Present"},
//   //   {"date": "2024-01-18", "attendance": "Present"},
//   //   {"date": "2024-01-19", "attendance": "Absent"},
//   // ];

//   DateTime _currentDate = DateTime.now();
//   DateTime _currentDate2 = DateTime.now();
//   String _currentMonth = DateFormat.yMMM().format(DateTime.now());
//   DateTime _targetDateTime = DateTime.now();
//   DateTime defaultDate = DateTime.now();

//   List<DateTime> presentDates = [];
//   List<DateTime> absentDates = [];

//   void updateAttendanceDates() {
//     if (widget.attendanceData != null && widget.attendanceData != null) {
//       final absentData = widget.attendanceData['absent'];
//       final presentData = widget.attendanceData['present'];

//       absentDates = absentData
//           .where((entry) => entry['attendance'] == 'NO')
//           .map((entry) => DateTime.parse(entry['date']))
//           .toList();

//       presentDates = presentData
//           .where((entry) => entry['attendance'] == 'YES')
//           .map((entry) => DateTime.parse(entry['date']))
//           .toList();
//     }
//   }

//   static Widget _eventIcon(String day) => Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: tGreen.withOpacity(0.2),
//           shape: BoxShape.rectangle,
//         ),
//         child: Align(
//           alignment: Alignment.topRight,
//           child: Icon(
//             Icons.check,
//             size: 15,
//             color: tGreen,
//           ),
//         ),
//       );
//   static Widget _eventIcons(String day) => Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: tredcolor.withOpacity(0.2),
//           shape: BoxShape.rectangle,
//         ),
//         child: Align(
//           alignment: Alignment.topRight,
//           child: Icon(
//             Icons.close,
//             size: 15,
//             color: tredcolor,
//           ),
//         ),
//       );

//   EventList<Event> _markedDateMap = EventList<Event>(
//     events: {},
//   );

//   void initState() {
//     _currentDate = DateTime.now();
//     _currentDate2 = DateTime.now();
//     _currentMonth = DateFormat.yMMM().format(DateTime.now());
//     _targetDateTime = DateTime.now();
//     defaultDate = DateTime.now();
//     // // Additional initialization code...
//     // updateAttendanceDates();
//     _generateMarkedDateMap();

//     super.initState();
//   }

//   addMarker(dateTime) {
//     for (int i = 0; i < 10; i++) {
//       _markedDateMap.add(
//           presentDates[i],
//           Event(
//               date: presentDates[i],
//               icon: _eventIcon(presentDates[i].day.toString())));
//     }
//     for (int i = 0; i < 10; i++) {
//       _markedDateMap.add(
//           absentDates[i],
//           Event(
//               date: absentDates[i],
//               icon: _eventIcons(absentDates[i].day.toString())));
//     }
//   }

//   void _generateMarkedDateMap() {
//     for (var item in widget.attendanceData) {
//       DateTime date = DateTime.parse(item['date']);
//       var attendance = item['attendance']; // Assuming attendance is an integer
//       log(attendance.toString());
//       Color eventColor = attendance == STATUS_PRESENT
//           ? Colors.green.withOpacity(0.4) // Light red for absent
//           : attendance == STATUS_ABSENT
//               ? tredcolor.withOpacity(0.2)
//               : attendance == STATUS_LEAVE
//                   ? tLightGray.withOpacity(0.3)
//                   : tWhite;
//       var eventIcon = attendance == STATUS_PRESENT
//           ? Icons.check // Icon for absent (e.g., wrong tick)
//           : attendance == STATUS_ABSENT
//               ? Icons.close
//               : attendance == STATUS_LEAVE
//                   ? null
//                   : null; // Icon for present (e.g., right tick)
//       Color iconColor = attendance == STATUS_PRESENT
//           ? Colors.green.shade900
//           : attendance == STATUS_ABSENT
//               ? tredcolor
//               : attendance == STATUS_LEAVE
//                   ? tGray.withOpacity(0.2)
//                   : tWhite;
//       _markedDateMap.add(
//         date,
//         Event(
//           date: date,
//           title: attendance.toString(),
//           icon: Container(
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: eventColor,
//               ),
//               color: eventColor,
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(4.0),
//               child: Align(
//                 alignment: Alignment.topRight,
//                 child: Icon(
//                   eventIcon,
//                   size: 10,
//                   color: iconColor,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       );
//     }
//   }

//   List namelist = ['Present', 'Absent', 'Not Marked'];
//   List namecolor = [
//     Colors.green.withOpacity(0.4),
//     tredcolor.withOpacity(0.2),
//     tLightGray.withOpacity(0.3)
//   ];

//   @override
//   Widget build(BuildContext context) {
//     // final _calendarCarouselNoHeader = CalendarCarousel<Event>(
//     //   selectedDayTextStyle: GoogleFonts.nunito(
//     //     color: tBlack,
//     //     fontWeight: FontWeight.w600,
//     //   ),
//     //   todayTextStyle: GoogleFonts.nunito(
//     //     color: tBlack,
//     //     fontWeight: FontWeight.w600,
//     //   ),
//     //   weekendTextStyle: GoogleFonts.nunito(
//     //     color: tBlack,
//     //     fontWeight: FontWeight.w600,
//     //   ),
//     //   weekdayTextStyle: GoogleFonts.nunito(
//     //     color: tBlack,
//     //     fontWeight: FontWeight.w700,
//     //   ),
//     //   todayBorderColor: tPrimaryColor,
//     //   selectedDayBorderColor: tlightGray.withOpacity(0.6),
//     //   dayPadding: 0.0,
//     //   markedDateIconMargin: 0.0,
//     //   daysHaveCircularBorder: false,
//     //   showOnlyCurrentMonthDate: false,
//     //   thisMonthDayBorderColor: tlightGray.withOpacity(0.4),
//     //   weekDayMargin: EdgeInsets.only(bottom: 15, top: 15),
//     //   headerMargin: EdgeInsets.only(bottom: 0, top: 0),
//     //   weekFormat: false,
//     //   prevMonthDayBorderColor: tlightGray.withOpacity(0.6),
//     //   firstDayOfWeek: 0,
//     //   nextMonthDayBorderColor: tlightGray.withOpacity(0.3),
//     //   selectedDayButtonColor: Colors.transparent,
//     //   showIconBehindDayText: true,
//     //   staticSixWeekFormat: true,
//     //   markedDatesMap: _markedDateMap,
//     //   height: 420.0,
//     //   selectedDateTime: defaultDate,
//     //   targetDateTime: _targetDateTime,

//     //   customGridViewPhysics: NeverScrollableScrollPhysics(),
//     //   showHeader: false,
//     //   dayButtonColor: tWhite,
//     //   markedDateShowIcon: true,
//     //   markedDateIconMaxShown: 2,
//     //   todayButtonColor: Colors.yellow.shade200,
//     //   minSelectedDate: _currentDate.subtract(Duration(days: 360)),
//     //   maxSelectedDate: _currentDate.add(Duration(days: 0)),
//     //   markedDateIconBuilder: (event) {
//     //     return event.icon ?? Icon(Icons.circle);
//     //   },
//     //   onDayPressed: (date, events) {
//     //     setState(() {
//     //       //
//     //       _targetDateTime = date;
//     //       log(date.toString());
//     //     });
//     //   },
//     //   onCalendarChanged: (DateTime date) {
//     //     this.setState(() {
//     //       _targetDateTime = date;
//     //       _currentMonth = DateFormat.yMMM().format(_targetDateTime);
//     //     });
//     //   },
//     //   onDayLongPressed: (DateTime date) {
//     //     print('long pressed date $date');
//     //   },
//     // );

//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           SizedBox(
//             height: 20,
//           ),
//           Container(
//               decoration: BoxDecoration(
//                 boxShadow: [tBoxShadow],
//                 color: tWhite,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: <Widget>[
//                   Container(
//                     margin: EdgeInsets.only(
//                       top: 30.0,
//                       bottom: 16.0,
//                       left: 16.0,
//                       right: 16.0,
//                     ),
//                     child: new Row(
//                       children: <Widget>[
//                         Expanded(
//                             child: Text(
//                           _currentMonth,
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 20.sp,
//                           ),
//                         )),
//                         TextButton(
//                           child: Icon(
//                             Icons.keyboard_arrow_left,
//                             color: tGray,
//                             size: isTab(context) ? 20 : 30,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               _targetDateTime = DateTime(_targetDateTime.year,
//                                   _targetDateTime.month - 1);
//                               _currentMonth =
//                                   DateFormat.yMMM().format(_targetDateTime);
//                             });
//                           },
//                         ),
//                         TextButton(
//                           child: Icon(
//                             Icons.keyboard_arrow_right,
//                             color: tGray,
//                             size: isTab(context) ? 20 : 30,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               print(_currentMonth);
//                               print('1');

//                               if (_targetDateTime.year < DateTime.now().year ||
//                                   (_targetDateTime.year ==
//                                           DateTime.now().year &&
//                                       _targetDateTime.month <
//                                           DateTime.now().month)) {
//                                 // Check if the selected date is before the current date
//                                 if (_targetDateTime.month == 12) {
//                                   // If current month is December, increment the year
//                                   _targetDateTime =
//                                       DateTime(_targetDateTime.year + 1, 1);
//                                 } else {
//                                   // Otherwise, increment the month
//                                   _targetDateTime = DateTime(
//                                       _targetDateTime.year,
//                                       _targetDateTime.month + 1);
//                                 }
//                                 print(_targetDateTime);
//                               }

//                               _currentMonth =
//                                   DateFormat.yMMM().format(_targetDateTime);
//                               print(_currentMonth);
//                               print('2');
//                             });
//                           },
//                         )
//                       ],
//                     ),
//                   ),
//                   // DatePicker(
//                   //   DateTime(2023),
//                   //   width: 50,
//                   //   height: 100,
//                   // ),
//                   Container(
//                     height: 350,
//                     margin: EdgeInsets.symmetric(horizontal: 16.0),
//                     child: CalendarCarousel<Event>(
//                       selectedDayTextStyle: GoogleFonts.nunito(
//                         color: tBlack,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       todayTextStyle: GoogleFonts.nunito(
//                         color: tBlack,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       weekendTextStyle: GoogleFonts.nunito(
//                         color: tBlack,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       weekdayTextStyle: GoogleFonts.nunito(
//                         color: tBlack,
//                         fontWeight: FontWeight.w700,
//                       ),
//                       todayBorderColor: tPrimaryColor,
//                       selectedDayBorderColor: tlightGray.withOpacity(0.6),
//                       dayPadding: 0.0,
//                       markedDateIconMargin: 0.0,
//                       daysHaveCircularBorder: false,
//                       showOnlyCurrentMonthDate: false,
//                       thisMonthDayBorderColor: tlightGray.withOpacity(0.4),
//                       weekDayMargin: EdgeInsets.only(bottom: 15, top: 15),
//                       headerMargin: EdgeInsets.only(bottom: 0, top: 0),
//                       weekFormat: false,
//                       prevMonthDayBorderColor: tlightGray.withOpacity(0.6),
//                       firstDayOfWeek: 0,
//                       nextMonthDayBorderColor: tlightGray.withOpacity(0.3),
//                       selectedDayButtonColor: Colors.yellow.shade300,
//                       showIconBehindDayText: true,
//                       staticSixWeekFormat: true,
//                       markedDatesMap: _markedDateMap,
//                       height: 420.0,
//                       selectedDateTime: _currentDate2,
//                       targetDateTime: _targetDateTime,
//                       customGridViewPhysics: NeverScrollableScrollPhysics(),
//                       showHeader: false,
//                       dayButtonColor: tWhite,
//                       markedDateShowIcon: true,
//                       markedDateIconMaxShown: 2,
//                       todayButtonColor: Colors.yellow.shade200,
//                       minSelectedDate:
//                           _currentDate.subtract(Duration(days: 360)),
//                       maxSelectedDate: _currentDate.add(Duration(days: 0)),
//                       markedDateIconBuilder: (event) {
//                         return event.icon ?? Icon(Icons.circle);
//                       },
//                       onDayPressed: (date, events) {
//                         setState(() {
//                           //
//                           _targetDateTime = date;
//                           log(date.toString());
//                         });
//                       },
//                       onCalendarChanged: (DateTime date) {
//                         this.setState(() {
//                           _targetDateTime = date;
//                           _currentMonth =
//                               DateFormat.yMMM().format(_targetDateTime);
//                         });
//                       },
//                       onDayLongPressed: (DateTime date) {
//                         print('long pressed date $date');
//                       },
//                     ),
//                   ), //
//                 ],
//               )),
//           SizedBox(
//             height: 20,
//           ),
//           Wrap(
//             spacing: 10,
//             runSpacing: 10,
//             children: [
//               ...List.generate(
//                   namelist.length,
//                   (index) => Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Container(
//                             margin: EdgeInsets.symmetric(horizontal: 10),
//                             padding: EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                                 color: namecolor[index],
//                                 border: Border.all(color: tBlack),
//                                 borderRadius: BorderRadius.circular(6)),
//                           ),
//                           Text(
//                             namelist[index],
//                             style: TextStyle(
//                               color: tBlack,
//                               fontSize: 10.sp,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ))
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           //   Padding(
//           //     padding: EdgeInsets.fromLTRB(15, 10, 15, 15),
//           //     child: Container(
//           //       decoration: BoxDecoration(
//           //         color: tWhite,
//           //         borderRadius: BorderRadius.circular(14),
//           //       ),
//           //       child: Padding(
//           //         padding: const EdgeInsets.all(10.0),
//           //         child: Column(
//           //           children: [
//           //             ClipRRect(
//           //               borderRadius: BorderRadius.circular(15),
//           //               child: Container(
//           //                 decoration: new BoxDecoration(
//           //                   color: tPrimaryColor.withOpacity(0.1),
//           //                 ),
//           //                 child: ListTile(
//           //                   leading: CircleAvatar(
//           //                     radius: 30,
//           //                     backgroundImage: NetworkImage(
//           //                       'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsoEAMYKHiwI5JH_IlxayW3-9UurHlASFy9A&usqp=CAU',
//           //                     ),
//           //                   ),
//           //                   title: Text(
//           //                     "Warder One",
//           //                     style: GoogleFonts.nunito(color: tBlack, fontSize: isTab(context) ? 10.sp : 18.sp, fontWeight: FontWeight.w700),
//           //                   ),
//           //                   subtitle: Text(
//           //                     "Warden",
//           //                     style: GoogleFonts.nunito(color: tGray, fontSize: isTab(context) ? 10.sp : 14.sp, fontWeight: FontWeight.w600),
//           //                   ),
//           //                   trailing: CircleAvatar(
//           //                     radius: 20,
//           //                     backgroundColor: tPrimaryColor,
//           //                     child: Center(
//           //                       child: Icon(
//           //                         Icons.call,
//           //                         color: tWhite,
//           //                       ),
//           //                     ),
//           //                   ),
//           //                 ),
//           //               ),
//           //             ),
//           //             SizedBox(
//           //               height: 10,
//           //             ),
//           //             ClipRRect(
//           //               borderRadius: BorderRadius.circular(15),
//           //               child: Container(
//           //                 decoration: new BoxDecoration(
//           //                   color: tPrimaryColor.withOpacity(0.1),
//           //                 ),
//           //                 child: ListTile(
//           //                   leading: CircleAvatar(
//           //                     radius: 30,
//           //                     backgroundImage: NetworkImage(
//           //                       'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsoEAMYKHiwI5JH_IlxayW3-9UurHlASFy9A&usqp=CAU',
//           //                     ),
//           //                   ),
//           //                   title: Text(
//           //                     "Warder One",
//           //                     style: GoogleFonts.nunito(color: tBlack, fontSize: isTab(context) ? 10.sp : 18.sp, fontWeight: FontWeight.w700),
//           //                   ),
//           //                   subtitle: Text(
//           //                     "Warden",
//           //                     style: GoogleFonts.nunito(color: tGray, fontSize: isTab(context) ? 10.sp : 14.sp, fontWeight: FontWeight.w600),
//           //                   ),
//           //                   trailing: CircleAvatar(
//           //                     radius: 20,
//           //                     backgroundColor: tPrimaryColor,
//           //                     child: Center(
//           //                       child: Icon(
//           //                         Icons.call,
//           //                         color: tWhite,
//           //                       ),
//           //                     ),
//           //                   ),
//           //                 ),
//           //               ),
//           //             ),
//           //             SizedBox(
//           //               height: 10,
//           //             ),
//           //             ClipRRect(
//           //               borderRadius: BorderRadius.circular(15),
//           //               child: Container(
//           //                 decoration: new BoxDecoration(
//           //                   color: tPrimaryColor.withOpacity(0.1),
//           //                 ),
//           //                 child: ListTile(
//           //                   leading: CircleAvatar(
//           //                     radius: 30,
//           //                     backgroundImage: NetworkImage(
//           //                       'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsoEAMYKHiwI5JH_IlxayW3-9UurHlASFy9A&usqp=CAU',
//           //                     ),
//           //                   ),
//           //                   title: Text(
//           //                     "Warder One",
//           //                     style: GoogleFonts.nunito(color: tBlack, fontSize: isTab(context) ? 10.sp : 18.sp, fontWeight: FontWeight.w700),
//           //                   ),
//           //                   subtitle: Text(
//           //                     "Warden",
//           //                     style: GoogleFonts.nunito(color: tGray, fontSize: isTab(context) ? 10.sp : 14.sp, fontWeight: FontWeight.w600),
//           //                   ),
//           //                   trailing: CircleAvatar(
//           //                     radius: 20,
//           //                     backgroundColor: tPrimaryColor,
//           //                     child: Center(
//           //                       child: Icon(
//           //                         Icons.call,
//           //                         color: tWhite,
//           //                       ),
//           //                     ),
//           //                   ),
//           //                 ),
//           //               ),
//           //             ),
//           //           ],
//           //         ),
//           //       ),
//           //     ),
//           //   ),
//         ],
//       ),
//     );
//   }
// }
