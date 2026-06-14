import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/models/dairyListModel.dart'
    as DAIRY;
import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/classDairy.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';

class DairyPage extends StatefulWidget {
  const DairyPage({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<DairyPage> createState() => _DairyPageState();
}

class _DairyPageState extends State<DairyPage> {
  DateTime pickedDate = DateTime.now();
  var dairyList = <DAIRY.Detail>[]; // List to hold diary details
  var resNok;

  // Fetch diary list
  fetchDiaryList() async {
    var response = await UserAPI().getDairyList(
        context, '0', widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        dairyList = (response['details'] as List)
            .map((item) => DAIRY.Detail.fromJson(item))
            .toList(); // Populate the dairyList
      });
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    fetchDiaryList(); // Fetch data on init
  }

  String getDateformat(String dateString) {
    final inputFormat = DateFormat('yyyy-MM-dd');
    final outputFormat = DateFormat("dd MMMM y");

    final date = inputFormat.parse(dateString);
    return outputFormat.format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: globalAppBar(context, "diary".tr),
      body: Column(
        children: [
          SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),
          switchingDayWidget(context),
          SizedBox(height: isTab(context) ? 1.7.h : 1.7.h),
          resNok == 'NOK'
              ? Center(child: Container(
          
                width: 28.h,
                child: Lottie.asset(Images.NO_DATA_LOTTIE,)) )
              : dairyList.isEmpty // Check if dairyList is empty for loading state
                  ? ListView.builder(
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
                            height: 15.h,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        );
                      },
                    )
                  : Expanded(
                      child: DairyPagePagination(
                        dairyData: dairyList, // Pass the dairyList here
                      ),
                    ),
        ],
      ),
    );
  }

  Widget switchingDayWidget(BuildContext context) {
    ParentProvider _data = Provider.of<ParentProvider>(context);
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
        setState(() {
          _data.selectedDate = pickedDate.toString();
        });

        Estu.forceNavigateTo(
          context,
          DairyPage(studntDetails: widget.studntDetails),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          boxShadow: [tBoxShadow],
          color: tWhite,
          borderRadius: BorderRadius.circular(10),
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
                            fontWeight: FontWeight.w600,
                          ),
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
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  prefs.setString('filterDate', pickedDate.toString());
                  setState(() {
                    _data.selectedDate = pickedDate.toString();
                  });

                  Estu.forceNavigateTo(
                    context,
                    DairyPage(studntDetails: widget.studntDetails),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: tPrimaryColor),
                    borderRadius: BorderRadius.circular(4),
                  ),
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

class DairyPagePagination extends StatefulWidget {
  const DairyPagePagination({Key? key, required this.dairyData}); // Make dairyData required
  final List<DAIRY.Detail> dairyData; // Ensure this is a list

  @override
  State<DairyPagePagination> createState() => _DairyPagePaginationState();
}

class _DairyPagePaginationState extends State<DairyPagePagination> {
  late List<DAIRY.Detail> dairyList;
  ScrollController scrollController = ScrollController();
  int page = 0;

  @override
  void initState() {
    super.initState();
    dairyList = List.from(widget.dairyData); // Initialize dairyList with passed data
    scrollController.addListener(_scrollListener);
  }

  _scrollListener() {
    if (scrollController.position.atEdge && scrollController.position.pixels != 0) {
      print('End Scroll');
      page++;
      fetchDairyList(); // Fetch new data based on the updated page
    }
  }

  fetchDairyList() async {
    var response = await UserAPI().getDairyList(context, page.toString(), '163');
    
    if (response != null && response['status'] == 'OK') {
      setState(() {
        var newDairyDetails = (response['details'] as List)
            .map((item) => DAIRY.Detail.fromJson(item))
            .toList();
        dairyList.addAll(newDairyDetails); // Append new items to the list
      });
    } else {
      print('End of data or error: ${response['status']}');
    }
  }
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  
    
    
    ListView.separated(
        padding: EdgeInsets.symmetric(horizontal:3.w),
        itemBuilder: (context, index) {
          var dairyListData = dairyList[index];
          return Container(
            decoration: BoxDecoration(
                color: tWhite,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [tBoxShadow]),
            padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dairyListData.studentDairyDetails.subject,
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
                            ClassDiary(
                              studentDairyId:
                                  dairyListData.studentHasDairyId.toString(),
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
                  dairyListData.studentDairyDetails.dairy,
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
                SizedBox(height: 1.5.h),Row(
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
                              dairyListData.studentDairyDetails.teacherDetails.name,
                              overflow: TextOverflow.ellipsis,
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
                    SizedBox(width: 2.w), // Optional: add spacing before date
                    Text(
                      'submission_date'.tr +
                          Estu.dateFormate(
                            DateTime.parse(dairyListData.studentDairyDetails.submissionDate.toString()),
                          ).toString(),
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: tGray,
                        fontWeight: FontWeight.w600,
                        fontSize: isTab(context) ? 8.sp : 10.sp,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 1.h),
              ],
            ),
          );
          // DairyWidget(
          //   index: index,
          // );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 2.h);
        },
        itemCount: dairyList.length);
 
  }
}
