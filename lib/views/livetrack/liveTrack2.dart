import 'dart:async';

import 'package:another_stepper/another_stepper.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';

import 'package:NXT_School_managment_teacher_parent/views/livetrack/components/bottomsheetcard.dart';
import 'package:NXT_School_managment_teacher_parent/views/livetrack/components/steper2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../constants/imageConstant.dart';
import '../../responsive.dart';
import '../choose_student_card/choose_studentcard.dart';

// import 'components/calender.dart';

class LiveTrack2 extends StatefulWidget {
  const LiveTrack2({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<LiveTrack2> createState() => _LiveTrack2State();
}

class _LiveTrack2State extends State<LiveTrack2> {
  var statusChange = 0;
  DateTime selectedDate = DateTime.now();
  // DateTime? _selectedDay;
  // DateTime? _focusedDay;
  _getHolidays(day) {
    return day == DateTime.utc(2021, 12, 02);
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  var res;
  var busDetailsbyId;
  var busDetailsbyIdResNOK;

  // fetchStudentBusDetailsById() async {
  //   if (widget.studntDetails['studentHasBuses'] != 0) {
  //     res = await UserAPI().getBusDetailsbyId(context,
  //         widget.studntDetails['studentHasBuses']['bus_id'].toString());
  //     if (res != null && res['status'] == 'OK') {
  //       setState(() {
  //         busDetailsbyId = res['details'];

  //         print('busDetailsbyId....>>>>>>>>>');
  //       });
  //     } else {
  //       setState(() {
  //         busDetailsbyIdResNOK = res['status'];
  //       });
  //       fetchBusRoutesWithoutModel();
  //     }
  //   } else {
  //     setState(() {
  //       busDetailsbyIdResNOK = 'NOK';
  //     });
  //   }
  // }

  late Timer timer;
  void initState() {
    // fetchStudentBusDetailsById();
    // fetchBusRoutesWithoutModel();
    // startAutoReload();
    // fectVechileDetails();
    // TODO: implement initState
    super.initState();
  }

  // startAutoReload() {
  //   if (mounted)
  //     timer = Timer.periodic(Duration(seconds: 5), (Timer t) {
  //       Estu.forceNavigateTo(
  //           context,
  //           LiveTrack(
  //             studntDetails: widget.studntDetails,
  //           ));
  //     });
  // }
  // @override
  // void dispose() {
  //   timer.cancel();
  // }

  var routeDeatil;
  var resNok;
  fetchBusRoutesWithoutModel() async {
    var res = await UserAPI().getBusRoutesWithoutModel(
        context,
        widget.studntDetails['studentHasBuses']['bus_id'].toString(),
        widget.studntDetails['studentHasBuses']['student_id'].toString());
    if (res != null && res['status'] == 'OK') {
      setState(() {
        routeDeatil = res['details'];
      });
    } else {
      setState(() {
        resNok = res['status'];
      });
    }
  }

  // @override
  // void initState() {

  //   // TODO: implement initState
  //   super.initState();
  // }

  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    List<StepperData> stepperData = [
      StepperData(
        title: StepperText(
          "Create online store",
          textStyle: TextStyle(
            color: tBlack,
            fontSize: isTab(context) ? 9.sp : 13.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: StepperText(
          "Store created successfully and you can share your store link",
          textStyle: TextStyle(
            fontSize: isTab(context) ? 7.sp : 10.sp,
            color: tGray,
          ),
        ),
        iconWidget: Container(
          height: 10,
          width: 10,
          decoration: BoxDecoration(
              color: tPrimaryColor, borderRadius: BorderRadius.circular(20)),
          child: Center(
            child: Text(
              '1',
              style: TextStyle(
                color: tWhite,
                fontSize: isTab(context) ? 9.sp : 12.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
      StepperData(
        title: StepperText(
          "Setup payment method",
          textStyle: TextStyle(
              color: tBlack,
              fontSize: isTab(context) ? 9.sp : 13.sp,
              fontWeight: FontWeight.w700),
        ),
        subtitle: StepperText(
          "Choose how you would like to receive payment for your orders.",
          textStyle: TextStyle(
            fontSize: isTab(context) ? 7.sp : 10.sp,
            color: tGray,
          ),
        ),
        iconWidget: Container(
          height: 10,
          width: 10,
          decoration: BoxDecoration(
              color: tPrimaryColor, borderRadius: BorderRadius.circular(20)),
          child: Center(
            child: Text(
              '2',
              style: TextStyle(
                color: tWhite,
                fontSize: isTab(context) ? 9.sp : 12.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
      StepperData(
        title: StepperText(
          "Add products",
          textStyle: TextStyle(
            color: tBlack,
            fontSize: isTab(context) ? 9.sp : 13.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: StepperText(
          "Create your first product by adding the product name and image",
          textStyle: TextStyle(
            fontSize: isTab(context) ? 7.sp : 10.sp,
            color: tGray,
          ),
        ),
        iconWidget: Container(
          height: 10,
          width: 10,
          decoration: BoxDecoration(
              color: tPrimaryColor, borderRadius: BorderRadius.circular(20)),
          child: Center(
            child: Text(
              '3',
              style: TextStyle(
                color: tWhite,
                fontSize: isTab(context) ? 9.sp : 12.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: tWhite,
      appBar: globalAppBar(context, "Live track"),
      //  AppBar(
      //
      //   backgroundColor: tWhite,
      //   automaticallyImplyLeading: false,
      //   centerTitle: true,
      //   leading: GestureDetector(
      //     onTap: () {
      //       Estu.forceNavigateTo(context, StudentCard());
      //     },
      //     child: Icon(
      //       Icons.keyboard_arrow_left,
      //       color: tPrimaryColor,
      //       size: isTab(context) ? 40 : 30,
      //     ),
      //   ),
      //   title: GestureDetector(
      //     // onTap: (){
      //     //   Estu.navigateTo(context, StudentCard());

      //     // },
      //     child: Text(
      //       'Live track',
      //       style: TextStyle(
      //           color: tBlack,
      //
      //           fontSize: isTab(context) ? 10.sp : 13.sp,
      //           fontWeight: FontWeight.w500),
      //     ),
      //   ),
      // ),

      body: WillPopScope(
        onWillPop: () {
          return Estu.forceNavigateTo(context, StudentCard());
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                  child: statusChange == 1
                      ? SizedBox(
                          height: 4.h,
                        )
                      : Container()),
              SizedBox(
                height: 1.h,
              ),
              GestureDetector(
                onTap: () {
                  print('object');
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 3.5.w, vertical: 1.3.h),
                      decoration: BoxDecoration(
                          color: tWhite,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [tBoxShadow]),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: isTab(context) ? 43 : 33,
                            backgroundImage: AssetImage(Images.PROFILE),
                          ),
                          SizedBox(
                            width: 2.5.w,
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Shrvan prjpt',
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 11.sp : 14.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      'ID : 2893TW83',
                                      style: TextStyle(
                                          color: tPrimaryColor,
                                          fontSize:
                                              isTab(context) ? 7.sp : 10.5.sp,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                GestureDetector(
                                  onTap: () {},
                                  child: Image.asset(
                                    Images.CALL,
                                    scale: isTab(context) ? 2.5 : 3.5,
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: isTab(context) ? 12 : 8),
                      decoration: BoxDecoration(
                          color: tWhite,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [tBoxShadow]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 18 : 12,
                                vertical: 5),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'AP 16 CH 0123',
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 11.sp : 13.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(
                                      height: 0.7.h,
                                    ),
                                    Text(
                                      'Pickup',
                                      style: TextStyle(
                                          color: tPrimaryColor,
                                          fontSize:
                                              isTab(context) ? 8.sp : 11.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                Image.asset(
                                  Images.MESSANGER,
                                  scale: isTab(context) ? 2.5 : 2.8,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 0.7.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 18 : 12),
                            child: Row(
                              children: [
                                Image.asset(
                                  Images.SCHOOLBUS,
                                  scale: isTab(context) ? 2 : 3,
                                ),
                                SizedBox(
                                  width: 1.5.w,
                                ),
                                Text(
                                  'Route 12',
                                  style: TextStyle(
                                      color: tBlack,
                                      fontSize: isTab(context) ? 8.sp : 11.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                                Spacer(),
                                Text(
                                  'Uppal to HitechCity',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 7.sp : 10.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                                // Image.asset(
                                //   Images.MEMBEERS,
                                //   scale: isTab(context) ? 2.5 : 3.5,
                                // ),
                                // SizedBox(
                                //   width: 1.w,
                                // ),
                                // Text(
                                //   '30',
                                //   style: TextStyle(
                                //       color: tBlack,
                                //
                                //       fontSize: isTab(context) ? 9.sp : 11.sp,
                                //       fontWeight: FontWeight.w400),
                                // ),
                                // SizedBox(
                                //   width: 3.w,
                                // ),
                                // Image.asset(
                                //   Images.CORRECT,
                                //   scale: isTab(context) ? 2.5 : 3.5,
                                // ),
                                // SizedBox(
                                //   width: 1.w,
                                // ),
                                // Text(
                                //   '6',
                                //   style: TextStyle(
                                //       color: tPrimaryColor,
                                //
                                //       fontSize: isTab(context) ? 9.sp : 11.sp,
                                //       fontWeight: FontWeight.w400),
                                // ),
                                // SizedBox(
                                //   width: 3.w,
                                // ),
                                // Image.asset(
                                //   Images.CLOCK,
                                //   scale: isTab(context) ? 2.5 : 3.5,
                                // ),
                                // SizedBox(
                                //   width: 1.w,
                                // ),
                                // Text(
                                //   '6',
                                //   style: TextStyle(
                                //
                                //       color: Colors.orange,
                                //       fontSize: isTab(context) ? 9.sp : 11.sp,
                                //       fontWeight: FontWeight.w400),
                                // ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 0.6.h,
                          ),
                          Divider(thickness: 0.6, color: tDivider),
                          SizedBox(
                            height: 0.6.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 18 : 12,
                                vertical: 5),
                            child: statusChange == 0
                                ? Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'next_stop'.tr + ' : Madhapur',
                                        style: TextStyle(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 7.sp : 10.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      SizedBox(height: 1.h),
                                      Text(
                                        'estimated_time'.tr + ' : 09:00 AM',
                                        style: TextStyle(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 7.sp : 10.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  )
                                : Text(
                                    '07/09/2022',
                                    style: TextStyle(
                                        color: tBlack,
                                        fontSize: isTab(context) ? 7.sp : 10.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: 14),
              //   child: Card(
              //     shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8)),
              //     child: Container(
              //         padding:
              //             EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
              //         decoration: BoxDecoration(
              //             color: tWhite,
              //             borderRadius: BorderRadius.circular(8),
              //             boxShadow: [tBoxShadow]),
              //         child: Steper2()),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

displayDialogBox(context) {
  return showModalBottomSheet(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.0))),
      backgroundColor: tWhite,
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [BottomsheetCard()],
          ));
}
