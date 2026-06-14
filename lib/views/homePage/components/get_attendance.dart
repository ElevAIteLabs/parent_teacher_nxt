// import 'dart:developer';

// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/views/homePage/components/calender_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lottie/lottie.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:sizer/sizer.dart';

// import '../../../api_services/userApi.dart';
// import '../../../constants/constants.dart';
// import '../../../constants/imageConstant.dart';
// import '../../../responsive.dart';

// // ignore: must_be_immutable
// class GetAttendance extends StatefulWidget {
//   var id;
//   GetAttendance({this.id});

//   @override
//   State<GetAttendance> createState() => _GetAttendanceState();
// }

// class _GetAttendanceState extends State<GetAttendance> {
//   ScrollController _scrollController = ScrollController();
//   List<dynamic> data = [];
//   var page = 0;
//   var startDate;
//   var endDate;
//   bool isLoading = false;
//   String errorMessage = '';
//   var dataNOK;
//   @override
//   void initState() {
//     super.initState();
//     getData();
//     _scrollController.addListener(_scrollListener);
//   }

//   Future<void> getData() async {
//     if (isLoading) return;

//     setState(() {
//       isLoading = true;
//     });

//     try {
//       var response =
//           await UserAPI().getAttendancess(context, widget.id.toString());
//       if (response['status'] != null && response['status'] == 'OK') {
//         setState(() {
//           data = response['details'];
//           log(response['details'].toString());
//         });
//       } else {
//         setState(() {
//           errorMessage = 'Failed to fetch referals.';
//           log(response['error'].toString());
//         });
//       }
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   void _scrollListener() {
//     if (_scrollController.position.pixels ==
//         _scrollController.position.maxScrollExtent) {
//       setState(() {
//         page++;
//         getData();
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController.removeListener(_scrollListener);
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         scrolledUnderElevation: 0.0,
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: tWhite,
//         leading: GestureDetector(
//           onTap: () {
//             Estu.navigateBack(context);
//           },
//           child: Container(
//               margin: EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(4),
//               ),
//               child: Image.asset(
//                 Images.ARROWLEFT,
//                 scale: 4,
//               )),
//         ),
//         title: Text(
//           'Attendance'.tr,
//           style: TextStyle(
//               color: tBlack,
//               fontSize: isTab(context) ? 10.sp : 15.sp,
//               fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: data.isEmpty
//           ? dataNOK != 'NOK'
//               ? Shimmer.fromColors(
//                   baseColor: Colors.grey[300]!,
//                   highlightColor: Colors.grey[100]!,
//                   child: Container(
//                     margin:
//                         EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
//                     width: double.infinity,
//                     height: 50.h,
//                     decoration: BoxDecoration(
//                       boxShadow: [tBoxShadow],
//                       color: tWhite,
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 )
//               : Align(
//                   alignment: Alignment.center,
//                   child: Container(
//                       height: 40.h,
//                       child: Center(
//                         child: Lottie.asset(
//                           Images.NO_DATA_LOTTIE,
//                         ),
//                       )),
//                 )
//           : Text("data")
          
