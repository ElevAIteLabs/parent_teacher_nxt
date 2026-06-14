// import 'dart:developer';
// import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:sizer/sizer.dart';

// class LeaveDate extends StatefulWidget {
//   const LeaveDate({Key? key}) : super(key: key);

//   @override
//   State<LeaveDate> createState() => _LeaveDateState();
// }

// class _LeaveDateState extends State<LeaveDate> {
//   DateTime selectedFromDate = DateTime.now();
//   DateTime selectedToDate = DateTime.now().add(Duration(days: 1));

//   getDateformat(date) {
//     var formatter = DateFormat('yyyy-MM-dd').format((date));
//     return formatter;
//   }

//   Future<DateTime?> selectDate() async {
//     final DateTime? picked = await showDatePicker(
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: tPrimaryColor,
//               onPrimary: tWhite,
//               onSurface: tPrimaryColor,
//             ),
//             textButtonTheme: TextButtonThemeData(
//                 // style: TextButton.styleFrom(
//                 //   foregroundColor: Colors.red,
//                 // ),
//                 ),
//           ),
//           child: child!,
//         );
//       },
//       context: context,
//       initialDate: selectedFromDate,
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2101),
//     );
//     log(picked.toString());
//     return picked;
//   }

//   @override
//   Widget build(BuildContext context) {
//     // var width = MediaQuery.of(context).size.width;

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           flex: 3,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("from_date".tr,
//                   style: TextStyle(
//                       color: tBlack,
//                       fontSize: isTab(context) ? 8.sp : 11.sp,
//                       fontWeight: FontWeight.w600)),
//               SizedBox(height: 1.h),
//               Container(
//                 decoration: BoxDecoration(
//                   color: tBackground,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.6.h),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Center(
//                       child: Text(
//                         // widget.coupon!.startDate
//                         //         .isEmpty
//                         //     ?
//                         "${getDateformat(selectedFromDate).toString()} ",
//                         // : "${DateTime.parse(widget.coupon!.startDate).day}  ${months[DateTime.parse(widget.coupon!.startDate).month]}",
//                         style: TextStyle(
//                             color: tGray,
//                             fontSize: isTab(context) ? 9.sp : 12.sp,
//                             fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Spacer(),

//                     // SizedBox(width: 3.w),
//                     GestureDetector(
//                         onTap: () async {
//                           var res = (await selectDate())!;

//                           setState(() {
//                             selectedFromDate = (res);
//                           });
//                           log(selectedFromDate.toString());
//                         },
//                         child: Image.asset(
//                           Images.CALENDER_ICON,
//                           scale: isTab(context) ? 3 : 4,
//                         ))
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         // Spacer(),
//         SizedBox(width: 2.5.h),
//         Expanded(
//           flex: 3,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("to_date".tr,
//                   style: TextStyle(
//                       color: tBlack,
//                       fontSize: isTab(context) ? 8.sp : 11.sp,
//                       fontWeight: FontWeight.w600)),
//               SizedBox(height: 1.h),
//               Container(
//                 // height: 45,

//                 // width: width * 0.35,
//                 decoration: BoxDecoration(
//                   color: tBackground,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.6.h),
//                 child:
//                     //  isEdit || widget.coupon == null
//                     //     ?
//                     Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Center(
//                       child: Text(
//                         // widget.coupon!.endDate.isEmpty
//                         //     ?
//                         "${getDateformat(selectedToDate).toString()}",
//                         // : "${DateTime.parse(widget.coupon!.endDate).day}  ${months[DateTime.parse(widget.coupon!.endDate).month]}",
//                         style: TextStyle(
//                             color: tGray,
//                             fontSize: isTab(context) ? 9.sp : 12.sp,
//                             fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                     Spacer(),
//                     // SizedBox(width: 3.w),
//                     GestureDetector(
//                         onTap: () async {
//                           selectedToDate = (await selectDate())!;
//                           setState(() {});
//                         },
//                         child: Image.asset(
//                           Images.CALENDER_ICON,
//                           scale: isTab(context) ? 3 : 4,
//                         ))
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
