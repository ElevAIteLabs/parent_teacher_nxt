import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:app_settings/app_settings.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
// import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../bottomNavigation.dart/bottomNavigation.dart';

class MarkAttendContainer extends StatefulWidget {
  const MarkAttendContainer({
    Key? key,
  }) : super(key: key);

  @override
  State<MarkAttendContainer> createState() => _MarkAttendContainerState();
}

class _MarkAttendContainerState extends State<MarkAttendContainer> {
  String latitude = '';
  String longitude = '';
  String error = '';

  var checkDetails;
  var resNOK;
  fetchCheck() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    var check =
        await UserAPI().checkApi(sharedPrefs.getString('authCode').toString());
    print(check);
    if (check != null && check['status'] == 'OK') {
      setState(() {
        checkDetails = check['detail'];
      });
    } else {
      setState(() {
        resNOK = check['status'];
      });
    }
  }

  void getLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        latitude = position.latitude.toString();
        longitude = position.longitude.toString();
      });
      print("latitude.toString()");
      print(latitude.toString());
      print(longitude.toString());
      checkDetails['login'] == false
          ? _showMyDialog(context, latitude, longitude)
          : _clockOutDialog(context, latitude, longitude);
    } catch (e) {
      print(e);
    }
  }

  var currentDate = DateTime.now();

  @override
  void initState() {
    fetchCheck();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (checkDetails == null) {
      return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          width: double.infinity,
          height: 10.h,
          decoration: BoxDecoration(
            boxShadow: [tBoxShadow],
            color: tWhite,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    } else {
      return Container(
          padding: EdgeInsets.symmetric(
              horizontal: isTab(context) ? 3.w : 3.w,
              vertical: isTab(context) ? 2.h : 1.h),
          decoration: BoxDecoration(
            // image: DecorationImage(
            //     image: AssetImage(Images.MARK_BG,
              
                
            //     ), fit: BoxFit.fill),
            color: tWhite,
            boxShadow: [tBoxShadow],
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text: "mark_attendance".tr,
                           color:   tBlack,
                      fontSize: isTab(context) ? 10.sp : 12.sp,
                      fontWeight: FontWeight.w700,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(
                      height: isTab(context) ? 0.5.h : 0.5.h,
                    ),
                    checkDetails['login'] == false
                        ? TextWidget(
                            text: Estu.dateFormate(currentDate).toString(),
                            fontSize: isTab(context) ? 7.sp : 9.sp,
                            color: tPrimaryColor,
                            fontWeight: FontWeight.w600,
                          )
                        : checkDetails['teacher_attenddence_day']
                                    ['checkout_date_time'] !=
                                null
                            ? Row(
                                children: [
                                  TextWidget(
                                    text: 'clocked_out'.tr,
                              fontSize: isTab(context) ? 8.sp : 10.sp,
                                    color: tYellow,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  TextWidget(
                                    text: " : ",
                             fontSize: isTab(context) ? 8.sp : 10.sp,
                                    color: tYellow,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  TextWidget(
                                    text: Estu.dateFormate(DateTime.parse(
                                                checkDetails[
                                                        'teacher_attenddence_day']
                                                    ['checkout_date_time']))
                                            .toString() +
                                        ' | ' +
                                        Estu.timeFormate(DateTime.parse(
                                                checkDetails[
                                                        'teacher_attenddence_day']
                                                    ['checkout_date_time']))
                                            .toString(),
                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                    color: tYellow,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  TextWidget(
                                    text: 'clock_in'.tr + ' : ',
                                    fontSize: isTab(context) ? 8.sp : 10.sp,
                                    color: tPrimaryColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  TextWidget(
                                    text: Estu.dateFormate(DateTime.parse(checkDetails[
                                                    'teacher_attenddence_day'][
                                                'teacher_present_date_and_time']))
                                            .toString() +
                                        ' | ' +
                                        Estu.timeFormate(DateTime.parse(checkDetails[
                                                    'teacher_attenddence_day'][
                                                'teacher_present_date_and_time']))
                                            .toString(),
                                    fontSize: isTab(context) ? 8.sp : 10.sp,
                                    color: tPrimaryColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                  ],
                ),
              ),
              checkDetails['login'] == false
                  ? Button(
                      bottonText: "present".tr,
                      borderSide: BorderSide(color: tPrimaryColor),
                      onTap: (startLoading, stopLoading, btnState) async {
                        startLoading();
                        try {
                          bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
                          if (!serviceEnabled) {
                            stopLoading();
                            showError('Please turn on GPS/Location from device settings.');
                            await Geolocator.openLocationSettings();
                            return;
                          }
                          LocationPermission permission = await Geolocator.checkPermission();
                          if (permission == LocationPermission.deniedForever) {
                            stopLoading();
                            showError('Location permission permanently denied. Please enable in app settings.');
                            await Geolocator.openAppSettings();
                            return;
                          }
                          if (permission == LocationPermission.denied) {
                            permission = await Geolocator.requestPermission();
                            if (permission == LocationPermission.denied ||
                                permission == LocationPermission.deniedForever) {
                              stopLoading();
                              showError('Location permission denied.');
                              return;
                            }
                          }
                          Position position = await Geolocator.getCurrentPosition(
                            desiredAccuracy: LocationAccuracy.high,
                          );
                          setState(() {
                            latitude = position.latitude.toString();
                            longitude = position.longitude.toString();
                          });
                          stopLoading();
                          _showMyDialog(context, latitude, longitude);
                        } catch (e) {
                          stopLoading();
                          showError('Error getting location: $e');
                        }
                      },
                      color: tPrimaryColor,
                      textcolor: tWhite,
                      fontWeight: FontWeight.w500,
                      height: 6.h,
                      width: 30.w,
                    )
                  : checkDetails['teacher_attenddence_day']
                              ['checkout_date_time'] !=
                          null
                      ? Container()
                      : Button(
                          bottonText: "clock_out".tr,
                          borderSide: BorderSide(color: tPrimaryColor),
                          onTap: (startLoading, stopLoading, btnState) async {
                            startLoading();
                            try {
                              bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
                              if (!serviceEnabled) {
                                stopLoading();
                                showError('Location services are disabled. Please enable in settings.');
                                await Geolocator.openAppSettings();
                                return;
                              }
                              LocationPermission permission = await Geolocator.checkPermission();
                              if (permission == LocationPermission.deniedForever) {
                                stopLoading();
                                showError('Location permission permanently denied.');
                                await Geolocator.openAppSettings();
                                return;
                              }
                              if (permission == LocationPermission.denied) {
                                permission = await Geolocator.requestPermission();
                                if (permission == LocationPermission.denied ||
                                    permission == LocationPermission.deniedForever) {
                                  stopLoading();
                                  showError('Location permission denied.');
                                  return;
                                }
                              }
                              Position position = await Geolocator.getCurrentPosition(
                                desiredAccuracy: LocationAccuracy.high,
                              );
                              setState(() {
                                latitude = position.latitude.toString();
                                longitude = position.longitude.toString();
                              });
                              stopLoading();
                              _clockOutDialog(context, latitude, longitude);
                            } catch (e) {
                              stopLoading();
                              showError('Error getting location: $e');
                            }
                          },
                          color: tPrimaryColor,
                          textcolor: tWhite,
                          fontWeight: FontWeight.w600,
                          height: 6.h,
                          width: 30.w,
                        ),
            ],
          ));
    }
  }

  void showError(String errorMessage) {
    error = errorMessage;
    setState(() {});
    Estu.createAlert(context, "error", error);
  }

  void openLocationSettings() {
    // Android: Use Intent package to open location settings
  }

  void openAppSettings() {
    // Android: Use Intent package to open app settings
  }
}

Future<void> _clockOutDialog(BuildContext context, lat, lng) async {
  var currentDate = DateTime.now();

  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      // ignore: unnecessary_null_comparison
      if (currentDate == null) {
        // Handle the case where currentDate is null
        // You might want to show an error message or take appropriate action
        return Container(
          // Return a simple Container or any widget to handle the null case
          child: TextWidget(
            text: 'Error: currentDate is null',
            fontSize: 12.sp,
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            // width: MediaQuery.of(context).size.width * 0.8,
            child: AlertDialog(
              backgroundColor: tWhite,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    text: " ".tr,
                    fontSize: isTab(context) ? 12.sp : 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                  ),
                ],
              ),
              content: Center(
                child: TextWidget(
                  text:
                      '${Estu.dateFormate(currentDate) ?? ''} | ${Estu.timeFormate(currentDate) ?? ''}',
                  fontSize: isTab(context) ? 10.sp : 12.sp,
                  color: tBlack,
                  fontWeight: FontWeight.w500,
                ),
              ),
              actions: <Widget>[
                Center(
                  child: Button(
                    bottonText: "clock_out".tr,
                    borderSide: BorderSide(
                      color: tPrimaryColor,
                    ),
                    onTap: (startLoading, stopLoading, btnState) async {
                      startLoading();

                      try {
                        var res = await HomeScreenAPI().clockOutAttendenceAPi(
                            context, lat.toString(), lng.toString());

                        if (res != null &&
                            res['status'] != null &&
                            res['status'] == 'OK') {
                          Estu.forceNavigateTo(
                              dialogContext,
                              BottomNavigation(
                                tabIndexId: 0,
                              ));
                        } else {
                          stopLoading();
                          Estu.createAlert(dialogContext, 'Oops',
                              res?['error']?.toString() ?? 'An error occurred');
                        }
                      } catch (e) {
                        stopLoading();
                        Estu.createAlert(
                            dialogContext, 'Oops', 'An error occurred: $e');
                      }

                      stopLoading();
                    },
                    color: tPrimaryColor,
                    textcolor: tWhite,
                    fontWeight: FontWeight.w500,
                    height: isTab(context) ? 6.h : 6.h,
                    width: isTab(context) ? 50.w : 50.w,
                  ),
                ),
                SizedBox(
                  height: isTab(context) ? 2.h : 2.h,
                )
              ],
            ),
          ),
        ],
      );
    },
  );
}