//           // CalendarPage(
//           //     attendanceData: data,
//           //   ),
//       //   body: Column(
//       //     children: [
//       //       Row(
//       //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       //         children: [
//       //           Padding(
//       //             padding: const EdgeInsets.all(8.0),
//       //             child: GestureDetector(
//       //               onTap: () {
//       //                 selectStartDate(context);
//       //               },
//       //               child: Container(
//       //                 width: MediaQuery.of(context).size.width * 0.4,
//       //                 decoration: BoxDecoration(
//       //                   borderRadius: BorderRadius.circular(10),
//       //                   color: tGray.withOpacity(0.3),
//       //                   // border: Border.all(
//       //                   //     // color: tBlack,
//       //                   //     ),
//       //                 ),
//       //                 child: Center(
//       //                   child: Padding(
//       //                     padding: const EdgeInsets.all(8.0),
//       //                     child: Text(
//       //                       startDate == null ? 'Start Date'.tr : '${startDate.day}/${startDate.month}/${startDate.year}',
//       //                       style: TextStyle(color: tBlack, fontSize: isTab(context) ? 10.sp : 12.sp, fontWeight: FontWeight.w600),
//       //                     ),
//       //                   ),
//       //                 ),
//       //               ),
//       //             ),
//       //           ),
//       //           Padding(
//       //             padding: const EdgeInsets.all(8.0),
//       //             child: GestureDetector(
//       //               onTap: () {
//       //                 selectEndDate(context);
//       //               },
//       //               child: Container(
//       //                 width: MediaQuery.of(context).size.width * 0.4,
//       //                 decoration: BoxDecoration(
//       //                   borderRadius: BorderRadius.circular(10),
//       //                   color: tGray.withOpacity(0.3),
//       //                   // border: Border.all(
//       //                   //     // color: tBlack,
//       //                   //     ),
//       //                 ),
//       //                 child: Center(
//       //                   child: Padding(
//       //                     padding: const EdgeInsets.all(8.0),
//       //                     child: Text(
//       //                       endDate == null ? 'End Date'.tr : '${endDate.day}/${endDate.month}/${endDate.year}',
//       //                       style: TextStyle(color: tBlack, fontSize: isTab(context) ? 10.sp : 12.sp, fontWeight: FontWeight.w600),
//       //                     ),
//       //                   ),
//       //                 ),
//       //               ),
//       //             ),
//       //           ),
//       //         ],
//       //       ),
//       //       data.isEmpty
//       //           ? dataNOK != 'NOK'
//       //               ? Align(
//       //                   alignment: Alignment.center,
//       //                   child: CircularProgressIndicator(
//       //                     color: tPrimaryColor,
//       //                   ),
//       //                 )
//       //               : Align(
//       //                   alignment: Alignment.center,
//       //                   child: Container(height: 40.h, child: Text('no_data_found'.tr)),
//       //                 )
//       //           : Expanded(
//       //               child: ListView.builder(
//       //                 controller: _scrollController,
//       //                 itemCount: data.length,
//       //                 itemBuilder: (c, index) {
//       //                   var attendance = data[index];
//       //                   var date = DateTime.parse(attendance['date']);
//       //                   if (index == data.length) {
//       //                     return Center(child: CircularProgressIndicator());
//       //                   }
//       //                   if (errorMessage.isNotEmpty)
//       //                     Positioned.fill(
//       //                       child: Container(
//       //                         color: tSecondaryColor,
//       //                         child: Center(
//       //                           child: Padding(
//       //                             padding: EdgeInsets.all(20.0),
//       //                             child: Text(
//       //                               errorMessage,
//       //                               style: TextStyle(
//       //                                 color: Colors.white,
//       //                                 fontSize: 18.0,
//       //                               ),
//       //                               textAlign: TextAlign.center,
//       //                             ),
//       //                           ),
//       //                         ),
//       //                       ),
//       //                     );
//       //                   return index == data.length
//       //                       ? Center(child: CircularProgressIndicator(color: tPrimaryColor))
//       //                       : Padding(
//       //                           padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
//       //                           child: Container(
//       //                             child: Row(
//       //                               children: [
//       //                                 attendance['student_details']['profile_photo'] == null || attendance['student_details']['profile_photo'] == ''
//       //                                     ? CircleAvatar(
//       //                                         radius: 30,
//       //                                         backgroundImage: AssetImage(
//       //                                           Images.PROFILE,
//       //                                         ),
//       //                                       )
//       //                                     : CircleAvatar(
//       //                                         radius: 30,
//       //                                         backgroundImage: NetworkImage(attendance['student_details']['profile_photo'].toString()),
//       //                                       ),
//       //                                 SizedBox(
//       //                                   width: 10,
//       //                                 ),
//       //                                 Column(
//       //                                   children: [
//       //                                     SizedBox(
//       //                                       width: MediaQuery.of(context).size.width * 0.5,
//       //                                       child: Text(
//       //                                         attendance['student_details']['name'],
//       //                                         textAlign: TextAlign.left,
//       //                                         overflow: TextOverflow.clip,
//       //                                         style: GoogleFonts.nunito(
//       //                                           fontSize: 16.0,
//       //                                           fontWeight: FontWeight.w700,
//       //                                           color: tBlack,
//       //                                         ),
//       //                                       ),
//       //                                     ),
//       //                                     SizedBox(
//       //                                       width: MediaQuery.of(context).size.width * 0.5,
//       //                                       child: Text(
//       //                                         "${date.day.toString()}/${date.month.toString()}/${date.year.toString()}",
//       //                                         textAlign: TextAlign.left,
//       //                                         overflow: TextOverflow.clip,
//       //                                         style: GoogleFonts.nunito(
//       //                                           fontSize: 15.0,
//       //                                           fontWeight: FontWeight.w600,
//       //                                           color: tGray,
//       //                                         ),
//       //                                       ),
//       //                                     ),
//       //                                   ],
//       //                                 ),
//       //                                 Padding(
//       //                                   padding: const EdgeInsets.all(5.0),
//       //                                   child: Container(
//       //                                     decoration: BoxDecoration(
//       //                                       borderRadius: BorderRadius.circular(10),
//       //                                       color: attendance['attandance'] == 1 ? tGreen.withOpacity(0.1) : tredcolor.withOpacity(0.1),
//       //                                     ),
//       //                                     child: Center(
//       //                                       child: Padding(
//       //                                         padding: const EdgeInsets.all(8.0),
//       //                                         child: Text(
//       //                                           attendance['attandance'] == 1 ? "Present" : "Absent",
//       //                                           style: TextStyle(color: tBlack, fontSize: isTab(context) ? 10.sp : 12.sp, fontWeight: FontWeight.w600),
//       //                                         ),
//       //                                       ),
//       //                                     ),
//       //                                   ),
//       //                                 ),
//       //                               ],
//       //                             ),
//       //                           ),
//       //                         );
//       //                 },
//       //               ),
//       //             ),
//       //     ],
//       //   ),
//     );
//   }

//   Future<void> selectStartDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: tPrimaryColor, // header background color
//               onPrimary: tBlack, // header text color
//               onSurface: tBlack, // body text color
//             ),
//             textButtonTheme: TextButtonThemeData(
//               style: TextButton.styleFrom(
//                 foregroundColor: tBlack, // button text color
//               ),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null && picked != startDate)
//       setState(() {
//         startDate = picked;
//         data = [];
//         page = 0;
//         dataNOK = null;
//         getData();
//       });
//   }

//   Future<void> selectEndDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: ColorScheme.light(
//               primary: tPrimaryColor, // header background color
//               onPrimary: tBlack, // header text color
//               onSurface: tBlack, // body text color
//             ),
//             textButtonTheme: TextButtonThemeData(
//               style: TextButton.styleFrom(
//                 foregroundColor: tBlack, // button text color
//               ),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null && picked != endDate)
//       setState(() {
//         endDate = picked;
//         data.clear();
//         page = 0;

//         dataNOK = null;
//         getData();
//       });
//   }
// }
