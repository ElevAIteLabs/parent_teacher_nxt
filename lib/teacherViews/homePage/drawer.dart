// import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/components/teacherNotifications.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/notification_teacher/notification_page.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/leaveReportPage/leaveReport.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/lockout/lockoutpage.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/payroll/payroll.dart';
// import 'package:flutter/material.dart';
// // import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_web_browser/flutter_web_browser.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sizer/sizer.dart';
// import 'package:provider/provider.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import '../../api_services/teacherApiServices/profileApi.dart';
// import '../../api_services/teacherApiServices/userApi.dart';
// import '../../constants/teacherConstants/imageConstant.dart';
// import '../../providers/teacherProviders/classProvider.dart';
// import '../../providers/teacherProviders/homeProvider.dart';
// // import '../attendence/attendence.dart';
// import '../childAssessment/child_assessment.dart';
// import '../diary/assignment.dart';
// import '../diary/dairy.dart';
// import '../myProfile/myProfile.dart';
// import '../timeTable.dart/timeTable.dart';

// class Darwer extends StatefulWidget {
//   const Darwer({Key? key}) : super(key: key);

//   @override
//   State<Darwer> createState() => _DarwerState();
// }

// class _DarwerState extends State<Darwer> {
//   // bool _switchValue = false;
//   String teacherName = '';
//   String teacherImage = '';

//   getTeacherName() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       teacherName = prefs.getString('teacherName')!;
//       teacherImage = prefs.getString('teacherImage')!;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     getTeacherName();
//     getClassData();
//     // fetchTeacherDetails();
//     fetchNextClass();
//     classDetailsProvider =
//         Provider.of<ClassDetailsProvider>(context, listen: false);
//   }

//   getClassData() async {
//     // final prefs = await SharedPreferences.getInstance();
//     // className = prefs.getString('className')!;
//     // classId = prefs.getString('classId')!;
//     // sectionName = prefs.getString('sectionName')!;
//     // sectionId = prefs.getString('sectionId')!;
//     // print('sectionName    >>>' + sectionName);
//     setState(() {});
//   }

//   String className = '';

//   String classId = '';

//   String sectionName = '';

//   String sectionId = '';

//   // var teacherDetails;
//   // var responce;
//   // var resNOK;
//   // //TeachersDetailsApis
//   // fetchTeacherDetails() async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   var responce = await ProfileApi().teacherProfile(context);
//   //   if (responce != null && responce['status'] == 'OK') {
//   //     setState(() {
//   //       teacherDetails = responce['details'];
//   //       prefs.setString('teacherName', teacherDetails['name']);
//   //       prefs.setString('teacherImage', teacherDetails['profile_image']);
//   //       if (teacherDetails['class_details'].isNotEmpty) {
//   //         classDetailsProvider.checkTeacherIsClassTeacher(true);
//   //         classDetailsProvider.getClassDetaila(teacherDetails);
//   //       } else {
//   //         classDetailsProvider.checkTeacherIsClassTeacher(false);
//   //       }
//   //       // prefs.setString('className', teacherDetails['class_details']['title'] ?? '');
//   //       // prefs.setString('sectionName', teacherDetails['section_details']['section_name'] ?? '');
//   //       // prefs.setString('classId', teacherDetails['class_details']['id'] ?? '');
//   //       // prefs.setString('sectionId', teacherDetails['section_details']['id'] ?? '');
//   //       print(teacherDetails);
//   //       // debugPrint('print(teacherDetails);: $print(teacherDetails);');
//   //     });
//   //   } else {
//   //     setState(() {
//   //       resNOK = responce['status'];
//   //       print(resNOK);
//   //     });
//   //   }
//   // }

//   var nextClassDetails;
//   var res;
//   var nextResNOK;
//   //NextClass Apis
//   fetchNextClass() async {
//     var res = await UserAPI().getNextClass(context);
//     if (res != null && res['status'] == 'OK') {
//       setState(() {
//         nextClassDetails = res['details'];
//         print(nextClassDetails);
//         // debugPrint('print(teacherDetails);: $print(teacherDetails);');
//       });
//     } else {
//       setState(() {
//         nextResNOK = res['status'];
//         print(nextResNOK);
//       });
//     }
//   }

//   ClassDetailsProvider classDetailsProvider = ClassDetailsProvider();

//   @override
//   Widget build(BuildContext context) {
//     // ThemeProvider _themeData = Provider.of<ThemeProvider>(context);
//     HomeProvider homeProvider = Provider.of<HomeProvider>(context);
//     ClassDetailsProvider classDetailsProvider =
//         Provider.of<ClassDetailsProvider>(context);