Future<void> _showMyDialog(BuildContext context, lat, lng) async {
  var currentDate = DateTime.now();

  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      // ignore: unnecessary_null_comparison
      if (currentDate == null) {
        return Center(
            child: TextWidget(
          text: 'Error: currentDate is null',
          fontSize: 12.sp,
        ));
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AlertDialog(
            backgroundColor: tWhite,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget(
                  text: "mark_attendance".tr,
                  fontSize: isTab(context) ? 12.sp : 15.sp,
                  fontWeight: FontWeight.w600,
                ),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                  },
                ),
              ],
            ),
            content: Column(
              children: [
                Center(
                  child: TextWidget(
                    text:
                        '${Estu.dateFormate(currentDate) ?? ''} | ${Estu.timeFormate(currentDate) ?? ''}',
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    color: tPrimaryColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            actions: <Widget>[
              Center(
                child: Button(
                  bottonText: "present".tr,
                  borderSide: BorderSide(
                    color: tPrimaryColor,
                  ),
                  onTap: (startLoading, stopLoading, btnState) async {
                    startLoading();

                    var res = await HomeScreenAPI().markAttendenceAPi(
                        context, lat.toString(), lng.toString());
                    print(res);

                    if (res != null &&
                        res['status'] != null &&
                        res['status'] == 'OK') {
                      Estu.forceNavigateTo(
                          dialogContext,
                          BottomNavigation(
                            tabIndexId: 0,
                          ));
                    } else {
                      stopLoading();
                      Estu.createAlert(dialogContext, 'Oops',
                          res?['error']?.toString() ?? 'An error occurred');
                    }

                    stopLoading();
                  },
                  color: tPrimaryColor,
                  textcolor: tWhite,
                  fontWeight: FontWeight.w500,
                  height: isTab(context) ? 6.h : 6.h,
                  width: isTab(context) ? 50.w : 50.w,
                ),
              ),
              SizedBox(
                height: isTab(context) ? 2.h : 2.h,
              )
            ],
          ),
        ],
      );
    },
  );
}
