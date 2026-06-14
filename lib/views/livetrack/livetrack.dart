import 'dart:async';

import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';

import 'package:NXT_School_managment_teacher_parent/views/livetrack/components/bottomsheetcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../constants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../responsive.dart';
import 'components/steper.dart';
import 'package:url_launcher/url_launcher.dart';

// import 'components/calender.dart';

class LiveTrack extends StatefulWidget {
  const LiveTrack({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<LiveTrack> createState() => _LiveTrackState();
}

class _LiveTrackState extends State<LiveTrack> {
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

  fetchStudentBusDetailsById() async {
    if (widget.studntDetails['studentHasBuses'] != 0) {
      res = await UserAPI().getBusDetailsbyId(context,
          widget.studntDetails['studentHasBuses']['bus_id'].toString());
      if (res != null && res['status'] == 'OK') {
        setState(() {
          busDetailsbyId = res['details'];

          print('busDetailsbyId....>>>>>>>>>$busDetailsbyId');
        });
      } else {
        setState(() {
          busDetailsbyIdResNOK = res['status'];
        });
        fetchBusRoutesWithoutModel();
      }
    } else {
      setState(() {
        busDetailsbyIdResNOK = 'NOK';
      });
    }
  }

  late Timer timer;
  void initState() {
    fetchStudentBusDetailsById();
    fetchBusRoutesWithoutModel();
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
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: tWhite.withOpacity(0.9),
            image: DecorationImage(
              image: AssetImage(
                  'assets/images/splashScreen.png'), // Replace with your background image path
              fit: BoxFit.cover, // You can adjust the fit as needed
            ),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar:
              // globalAppBar(context, "live_track".tr),
              AppBar(
            backgroundColor: tWhite,
            automaticallyImplyLeading: false,
            centerTitle: true,
            leading: GestureDetector(
                onTap: () {
                  Estu.navigateBack(context);
                },
                child: 
                // Image.asset(
                //   Images.BACK_ICON,
                //   color: tPrimaryColor,
                //   scale: 4,
                // )
                 Icon(
                  Icons.keyboard_arrow_left,
                  color: tPrimaryColor,
                  size: isTab(context) ? 40 : 30,
                ),
                ),
          //          title: Text(
          //   "Bus Tracking".tr,
          //   style: TextStyle(
          //       fontSize: isTab(context) ? 10.sp : 14.sp,
          //       color: tBlack,
          //       fontWeight: FontWeight.w600),
          // ),
            title: GestureDetector(
              // onTap: (){
              //   Estu.navigateTo(context, StudentCard());

              // },
              child: Text('Bus Tracking',
                  style:TextStyle(
                      color: tBlack,
                      fontSize: isTab(context) ? 10.sp : 14.sp,
                      fontWeight: FontWeight.w800)),
            ),
          ),
          body:
              //  busDetailsbyId == null
              // ?
              busDetailsbyIdResNOK == 'NOK'
                  // ? Align(
                  //     alignment: Alignment.center,
                  //     child: CircularProgressIndicator(
                  //       color: tPrimaryColor,
                  //     ),
                  //   )
                  ? Align(
                      alignment: Alignment.center,
                      child: Container(
                          height: isTab(context) ? 40.h : 40.h,
                          child: Text('no_busdetails_found'.tr)),
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.all(15.0),
                        child: Column(
                          children: [
                            Container(
                                child: statusChange == 1
                                    ? SizedBox(
                                        height: isTab(context) ? 4.h : 4.h,
                                      )
                                    : Container()),
                            SizedBox(
                              height: isTab(context) ? 1.h : 1.h,
                            ),
                            GestureDetector(
                              onTap: () {
                                print('object');
                              },
                              child: busDetailsbyId == null
                                  ? ProfileShimmer()
                                  : Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 3.5.w, vertical: 1.3.h),
                                      decoration: BoxDecoration(
                                          color: tWhite,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          boxShadow: [tBoxShadow]),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            children: [
                                              busDetailsbyId['DriverDetails'][
                                                              'profile_picture'] ==
                                                          null ||
                                                      busDetailsbyId[
                                                                  'DriverDetails']
                                                              [
                                                              'profile_picture'] ==
                                                          ""
                                                  ? CircleAvatar(
                                                      radius: isTab(context)
                                                          ? 43
                                                          : 33,
                                                      backgroundImage:
                                                          AssetImage(
                                                              Images.PROFILE),
                                                    )
                                                  : CircleAvatar(
                                                      radius: isTab(context)
                                                          ? 43
                                                          : 33,
                                                      backgroundImage: NetworkImage(
                                                          busDetailsbyId[
                                                                  'DriverDetails']
                                                              [
                                                              'profile_picture']),
                                                    ),
                                              SizedBox(
                                                width: isTab(context)
                                                    ? 2.5.w
                                                    : 2.5.w,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      TextWidget(
                                                          text: busDetailsbyId[
                                                                          'DriverDetails']
                                                                      [
                                                                      'employ_name'] ==
                                                                  null
                                                              ? '-'
                                                              : busDetailsbyId[
                                                                      'DriverDetails']
                                                                  [
                                                                  'employ_name'],
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 11.sp
                                                                  : 14.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                      // Spacer(),
                                                    ],
                                                  ),
                                                  TextWidget(
                                                      text: 'id'.tr +
                                                          ' : ${busDetailsbyId['DriverDetails']['employee_id']}',
                                                      color: tPrimaryColor,
                                                      fontSize: isTab(context)
                                                          ? 7.sp
                                                          : 10.5.sp,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                ],
                                              ),
                                            ],
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              launch(
                                                "tel://" +
                                                    busDetailsbyId[
                                                                'DriverDetails']
                                                            ['phone_number']
                                                        .toString(),
                                              );
                                            },
                                            child: Image.asset(
                                              Images.CALL,
                                              scale: isTab(context) ? 2.5 : 3.5,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                            ),
                            SizedBox(
                              height: isTab(context) ? 0.5.h : 2.h,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w, vertical: 1.h),
                              decoration: BoxDecoration(
                                  color:tWhite,
                                  border: Border.all(
                                      color: Color.fromRGBO(38, 97, 27, 0.1)),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextWidget(
                                        text: 'Kukatpally',
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      Image.asset(
                                        Images.ROUTE_ICON,
                                        scale: 4,
                                      ),
                                      TextWidget(
                                        text: 'School',
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          TextWidget(
                                            text: 'Pickup Time : ',
                                            fontSize: 10.sp,
                                            color: tGray,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          TextWidget(
                                            text: ' 07:20 AM',
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          TextWidget(
                                            text: 'Drop Time : ',
                                            fontSize: 10.sp,
                                            color: tGray,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          TextWidget(
                                            text: '07:50 AM',
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Center(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 1.h, horizontal: 6.w),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: tLightGray),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          TextWidget(
                                            text: 'Estimated Time : ',
                                            fontSize: 10.sp,
                                            color: tGray,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          TextWidget(
                                            text: ' 09:00 AM',
                                            fontSize: 10.sp,
                                            color: tPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: isTab(context) ? 1.h : 2.h),
                            GestureDetector(
                              onTap: () {},
                              child: busDetailsbyId == null
                                  ? Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        height: 15.h,
                                        decoration: BoxDecoration(
                                          boxShadow: [tBoxShadow],
                                          color: tWhite,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 2.w, vertical: 1.h),
                                      decoration: BoxDecoration(
                                          color:
                                              tWhite,
                                          border: Border.all(
                                              color: Color.fromRGBO(
                                                  38, 97, 27, 0.1)),
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  TextWidget(
                                                      text: busDetailsbyId[
                                                              'vehicle_number']
                                                          .toString(),
                                                      color: tBlack,
                                                      fontSize: isTab(context)
                                                          ? 11.sp
                                                          : 13.sp,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                  SizedBox(
                                                    height: isTab(context)
                                                        ? 0.7.h
                                                        : 0.7.h,
                                                  ),
                                                  Row(
                                                    children: [
                                                      TextWidget(
                                                          text: 'Status: '.tr,
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 7.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                      STATUS_DRIVE_MODE == 1
                                                          ? TextWidget(
                                                              text: 'Picked Up'
                                                                  .tr,
                                                              color:
                                                                  tPrimaryColor,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 7.sp
                                                                      : 10.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600)
                                                          : TextWidget(
                                                              text:
                                                                  'parking'.tr,
                                                              color:
                                                                  tPrimaryColor,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 7.sp
                                                                      : 10.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ],
                                                  )
                                                ],
                                              ),
                                              Spacer(),
                                              GestureDetector(
                                                // onTap: () =>
                                                //     MapsLauncher.launchCoordinates(
                                                //         busDetailsbyId[
                                                //             'start_point_lat'],
                                                //         busDetailsbyId[
                                                //             'start_point_lng']),
                                                child: Image.asset(
                                                  Images.NAVIGATION_ICON,
                                                  scale: isTab(context)
                                                      ? 2.5
                                                      : 3.5,
                                                ),
                                              )
                                            ],
                                          ),
                                          Divider(thickness: 0.6, color: tGray),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    Images.SCHOOLBUS,
                                                    scale:
                                                        isTab(context) ? 2 : 3,
                                                  ),
                                                  SizedBox(
                                                    width: isTab(context)
                                                        ? 1.5.w
                                                        : 1.5.w,
                                                  ),
                                                  TextWidget(
                                                      text: 'route'.tr +
                                                          ' ${busDetailsbyId['route_no'].toString()}',
                                                      color: tBlack,
                                                      fontSize: isTab(context)
                                                          ? 8.sp
                                                          : 11.sp,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                ],
                                              ),
                                              Row(crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  TextWidget(
                                                      text: 'Next stop: '.tr,
                                                      color: tGray,
                                                      fontSize: isTab(context)
                                                          ? 7.sp
                                                          : 11.sp,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                  TextWidget(
                                                      text: 'Madhapur'.tr,
                                                      color: tPrimaryColor,
                                                      fontSize: isTab(context)
                                                          ? 7.sp
                                                          : 11.sp,
                                                      fontWeight:
                                                          FontWeight.w600)
                                                ],
                                              )
                                            ],
                                          ),
                                          SizedBox(
                                            height:
                                                isTab(context) ? 0.6.h : 0.6.h,
                                          ),
                                        ],
                                      ),
                                    ),
                            ),
                            SizedBox(height: isTab(context) ? 1.h : 1.h),
                            busDetailsbyId == null
                                ? Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      padding: EdgeInsets.all(8),
                                      height:
                                          MediaQuery.of(context).size.height,
                                      decoration: BoxDecoration(
                                        boxShadow: [tBoxShadow],
                                        color: tWhite,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                        color: tWhite,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [tBoxShadow]),
                                    child: routeDeatil == null
                                        ? resNok != 'NOK'
                                            ? Align(
                                                alignment: Alignment.center,
                                                child: Shimmer.fromColors(
                                                  baseColor: Colors.grey[300]!,
                                                  highlightColor:
                                                      Colors.grey[100]!,
                                                  child: Container(
                                                    padding: EdgeInsets.all(8),
                                                    height:
                                                        MediaQuery.of(context)
                                                            .size
                                                            .height,
                                                    decoration: BoxDecoration(
                                                      boxShadow: [tBoxShadow],
                                                      color: tWhite,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                  ),
                                                ))
                                            : Center(
                                                child: Lottie.asset(
                                                  Images.NO_DATA_LOTTIE,
                                                  height: 30.h
                                                ),
                                              )
                                        : ListView.builder(
                                            shrinkWrap: true,
                                            physics: BouncingScrollPhysics(),
                                            itemCount: routeDeatil.length,
                                            itemBuilder: (context, index) {
                                              var routeDetails =
                                                  routeDeatil[index];
                                              return Steper(
                                                routeDetails: routeDetails,
                                              );
                                            }),
                                   
                                  )
                          ],
                        ),
                      ),
                    ),
        ),
      ],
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
