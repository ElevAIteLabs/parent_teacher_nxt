// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/views/timetable.dart/components/todayCalendarCard.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/src/foundation/key.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:flutter/src/widgets/placeholder.dart';
// import 'package:sizer/sizer.dart';
// import 'package:sticky_headers/sticky_headers/widget.dart';

// import '../../../constants/constants.dart';
// import '../../../responsive.dart';

// class classTimetable extends StatefulWidget {
//   const classTimetable({Key? key}) : super(key: key);

//   @override
//   State<classTimetable> createState() => _classTimetableState();
// }

// class _classTimetableState extends State<classTimetable> {
//   List<String> classes = [
//     '8th class',
//     '9th class',
//     '6th class',
//     '5th class',
//     '3th class'
//   ];
//   List<String> roomno = [
//     'Room no 303',
//     'Room no 304',
//     'Room no 405',
//     'Room no 205',
//     'Room no 105'
//   ];
//   List colors = [torange, tblue, tPrimaryColor, tpink, tbrown];
//   @override
//   var select;
//   Widget build(BuildContext context) {
//     return  SingleChildScrollView(
//       child:   ListView.builder(
//          shrinkWrap: true,
//          scrollDirection: Axis.vertical,
//               itemCount: classes.length,
//               physics: ScrollPhysics(),
//         itemBuilder: (context, index) {
//       return StickyHeader(
//         header: TodayCalendarcard(),
//         content: 
//          ListView.builder(
//             shrinkWrap: true,
//             itemCount: 4,
//             scrollDirection: Axis.vertical,
//             physics: ScrollPhysics(),
//             itemBuilder: (context, index) {
//               return Container(
//                     margin: EdgeInsets.symmetric(horizontal: 2.w,vertical: 1.h),
                    
//                     child: Container(
//                       padding: EdgeInsets.only(left: 10),
//                       decoration: BoxDecoration(
//                             color: colors[index],
//                          borderRadius: BorderRadiusDirectional.only(bottomStart:  Radius.circular(6),topStart: Radius.circular(6),topEnd: Radius.circular(6),bottomEnd: Radius.circular(6)),
                    
//                       ),
//                       child: Container(
                        
//                          padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 1.3.h),
//                          decoration: BoxDecoration(
//                                   color: tWhite,
//                           borderRadius: BorderRadiusDirectional.only(topEnd:  Radius.circular(6),bottomEnd: Radius.circular(6)),
                
//                       ),
//                       child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           classes[index],
//                           style: TextStyle(
//                               color: tBlack,
//                               fontSize: isTab(context) ? 10.sp : 13.sp,
//                               fontWeight: FontWeight.w600),
//                         ),
//                         SizedBox(
//                           height: 1.8.h,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               roomno[index],
//                               style: TextStyle(
//                                   color: tgreen,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                             Spacer(),
//                             Text(
//                               '1st Period',
//                               style: TextStyle(
//                                   color: tgreen,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: 1.8.h,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Image.asset(
//                               Images.VECTOR,
//                               scale: 3,
//                             ),
//                             SizedBox(
//                               width: 1.w,
//                             ),
//                             Text(
//                               '10:00am to 11:00am',
//                               style: TextStyle(
//                                   color: tGray,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                             Spacer(),
//                             Text(
//                               'Maths class',
//                               style: TextStyle(
//                                   color: tBlack,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                       ),
//                     ),
//       );
//             },
//           ),

//       );
//     })
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:sizer/sizer.dart';

// import '../../../constants/constants.dart';
// import '../../../constants/imageConstant.dart';
// import '../../../responsive.dart';

// class ClassTimetable extends StatefulWidget {
//   const ClassTimetable(
//       {key, this.colors, this.classes, this.roomno, this.teacherDetails});
//   final colors;
//   final classes;
//   final roomno;
//   final teacherDetails;
//   @override
//   State<ClassTimetable> createState() => _ClassTimetableState();
// }

