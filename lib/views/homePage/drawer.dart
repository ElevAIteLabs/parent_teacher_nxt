// // import 'dart:developer';
// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/globalWidgets/profileImage.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:NXT_School_managment_teacher_parent/views/attendence/attendence.dart';
// import 'package:NXT_School_managment_teacher_parent/views/dairy/dairyPage.dart';
// import 'package:NXT_School_managment_teacher_parent/views/idCard/id_card.dart';
// import 'package:NXT_School_managment_teacher_parent/views/leaveReports/leave_reports.dart';
// import 'package:NXT_School_managment_teacher_parent/views/livetrack/livetrack.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/feesPaymentPage.dart';
// import 'package:NXT_School_managment_teacher_parent/views/studentcard/studentcard.dart';
// import 'package:NXT_School_managment_teacher_parent/views/studentprofile/studentprofile.dart';
// import 'package:NXT_School_managment_teacher_parent/views/timeTable/timeTable.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_web_browser/flutter_web_browser.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';
// import '../../constants/constants.dart';
// import 'package:sizer/sizer.dart';

// import '../child_assessment/child_assessment.dart';
// import '../marksheets/marksheetsPage.dart';

// class HomeDrawer extends StatefulWidget {
//   HomeDrawer({
//     Key? key,
//     this.studntDetails,
//   }) : super(key: key);
//   final studntDetails;
//   @override
//   State<HomeDrawer> createState() => _HomeDrawerState();
// }

// class _HomeDrawerState extends State<HomeDrawer> {
//   Map<String, String> tiles = {
//     Images.PROFILE_ICON: "student_profile".tr,
//     Images.TRACED: "attendence".tr,
//     Images.TIMETABLE: "time_table".tr,
//     Images.DAIRY: "diary".tr,
//     Images.PAY_FEES: "pay_fees".tr,
//     Images.BUS_TRACKING: "bus_tracking".tr,
//     Images.MARKSHEETS: "marksheet".tr,
//     Images.LEAVEREQUEST: "leave_request".tr,
//     Images.CHILDASSISSMENT: "child_assessment".tr,
//     Images.ID_CARD: "id_card".tr,
//     Images.COMPLAINT: "complaint".tr,
//     // Images.SUPPORT: "Support",
//     //Images.SETTINGS: "Settings",
//   };
//   _openInAppBrowser(urld) async {
//     await FlutterWebBrowser.openWebPage(
//       url: urld,
//     );
//   }

//   //  !classDetailsProvider.isClassTeacher
//   //               ? SizedBox()
//   //               : liststyle(
//   //                   icon: Image.asset(
//   //                     Images.CHILDASSISSMENT,
//   //                     scale: isTab(context) ? 2.5 : 5.5,
//   //                     color: Colors.brown,
//   //                   ),
//   //                   text: 'Child Assessment'.tr,
//   //                   onTap: () {
//   //                     Estu.navigateTo(context, ChildAssessment());
//   //                   },
//   //                 ),
//   @override
//   Widget build(BuildContext context) {
//     List screens = [
//       StudentProfile(
//         studntDetails: widget.studntDetails,
//       ),
//       Attendence(
//         studentDetails: widget.studntDetails,
//       ),
//       Timetable(studntDetails: widget.studntDetails),
//       DairyPage(
//         studntDetails: widget.studntDetails,
//       ),
//       FeesPaymentPage(
//         studntDetails: widget.studntDetails,
//       ),
//       LiveTrack(studntDetails: widget.studntDetails),
//       Marksheets(studntDetails: widget.studntDetails),

//       LeaveReports(studntDetails: widget.studntDetails),
//       ChildAssessmentParent(studntDetails: widget.studntDetails),
//       IdCard(studntDetails: widget.studntDetails),
//       // ViewProfile(),

//       // _openInAppBrowser(TAWAK_LINK),
//       // Support(),
//       //Settings()
//     ];
//     return Container(
//       // width: isTab(context) ? 50.w : 70.w,
//       child: Drawer(
//         elevation: 10.0,
//         child: Column(
//           children: [
//             Container(
//               height: 3.h,
//               color: tPrimaryColor,
//             ),
//             Container(
//                 padding: EdgeInsets.symmetric(vertical: 2.h),
//                 decoration: BoxDecoration(color: tPrimaryColor),
//                 child: ListTile(
//                     leading: widget.studntDetails['profile_photo'] != null &&
//                             widget.studntDetails['profile_photo'].isNotEmpty
//                         // studntDetails['profile_photo'] == null
//                         ? ProfileImage(
//                             imgUrl: widget.studntDetails['profile_photo'],
//                             borderColor: tlightGray,
//                           )
//                         : CircleAvatar(
//                             radius: isTab(context) ? 60 : 45,
//                             backgroundImage: AssetImage(Images.PROFILE),
//                           ),
//                     title: Text(
//                       widget.studntDetails['student_name'] ?? '',
//                       style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           color: Colors.white,
//                           fontSize: isTab(context) ? 8.sp : 12.sp),
//                     ))),
//             Expanded(
//               child: ListView(
//                 padding: EdgeInsets.zero,
//                 children: <Widget>[
//                   ...List.generate(tiles.length, (index) {
//                     return Column(
//                       children: [
//                         if (isTab(context))
//                           SizedBox(height: index == 0 ? 0 : 2.h),
//                         DrawerTileWidget(
//                           icon: tiles.keys.toList()[index].toString(),
//                           title: tiles.values.toList()[index].toString(),
//                           onTap: () {
//                             // log("message");
//                             if (index == 10) {
//                               _openInAppBrowser(TAWAK_LINK);
//                             } else {
//                               Estu.navigateTo(context, screens[index]);
//                             }
//                           },
//                         ),
//                       ],
//                     );
//                   })
//                 ],
//               ),
//             ),
//             Container(
//               padding: EdgeInsets.symmetric(vertical: 1.h),
//               decoration: BoxDecoration(
//                 color: tPrimaryColor.withOpacity(0.1),
//               ),
//               child: ListTile(
//                 contentPadding:
//                     EdgeInsets.only(left: isTab(context) ? 2.w : 8.w),
//                 leading: Container(
//                     padding: EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                         color: tPrimaryColor, shape: BoxShape.circle),
//                     child: Image.asset(
//                       Images.LOGOUT,
//                       scale: isTab(context) ? 2 : 3,
//                     )),
//                 title: Text(
//                   'logout'.tr,
//                   style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: tBlack,
//                       fontSize: isTab(context) ? 8.sp : 12.sp),
//                 ),
//                 onTap: () {
//                   logoutBottomsheet(context);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DrawerTileWidget extends StatelessWidget {
//   final String title;
//   final Function onTap;
//   final String icon;
//   DrawerTileWidget({
//     Key? key,
//     required this.icon,
//     required this.onTap,
//     required this.title,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       contentPadding: EdgeInsets.only(left: isTab(context) ? 2.w : 10.w),
//       leading: Image.asset(
//         icon,
//         color: Colors.brown,
//         scale: isTab(context)
//             ? title == "Complaint"
//                 ? 3.5
//                 : title == "Child Assessment"
//                     ? 5
//                     : 2.5
//             : title == "Complaint"
//                 ? 4
//                 : title == "Child Assessment"
//                     ? 5
//                     : 3.5,
//       ),
//       title: Text(
//         title,
//         style: TextStyle(
//             fontWeight: FontWeight.w600,
//             color: tBlack,
//             fontSize: isTab(context) ? 7.sp : 12.sp),
//       ),
//       onTap: () {
//         onTap();
//       },
//     );
//   }
// }
