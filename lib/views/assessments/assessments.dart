import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';

import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/view_assignment.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';
import 'package:NXT_School_managment_teacher_parent/models/assignmentListModel.dart'
    as DAIRY;

class Assessments extends StatefulWidget {
  const Assessments({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<Assessments> createState() => _AssessmentsState();
}

class _AssessmentsState extends State<Assessments> {
  DateTime pickedDate = DateTime.now();

  String getDateformat(String dateString) {
    final inputFormat = DateFormat('yyyy-MM-dd');
    final outputFormat = DateFormat("dd MMMM y");

    final date = inputFormat.parse(dateString);
    return outputFormat.format(date);
  }

  getDay(date) {}
  Future<DAIRY.AssignmentModel>? Assessment;
  void initState() {
    Assessment = UserAPI().getAssessmentList(
        context, '0', widget.studntDetails['student_id'].toString());
    print('herer');
    print(Assessment);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: globalAppBar(context, "Assignment".tr),
      body: Column(
        children: [
          SizedBox(height: 1.5.h),
          switchingDayWidget(context),
          SizedBox(height: 1.7.h),
          FutureBuilder<DAIRY.AssignmentModel>(
              future: Assessment,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return ListView.builder(
                    itemCount: 2,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 16.0),
                          width: double.infinity,
                          height: 10.h,
                          decoration: BoxDecoration(
                            boxShadow: [tBoxShadow],
                            color: tWhite,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                  );
                }
                if (snapshot.hasError) {
                  print(snapshot.error.toString());
                }

                if (snapshot.hasData) {
                  return Container(
                    child: Expanded(
                      child: AssessmentsPagination(
                        dairyData: snapshot.data,
                      ),
                    ),
                  );
                } else {
                  return Center(
                    child: Container(
                      height: 30.h,
                      child: Lottie.asset(
                        Images.NO_DATA_LOTTIE,
                      ),
                    ),
                  );
                }
              }),
        ],
      ),
    );
  }

  Widget switchingDayWidget(BuildContext context) {
    ParentProvider _data = Provider.of<ParentProvider>(context);
    // ignore: unused_local_variable
    var pickedDateTime;
    return InkWell(
      onTap: () async {
        pickedDate = (await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1950),
          lastDate: DateTime(2100),
          initialEntryMode: DatePickerEntryMode.calendarOnly,
        ))!;
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('filterDate', pickedDate.toString());
        print('pickedDate');
        print(pickedDate);
        print('pickedDate');
        await prefs.setString('filterDate', pickedDate.toString());
        setState(() {
          _data.selectedDate = pickedDate.toString();
          pickedDateTime = prefs.getString('filterDate');
        });

        Estu.forceNavigateTo(
            context,
            Assessments(
              studntDetails: widget.studntDetails,
            ));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          boxShadow: [tBoxShadow],
          color: tWhite,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          _data.selectedDate != null
                              ? getDateformat(_data.selectedDate)
                              : Estu.dateFormate(DateTime.now()),
                          style: TextStyle(
                              color: tPrimaryColor,
                              fontSize: isTab(context) ? 11.sp : 14.sp,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  pickedDate = (await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1950),
                    lastDate: DateTime(2100),
                    initialEntryMode: DatePickerEntryMode.calendarOnly,
                  ))!;
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  prefs.setString('filterDate', pickedDate.toString());
                  print('pickedDate');
                  print(pickedDate);
                  print('pickedDate');
                  await prefs.setString('filterDate', pickedDate.toString());
                  setState(() {
                    _data.selectedDate = pickedDate.toString();
                    pickedDateTime = prefs.getString('filterDate');
                  });

                  Estu.forceNavigateTo(
                      context,
                      Assessments(
                        studntDetails: widget.studntDetails,
                      ));
                },
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(color: tPrimaryColor),
                      borderRadius: BorderRadius.circular(4)),
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.keyboard_arrow_down,
                        color: tPrimaryColor, size: isTab(context) ? 40 : 25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AssessmentsPagination extends StatefulWidget {
  const AssessmentsPagination({Key? key, this.dairyData});
  final dairyData;
  @override
  State<AssessmentsPagination> createState() => _AssessmentsPaginationState();
}