// class _ClassTimetableState extends State<ClassTimetable> {
//   @override
//   Widget build(BuildContext context) {
//     return widget.teacherDetails == null
//         ? Center(child: CircularProgressIndicator())
//         : ListView.builder(
//             shrinkWrap: true,
//             itemCount: widget.teacherDetails.length,
//             scrollDirection: Axis.vertical,
//             physics: ScrollPhysics(),
//             itemBuilder: (context, index) {
//               var timetabledata = widget.teacherDetails[index];
//               return Container(
//                 margin: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
//                 child: Container(
//                   padding: EdgeInsets.only(left: 5.5),
//                   decoration: BoxDecoration(
//                     color: widget.colors[index],
//                     borderRadius: BorderRadiusDirectional.only(
//                         bottomStart: Radius.circular(6),
//                         topStart: Radius.circular(6),
//                         topEnd: Radius.circular(6),
//                         bottomEnd: Radius.circular(6)),
//                   ),
//                   child: Container(
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.3.h),
//                     decoration: BoxDecoration(
//                       color: tWhite,
//                       borderRadius: BorderRadiusDirectional.only(
//                           topEnd: Radius.circular(6),
//                           bottomEnd: Radius.circular(6)),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           timetabledata['class']['title'].toString(),
//                           style: TextStyle(
//                               color: tBlack,
//                               fontSize: isTab(context) ? 10.sp : 13.sp,
//                               fontWeight: FontWeight.w600),
//                         ),
//                         RichText(
//                           text: TextSpan(
//                             style: GoogleFonts.nunito(
//                                 color: Colors.black, fontSize: 16),
//                             children: [
//                               TextSpan(
//                                 text: '',
//                                 style: GoogleFonts.nunito(
//                                     color: tBlack,
//                                     fontWeight: FontWeight.w700,
//                                     fontSize: isTab(context) ? 10.sp : 13.sp),
//                               ),
//                               // WidgetSpan(
//                               //   child: Transform.translate(
//                               //     offset: const Offset(0.0, -7.0),
//                               //     child: Text(
//                               //       'th',
//                               //       style: GoogleFonts.nunito(
//                               //           color: tBlack,
//                               //           fontWeight: FontWeight.w700,
//                               //           fontSize:
//                               //               isTab(context) ? 7.sp : 10.sp),
//                               //     ),
//                               //   ),
//                               // ),
//                               // TextSpan(
//                               //   text: ' Class',
//                               //   style: GoogleFonts.nunito(
//                               //       color: tBlack,
//                               //       fontWeight: FontWeight.w700,
//                               //       fontSize: isTab(context) ? 10.sp : 13.sp),
//                               // ),
//                               // ),
//                             ],
//                           ),
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               timetabledata['class_room']['class_room_title']
//                                   .toString(),
//                               // widget.roomno[index],
//                               style: GoogleFonts.nunito(
//                                   color: tgreen,
//                                   fontSize: isTab(context) ? 8.sp : 11.sp,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                             Spacer(),
//                             Text(
//                               '1st Period',
//                               style: TextStyle(
//                                   color: tgreen,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: 0.8.h,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Image.asset(
//                               Images.VECTOR,
//                               scale: 3.5,
//                             ),
//                             SizedBox(
//                               width: 1.w,
//                             ),
//                             Text(
//                               timetabledata['time_from'],
//                               // Estu.timeFormate(timetabledata['time_from']),
//                               // DateFormat.jm().format((timetabledata['class']['created_on']
//                               //       )).toString(),
//                               style: TextStyle(
//                                   color: tGray,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                             SizedBox(
//                               width: 3.w,
//                             ),
//                             Image.asset(
//                               Images.VECTOR,
//                               scale: 3.5,
//                             ),
//                             SizedBox(
//                               width: 1.w,
//                             ),
//                             Text(
//                               timetabledata['time_to'],
//                               // Estu.timeFormate(timetabledata['time_from']),
//                               // DateFormat.jm().format((timetabledata['class']['created_on']
//                               //       )).toString(),
//                               style: TextStyle(
//                                   color: tGray,
//                                   fontSize: isTab(context) ? 8.sp : 10.sp,
//                                   fontWeight: FontWeight.w500),
//                             ),
//                             Spacer(),
//                             Text(
//                               timetabledata['subject']['subject_name']
//                                   .toString(),
//                               style: GoogleFonts.nunito(
//                                   color: tBlack,
//                                   fontSize: isTab(context) ? 8.sp : 11.sp,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           );
//   }
// }
