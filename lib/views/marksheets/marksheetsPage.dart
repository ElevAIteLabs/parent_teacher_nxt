import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../responsive.dart';
import 'components/Marksheet_details.dart';

class Marksheets extends StatefulWidget {
  const Marksheets({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;
  @override
  State<Marksheets> createState() => _MarksheetsState();
}

class _MarksheetsState extends State<Marksheets> {
  var studentDetails;
  var resNOK;
  // fetchExams() async {
  //   var res = await UserAPI()
  //       .getParentExams(context, widget.studntDetails['student_id'].toString());
  //   if (res != null && res['status'] == 'OK') {
  //     setState(() {
  //       studentDetails = res['details'];
  //       print(studentDetails);
  //     });
  //   } else {
  //     setState(() {
  //       resNOK = res['status'];
  //       print(resNOK);
  //     });
  //   }
  // }

  // void _openInAppBrowser(urld) async {
  //   await FlutterWebBrowser.openWebPage(
  //     url: urld,
  //   );
  // }

  @override
  void initState() {
    super.initState();
    geParentExamList();
    // fetchExamMarksheet();
  }

  var data;
  var dataNOK;
  // fetchExamMarksheet() async {
  //   var res = await UserAPI().getExamMarksheet(
  //       context, widget.studntDetails['student_id'].toString());
  //   if (res['status'] == 'OK') {
  //     setState(() {
  //       data = res['details'];
  //       print(data);
  //     });
  //   } else {
  //     setState(() {
  //       dataNOK = res['status'];
  //       print(dataNOK);
  //     });
  //   }
  // }

  // bool expansionOpen = false;

  //////////////////////\
  ///  var examNOK;
  var errorMessage;
  var parentexamlist = []; // Initialize as an empty list instead of null

  bool isLoading = true;
  bool isLoadingone = true;
  geParentExamList() async {
    setState(() {
      isLoading = true;
    });

    var res = await UserAPI().geParentExamListParent(
      context,
      widget.studntDetails['student_id'].toString(),
      widget.studntDetails["student_section"]['student_class_id'].toString(),
      widget.studntDetails["student_section"]['id'].toString(),
    );

    print('API Response: ' + res.toString()); // Debug print

    if (res != null && res['status'] == 'OK') {
      setState(() {
        parentexamlist =
            res['message'] ?? []; // Update 'marksDevisions' to 'message'
        isLoading = false;
      });
      print('Marks Division: $parentexamlist');
    } else {
      setState(() {
        dataNOK = res != null ? res["status"] : 'NOK'; // Handle null response
        parentexamlist = [];
        isLoading = false;
      });
      print('Error: $dataNOK');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          scrolledUnderElevation: 0.0,
          toolbarHeight: isTab(context) ? 65 : null,
          titleSpacing: 5,
          centerTitle: true,
          backgroundColor: tWhite,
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
                  color: tPrimaryColor,
                )),
          ),
          title: Text(
                  "Marks sheet",
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: tBlack,
                      fontSize: isTab(context) ? 10.sp : 14.sp),
                ),
          //  Column(
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
               