//     return Container(
//       // width: isTab(context) ? 50.w : 70.w,
//       child: Drawer(
//         elevation: 10.0,
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 children: <Widget>[
//                   Container(
//                     height: isTab(context) ? 13.h : 13.h,
//                     child: DrawerHeader(
//                       decoration: BoxDecoration(color: tPrimaryColor),
//                       child: GestureDetector(
//                         onTap: () {
//                           // Estu.navigateTo(context, ProfilePage());
//                         },
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: <Widget>[
//                             teacherImage == ''
//                                 ? CircleAvatar(
//                                     radius: 30.0,
//                                     backgroundImage: AssetImage(Images.PROFILE),
//                                   )
//                                 : CircleAvatar(
//                                     radius: 40.0,
//                                     backgroundImage: NetworkImage(teacherImage),
//                                   ),
//                             SizedBox(
//                               width: isTab(context) ? 3.w : 3.w,
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: <Widget>[
//                                 Text(
//                                   teacherName,
//                                   style: GoogleFonts.nunito(
//                                       fontWeight: FontWeight.w700,
//                                       color: Colors.white,
//                                       fontSize: isTab(context) ? 9.sp : 11.sp),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),

//                   //Here you place your menu items
//                   liststyle(
//                     text: classDetailsProvider.isClassTeacher
//                         ? 'class'.tr
//                         : 'No class',
//                     onTap: () {},
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.PAY_ROLL,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'payroll'.tr,
//                     onTap: () {
//                       Estu.forceNavigateTo(context, Payroll());
//                     },
//                   ),
//                   // teacherDetails == null
//                   //     ? resNOK == 'NOK'
//                   //         ? Align(alignment: Alignment.center, child: Text('no_data_found'.tr))
//                   //         : Container(
//                   //             color: tWhite,
//                   //             height: isTab(context) ? 15.h : 15.h,
//                   //             child: SpinKitThreeBounce(color: tPrimaryColor),
//                   //           )
//                   //     :
//                   liststyle(
//                     icon: Image.asset(
//                       Images.ATTENDANCEDONE,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
                    
//                     text: 'attendence'.tr,
//                     onTap: () {
//                       final homePro =
//                           Provider.of<HomeProvider>(context, listen: false);

//                       Estu.navigateTo(
//                         context,
//                         timetable(
//                           isInClassDetails: homePro.enabledClassDetails,
//                         ),
//                       );
//                     },
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.TIMETABLE,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'time_table'.tr,
//                     onTap: () {
//                       Estu.navigateTo(
//                           context,
//                           timetable(
//                             isInClassDetails: homeProvider.enabledClassDetails,
//                           ));
//                     },
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.DAIRY,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'diary'.tr,
//                     onTap: () {
//                       Estu.navigateTo(
//                         context,
//                         Diary(
//                           isInCLassDetails: homeProvider.enabledClassDetails,
//                         ),
//                       );
//                     },
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.ASSESSMENT,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'assignment'.tr,
//                     onTap: () {
//                       Estu.navigateTo(
//                           context,
//                           Assignment(
//                             isInClassDetails: homeProvider.enabledClassDetails,
//                           ));
//                     },
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.NOTIFACTION,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'notifications'.tr,
//                     onTap: () {
//                       Estu.navigateTo(context, Notifications());
//                     },
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.PROFILEICON,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'my_profile'.tr,
//                     onTap: () {
//                       Estu.navigateTo(
//                           context,
//                           MyProfile(
//                             isFromTeacher: true,
//                           ));
//                     },
//                   ),
//                   !classDetailsProvider.isClassTeacher
//                       ? SizedBox()
//                       : liststyle(
//                           icon: Image.asset(
//                             Images.CHILDASSISSMENT,
//                             scale: isTab(context) ? 2.5 : 5.5,
//                             color: Colors.brown,
//                           ),
//                           text: 'child_assessment'.tr,
//                           onTap: () {
//                             Estu.navigateTo(context, ChildAssessment());
//                           },
//                         ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.LEAVE_REPORT,
//                       scale: isTab(context) ? 2.5 : 5.5,
//                       color: Colors.brown,
//                     ),
//                     text: 'leave_report'.tr,
//                     onTap: () {
//                       Estu.navigateTo(context, LeaveReport());
//                     },
//                   ),
//                   liststyle(
//                     icon: Image.asset(
//                       Images.SUPPORT,
//                       scale: isTab(context) ? 2.5 : 3.5,
//                     ),
//                     text: 'complaint'.tr,
//                     onTap: () {
//                       // launch(TEACHER_UPLOAD);
//                       _openInAppBrowser(TAWAK_LINK);
//                     },
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 color: tPrimaryColor.withOpacity(0.1),
//               ),
//               child: ListTile(
//                 leading: Container(
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       color: tPrimaryColor, shape: BoxShape.circle),
//                   child: Image.asset(
//                     Images.LOGOUT,
//                     scale: isTab(context) ? 2 : 3,
//                   ),
//                 ),
//                 title: Text(
//                   'logout'.tr,
//                   style: GoogleFonts.nunito(
//                       fontWeight: FontWeight.w600,
//                       color: tblackcolor,
//                       fontSize: isTab(context) ? 8.sp : 12.sp),
//                 ),
//                 onTap: () {
//                   showModalBottomSheet(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.vertical(
//                         top: Radius.circular(15.0),
//                       ),
//                     ),
//                     backgroundColor: tWhite,
//                     isDismissible: false,
//                     context: context,
//                     isScrollControlled: true,
//                     builder: (context) => Padding(
//                       padding: EdgeInsets.only(
//                           bottom: MediaQuery.of(context).viewInsets.bottom),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [Logoutpage()],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   _openInAppBrowser(urld) async {
//     await FlutterWebBrowser.openWebPage(
//       url: urld,
//     );
//   }
// }

// class liststyle extends StatelessWidget {
//   const liststyle({
//     Key? key,
//     this.text,
//     this.icon,
//     this.onTap,
//   }) : super(key: key);
//   final text;
//   final icon;
//   final onTap;

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ClassDetailsProvider>(builder: (context, provider, _) {
//       return ListTile(
//         contentPadding: EdgeInsets.only(left: 30),
//         leading: text == 'class'.tr
//             ? Text('${provider.className} ${provider.sectionName}')
//             : icon,
//         title: Text(
//           text,
//           style: GoogleFonts.nunito(
//               fontWeight: FontWeight.w700,
//               color: tblackcolor,
//               fontSize: isTab(context) ? 10.sp : 12.sp),
//         ),
//         onTap: onTap,
//       );
//     });
//   }
// }
