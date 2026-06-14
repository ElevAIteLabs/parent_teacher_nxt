import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/views/timeTable/components/classTimeTable.dart';
// import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:sticky_headers/sticky_headers.dart';
import '../../constants/constants.dart';
import '../../responsive.dart';

class Timetable extends StatefulWidget {
  const Timetable({
    Key? key,
    this.studntDetails,
  }) : super(key: key);

  final studntDetails;

  @override
  State<Timetable> createState() => _TimetableState();
}

class _TimetableState extends State<Timetable> {
  List<String> classes = [
    '8th class',
    '9th class',
    '6th class',
    '5th class',
    '3th class'
  ];
  List<String> roomno = ['303', '304', '405', '205', '105'];
  List colors = [tYellow, tTextBlue, tPrimaryColor, tPink, tBrown];

  var timetableRes;
  var timetableResNok;
  var timeTable;
  var timetableResNokk;
  bool isLoading = true;
  Future<void> fetchTimeTable() async {
    setState(() {
      isLoading = true; // Set loading state to true
    });
    try {
      print("Fetching timetable...");
      var response = await UserAPI().getTimeTable(
        context,
        widget.studntDetails['student_id'].toString(),
      );

      if (response['status'] == 'OK') {
        setState(() {
          timeTable = response['details'];
          // timetableResNok.clear(); // Clear any previous error messages
          timetableResNok = response['status'];
        });
      } else {
        setState(() {
          timetableResNok = response['status']; // Store the error response
          timeTable = null; // Clear timetable data in case of error
        });
        print("Timetable Fetch Error: ${response['error']}");
      }
    } catch (e) {
      print("API Call Error: $e");
      // Handle any exceptions that occur during the API call
      setState(() {
        timetableResNok = {'error': 'An error occurred.'};
        timeTable = null;
      });
    } finally {
      setState(() {
        isLoading = false; // Set loading state to false
      });
    }
  }

  @override
  void initState() {
    fetchTimeTable();
    super.initState();
  }

  DateTime pickDate = DateTime.now();
  dispayDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: pickDate,
      firstDate: DateTime.utc(2023),
      lastDate: DateTime.now().add(Duration(days: 365)),
      confirmText: 'Ok',
      cancelText: 'Cancel',
    );
    if (pickedDate != null) {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      print(pickedDate);
      await prefs.setString('filterDate', pickedDate.toString());
      fetchTimeTable();
      setState(() {
        pickDate = pickedDate;
      });
      print(pickedDate.toString());
    }
  }

  int selectedIndex = 0;
  var _selectedValue;
  @override
  Widget build(BuildContext context) {
    double _pageHeight = MediaQuery.of(context).size.height;
    double _pageWidth = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: globalAppBar(
          context,
          'time_table'.tr,
        ),
        body: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            itemCount: 1,
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
              return Column(
                children: [
                  if (index == 0) SizedBox(height: isTab(context) ? 1.h : 1.h),
                  if (index == 0)
                    Container(
                      width: _pageWidth,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          DatePicker(
                            DateTime.now(),
                            height: _pageHeight * 0.14,
                            initialSelectedDate: DateTime.now(),
                            selectionColor: tPrimaryColor,
                            selectedTextColor: Colors.white,
                            onDateChange: (date) async {
                              final SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              print(date);
                              await prefs.setString(
                                  'filterDate', date.toString());
                              // New date selected
                              timeTable = {};
                              timetableRes = {};
                              timetableResNok = {};
                              setState(() {
                                fetchTimeTable();
                                _selectedValue = date;
                                print('here');
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  SizedBox(
                    height: isTab(context) ? 1.h : 1.h,
                  ),
                  StickyHeader(
                    header: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                          horizontal: 3.5.w, vertical: 1.5.h),
                      margin: EdgeInsets.only(bottom: 2.h, top: 0.h),
                      decoration: BoxDecoration(
                          color: tWhite,
                          borderRadius: BorderRadius.circular(0),
                          boxShadow: [tBoxShadow]),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _selectedValue != null
                                ? Estu.dateFormate(_selectedValue).toString()
                                : Estu.dateFormate(DateTime.now()).toString(),
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          GestureDetector(
                            onTap: () {
                              // dispayDatePicker();
                            },
                            child: Image.asset(
                              Images.CALENDER_ICON,
                              color: tPrimaryColor,
                              scale: isTab(context) ? 2.5 : 3,
                            ),
                          )
                        ],
                      ),
                    ),
                    content:
                        // timetableResNok.isEmpty
                        //     ? Container(
                        //         height: 14.h,
                        //         child: SpinKitThreeBounce(
                        //           color: tPrimaryColor,
                        //           size: 30.0,
                        //         ),
                        //       )
                        //     :
                        timeTable == null || isLoading == true
                            ? timetableResNok == 'NOK'
                                ? Center(
                                    child: Lottie.asset(
                                      Images.NO_DATA_LOTTIE,
                                    ),
                                  )
                                : ListView.builder(
                                    itemCount: 5,
                                    shrinkWrap: true,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return Shimmer.fromColors(
                                        baseColor: Colors.grey[300]!,
                                        highlightColor: Colors.grey[100]!,
                                        child: Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: 8.0, horizontal: 16.0),
                                          width: double.infinity,
                                          height: 10.h,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadiusDirectional.only(
                                                    bottomStart:
                                                        Radius.circular(6),
                                                    topStart:
                                                        Radius.circular(6),
                                                    topEnd: Radius.circular(6),
                                                    bottomEnd:
                                                        Radius.circular(6)),
                                          ),
                                        ),
                                      );
                                    },
                                  )

                            // Center(
                            //     child: CircularProgressIndicator(
                            //       color: tPrimaryColor,
                            //     ), // Use CircularProgressIndicator
                            //   )
                            : ClassTimetable(
                                timeTable: timeTable,
                                colors: colors,
                                classes: classes,
                                roomno: roomno),
                  ),
                ],
              );
            }));
  }
}
