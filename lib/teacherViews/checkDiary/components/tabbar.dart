// ignore_for_file: must_be_immutable

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/studentProfile.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../responsive.dart';

class CheckDairyStudentsList extends StatefulWidget {
  CheckDairyStudentsList(
      {required this.studentsList, required this.isFromDairy});

  List studentsList = [];
  final bool isFromDairy;

  @override
  State<CheckDairyStudentsList> createState() => _CheckDairyStudentsListState();
}

class _CheckDairyStudentsListState extends State<CheckDairyStudentsList>
    with SingleTickerProviderStateMixin {
  List<String> items = [
    "Completed list (25)",
    "Pending list (10)",
  ];

  List completedList = [];
  List pendingList = [];

  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    if (widget.isFromDairy) {
      completedList = widget.studentsList
          .where((element) =>
              '${element['student_dairy_details']['student_dairy_status']}' ==
              '1')
          .toList();
      pendingList = widget.studentsList
          .where((element) =>
              '${element['student_dairy_details']['student_dairy_status']}' ==
              '2')
          .toList();
    } else {
      completedList = widget.studentsList
          .where((element) => '${element['student_assignment_status']}' == '1')
          .toList();
      pendingList = widget.studentsList
          .where((element) => '${element['student_assignment_status']}' == '2')
          .toList();
    }
  }

  var current;
  bool isCompletedList = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Container(
              decoration: BoxDecoration(color: tWhite, boxShadow: [tBoxShadow]),
              child: TabBar(
                onTap: (value) {
                  setState(() {
                    if (value == 0) {
                      isCompletedList = true;
                    } else {
                      isCompletedList = false;
                    }
                  });
                },
                controller: tabController,
                labelColor: tWhite,
                labelPadding: EdgeInsets.symmetric(
                    horizontal: isTab(context) ? 0.9.w : 0.9.w,
                    vertical: isTab(context) ? 10 : 4),
                indicatorSize: TabBarIndicatorSize.label,
                unselectedLabelColor: tPrimaryColor,
                indicator: BoxDecoration(
                  color: tPrimaryColor,
                  borderRadius: BorderRadius.circular(5.0),
                ),
                tabs: [
                  Tab(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "CompltedList (${completedList.length})",
                          style: TextStyle(fontSize: isTab(context) ? 22 : 16),
                        ),
                      ),
                    ),
                  ),
                  Tab(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "PendingList (${pendingList.length})",
                          style: TextStyle(fontSize: isTab(context) ? 22 : 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemCount:
                  isCompletedList ? completedList.length : pendingList.length,
              scrollDirection: Axis.vertical,
              itemBuilder: (ctx, index) {
                var details = isCompletedList
                    ? widget.isFromDairy
                        ? completedList[index]
                        : completedList[index]['student_details']
                    : widget.isFromDairy
                        ? pendingList[index]
                        : pendingList[index]['student_details'];
                String updatedTime = '';
                if (widget.isFromDairy) {
                  updatedTime = Estu().fullDateTimeFormatTo12Hour(
                      '${details['student_dairy_details']['updated_on'] ?? DateTime.now()}');
                } else {
                  updatedTime = Estu().fullDateTimeFormatTo12Hour(
                      '${details['updated_on'] ?? DateTime.now()}');
                }
                // String studentDairyStatus = '${details['student_dairy_details']['student_dairy_status']}';
                String isRead = '2';
                if (widget.isFromDairy) {
                  isRead = '${details['student_dairy_details']['is_read']}';
                } else {
                  isRead = '${details['is_read']}';
                }
                return Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: isTab(context) ? 8 : 8,
                      vertical: isTab(context) ? 8 : 8),
                  child: CardWidget(
                    child: GestureDetector(
                      onTap: () {
                        Estu.forceNavigateTo(
                            context,
                            StudentProfile(
                              studentDetails: details,
                            ));
                      },
                      child: Container(
                        // margin: const EdgeInsets.only(top: 30),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              child: Row(
                                // mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // Text(details['student_id'] .toString()),
                                  // Container(
                                  //   child: Image.network(
                                  //     '${details['profile_photo']}',
                                  //     scale: 3.5,
                                  //   ),
                                  // ),
                                  Container(
                                    height: isTab(context) ? 9.h : 9.h,
                                    width: isTab(context) ? 14.w : 17.w,
                                    decoration: BoxDecoration(
                                      color: tWhite,
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: CachedNetworkImage(
                                        imageUrl: '${details['profile_photo']}',
                                        fit: BoxFit.cover,
                                        // maxWidthDiskCache: 300,
                                        progressIndicatorBuilder:
                                            (context, url, downloadProgress) =>
                                                SpinKitThreeBounce(
                                          size: isTab(context) ? 10 : 10,
                                          color: tSecondaryColor,
                                        ),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${details['student_name']}',
                                            style: GoogleFonts.nunito(
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 13.sp,
                                                fontWeight: FontWeight.w700),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Roll no : ${details['rool_number']}',
                                                style: TextStyle(
                                                  color: tBlack,
                                                  fontSize: isTab(context)
                                                      ? 8.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              Spacer(),
                                              Text(
                                                isCompletedList
                                                    ? 'Completed on ${updatedTime}'
                                                    : isRead == '1'
                                                        ? 'Seen at ${updatedTime}'
                                                        : 'Not yet seen',
                                                style: TextStyle(
                                                  color: tBlack,
                                                  fontSize: isTab(context)
                                                      ? 8.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class TextStGoogleFonts {}