                // Text(
                //   "Marksheet - Avinash naidu - 7th (B) ",
                //   style: TextStyle(
                //       fontWeight: FontWeight.w200,
                //       color: tGray,
                //       fontSize: isTab(context) ? 8.sp : 10.sp),
                // ),
              // ])
          // title: Text(
          //   'Marksheet'.tr,
          //   style: TextStyle(
          //       color: tBlack,
          //       fontSize: isTab(context) ? 11.sp : 16.sp,
          //       fontWeight: FontWeight.w600),
          // ),
          ),
      body: isLoading
          ? ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: 6, // Simulated shimmer items
              itemBuilder: (context, index) => Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  margin: EdgeInsets.only(bottom: 10),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  height: 60,
                ),
              ),
            )
          : parentexamlist.isEmpty
              ? Center(
                  child: Lottie.asset(
                    Images.NO_DATA_LOTTIE,
                    height: 30.h
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: parentexamlist.length,
                  itemBuilder: (context, index) {
                    var examDetail = parentexamlist[index];
                    return GestureDetector(
                      onTap: () => Estu.navigateTo(
                        context,
                        MarksheetDetailsPage(
                          examName: examDetail['exam_name']?.toString() ??
                              'No Exam Name',
                          examId: examDetail['exam_id'],
                          studentId: widget.studntDetails[
                              'student_id'], // or the appropriate student ID value
                        ),
                      ),
                      child: Container(
                        margin: EdgeInsets.only(bottom: 10),
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [tBoxShadow],
                        ),
                        child: Text(
                          (examDetail['exam_name']?.toString() ?? '').isEmpty
                              ? 'No Exam Name'
                              : examDetail['exam_name']!.toString(),
                          style: TextStyle(
                               fontSize:isTab(context)?10.sp: 12.sp, fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

                        // Card(
                        //   margin: EdgeInsets.all(16),
                        //   child: ExpansionTile(
                        //     onExpansionChanged: (v) {
                        //       setState(() {
                        //         expansionOpen = !expansionOpen;
                        //       });
                        //     },
                        //     maintainState: true,
                        //     trailing: expansionOpen
                        //         ? Image.asset(
                        //             Images.UP_ICON,
                        //             scale: 4,
                        //           )
                        //         : Image.asset(
                        //             Images.DOWN_ICON,
                        //             scale: 4,
                        //           ),
                        //     title: Text(
                        //       studentDetail['class_id'].toString() +
                        //           ' ' +
                        //           "(${studentDetail['session_id'].toString()})",
                        //       maxLines: 1,
                        //       overflow: TextOverflow.ellipsis,
                        //       style: TextStyle(
                        //         color: tBlack,
                        //         fontSize: 16.sp,
                        //         fontFamily: 'Nunito',
                        //         fontWeight: FontWeight.w700,
                        //         height: 0,
                        //       ),
                        //     ),
                        //     children: [
                        //       ListTile(
                        //         title: Column(
                        //           children: [
                        //             Row(
                        //               mainAxisAlignment: MainAxisAlignment.start,
                        //               children: [
                        //                 Text(
                        //                   "Report Card",
                        //                   style: TextStyle(
                        //                     color: Color(0xFF757575),
                        //                     fontSize: 12.sp,
                        //                     fontWeight: FontWeight.w500,
                        //                     height: 0,
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //             SizedBox(
                        //               height: 1.h,
                        //             ),
                        //             Row(
                        //               children: [
                        //                 Image.asset(
                        //                   'assets/images/PDF.png',
                        //                   scale: 5,
                        //                 ),
                        //                 SizedBox(
                        //                   width: 1.h,
                        //                 ),
                        //                 Column(
                        //                   crossAxisAlignment:
                        //                       CrossAxisAlignment.start,
                        //                   children: [
                        //                     Text(
                        //                       'Report card',
                        //                       style: TextStyle(
                        //                         color: tBlack,
                        //                         fontSize: 10.sp,
                        //                         fontWeight: FontWeight.w400,
                        //                         height: 0,
                        //                       ),
                        //                     ),
                        //                     // Text(
                        //                     //   '867 Kb',
                        //                     //   style: TextStyle(
                        //                     //     color: Color(0xFF8982A2),
                        //                     //     fontSize: 12,
                        //                     //     fontWeight: FontWeight.w400,
                        //                     //     height: 0,
                        //                     //   ),
                        //                     // ),
                        //                   ],
                        //                 ),
                        //                 Spacer(),
                        // GestureDetector(
                        //   onTap: studentDetail['marksheet_url'] ==
                        //               null ||
                        //           studentDetail['marksheet_url'] == ""
                        //       ? () {
                        //         print("image not found");
                        //       }
                        //       : () async {
                        //           _openInAppBrowser(
                        //               studentDetail['marksheet_url']
                        //                   .toString());
                        //         },
                        //   child: Image.asset(
                        //     'assets/images/tabler_download.png',
                        //     scale: 4,
                        //   ),
                        //                 )
                        //               ],
                        //             ),
                        //             SizedBox(
                        //               height: 1.h,
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // );
                    //   },
                    // )),
                    // SizedBox(height: 1.h,),
                // Container(
                //   padding: EdgeInsets.symmetric(vertical: 2),
                //   width: 50.w,
                //   decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(14),
                //       color: tPrimaryColor),
                //   child: TextButton(
                //       onPressed: () {
                //         Estu.navigateTo(context, MarksheetDetailsPage());
                //       },
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.center,
                //         crossAxisAlignment: CrossAxisAlignment.center,
                //         children: [
                //           GestureDetector(
                //             // onTap: studentDetail['marksheet_url'] ==
                //             //             null ||
                //             //         studentDetail['marksheet_url'] == ""
                //             //     ? () {
                //             //       print("image not found");
                //             //     }
                //             //     : () async {
                //             //         _openInAppBrowser(
                //             //             studentDetail['marksheet_url']
                //             //                 .toString());
                //             //       },
                //             child: Image.asset(
                //               'assets/images/tabler_download.png',
                //               scale: 3,
                //               color: tWhite,
                //             ),
                //           ),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           Column(
                //             mainAxisAlignment: MainAxisAlignment.start,
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text(
                //                 "Download",
                //                 style: TextStyle(
                //                     fontWeight: FontWeight.w700,
                //                     color: tWhite,
                //                     fontSize: isTab(context) ? 12.sp : 14.sp),
                //               ),
                //               Text(
                //                 "Final Marksheet",
                //                 style: TextStyle(
                //                     fontWeight: FontWeight.w500,
                //                     color: tWhite,
                //                     fontSize: isTab(context) ? 8.sp : 10.sp),
                //               ),
                //             ],
                //           ),
                //         ],
                //       )),
                // )
//               ],
//             ),
//     );
//   }
// }