class _AssessmentsPaginationState extends State<AssessmentsPagination> {
  late List<DAIRY.Detail> dairyList;
  ScrollController scrollController = new ScrollController();
  int page = 0;

  late double scrollPosition;
  _scrollListener() {
    if (scrollController.position.maxScrollExtent > scrollController.offset &&
        scrollController.position.maxScrollExtent - scrollController.offset <=
            95) {
      print('End Scroll');
      page = (page + 1);
      UserAPI().getAssessmentList(context, page.toString(), '163').then((val) {
        // currentPage = currentPage++;
        // ignore: unnecessary_null_comparison
        if (val.details != null) {
          setState(() {
            // currentPage = currentPage + 1;
            dairyList.addAll(val.details);
          });
        } else {
          return Center(
            child: Text('End of data'),
          );
        }
      });
    }
  }

  void initState() {
    scrollController = ScrollController();
    dairyList = widget.dairyData.details;
    scrollController.addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 3.w),
        itemBuilder: (context, index) {
          var dairyListData = dairyList[index];
          return Container(
            decoration: BoxDecoration(
                color: tWhite,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [tBoxShadow]),
            padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      // '',
                      dairyListData.assignmentDetails.subjectName,
                      style: TextStyle(
                        color: tPrimaryColor,
                        fontSize: isTab(context) ? 10.sp : 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Estu.navigateTo(
                            context,
                            ViewAssignment(
                              assignmentDetailsId: dairyListData.id.toString(),
                            ));
                      },
                      child: Container(
                        // width: 10.h,
                        // height: 4.h,
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 0.9.h),
                        decoration: BoxDecoration(
                          // boxShadow: [tBoxShadow],
                          color: tPrimaryColor,
                          border: Border.all(color: tPrimaryColor),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        alignment: Alignment.center,
                        child: Row(
                          children: [
                            Icon(
                              Icons.remove_red_eye,
                              color: tWhite,
                              size: isTab(context) ? 30 : 20,
                            ),
                            SizedBox(width: isTab(context) ? 1.w : 2.w),
                            Text(
                              "view".tr,
                              style: TextStyle(
                                  color: tWhite,
                                  fontWeight: FontWeight.w600,
                                  fontSize: isTab(context) ? 10.sp : 13.sp),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.5.h),
                Text(
                  dairyListData.assignmentDetails.assessment,
                  style: TextStyle(
                      color: tGray,
                      fontWeight: FontWeight.w400,
                      fontSize: isTab(context) ? 8.sp : 10.sp),
                ),
                SizedBox(height: 1.h),
                Container(
                  alignment: Alignment.center,
                  height: 1.h,
                  child: Divider(
                      color: tLightGray, height: 0.5.h, thickness: 0.1.h),
                ),
                SizedBox(height: 1.5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Image.asset(
                            Images.TEACHER,
                            scale: isTab(context) ? 2.5 : 4,
                          ),
                          SizedBox(width: 1.w),
                          Expanded(
                            child: Text(
                              dairyListData.assignmentDetails.teacherName,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(
                                color: tGray,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 9.sp : 11.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 2.w), // Optional spacing between name and date
                    Flexible(
                      child: Text(
                        'submission_date'.tr +
                            Estu.dateFormate(
                              DateTime.parse(dairyListData.assignmentDetails.submissionDate.toString()),
                            ).toString(),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          color: tGray,
                          fontWeight: FontWeight.w600,
                          fontSize: isTab(context) ? 8.sp : 10.sp,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 1.h),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 2.h);
        },
        itemCount: dairyList.length);
  }
}
