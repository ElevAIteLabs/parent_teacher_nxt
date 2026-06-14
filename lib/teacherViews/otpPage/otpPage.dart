// ignore_for_file: unused_field

import 'dart:developer';
import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/snackBar.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/logiPage/loginPage.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_icon_button/loading_icon_button.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../globalWidgets/text_widget.dart';
import '../../responsive.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';

class OtpPage extends StatefulWidget {
  OtpPage({Key? key, this.sessionId, this.mobileNum}) : super(key: key);
  final sessionId;
  final mobileNum;
  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController _otpCodeController = TextEditingController();

  final _formKey = new GlobalKey<FormState>();

  late String username;

  bool hasError = false;
  bool isResendOtp = false;
  // String sessionId = '';
  @override
  void initState() {
    super.initState();
    // sessionId = widget.sessionId ?? '';
    // log("sessionId >> $sessionId");
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: tWhite,
            image: DecorationImage(
              image: AssetImage(
                  'assets/images/splashScreen.png'), // Replace with your background image path
              fit: BoxFit.cover, // You can adjust the fit as needed
            ),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            scrolledUnderElevation: 0.0,
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: GestureDetector(
              onTap: () {
                Estu.navigateBack(context);
              },
              child: Image.asset(
                Images.BACK_ICON,
                scale: 4,
              ),
            ),
          ),
          body: WillPopScope(
            onWillPop: () {
              return Estu.forceNavigateTo(context, LoginScreen());
            },
            child: Container(
              decoration: BoxDecoration(
                  color: tWhite,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [tBoxShadow]),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            // mainAxisAlignment: MainAxisAlignment.start,
                            // crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "OTP Verification",
                                    style: GoogleFonts.amaranth(
                                      color: tPrimaryColor,
                                      fontSize: isTab(context) ? 20.sp : 24.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  TextWidget(
                                      text: "Enter the OTP sent to your mobile"
                                          .tr,
                                      color: tBlack,
                                      fontSize: isTab(context) ? 12.sp : 12.sp,
                                      fontWeight: FontWeight.w700),
                                  TextWidget(
                                      text: '+91' + widget.mobileNum,
                                      color: tPrimaryGray,
                                      fontSize: isTab(context) ? 12.sp : 12.sp,
                                      fontWeight: FontWeight.w600),
                                  SizedBox(height: isTab(context) ? 2.h : 6.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 23,
                                    ),
                                    child: PinCodeTextField(
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                            RegExp("[0-9]")),
                                        LengthLimitingTextInputFormatter(4),
                                      ],
                                      appContext: context,
                                      pastedTextStyle: TextStyle(
                                        color: tBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      length: 4,
                                      obscureText: false,
                                      obscuringCharacter: '*',
                                      blinkWhenObscuring: true,
                                      animationType: AnimationType.fade,
                                      validator: (v) {
                                        if (v!.length < 4 || v.length == 0) {
                                          return "OTP length did not match";
                                        } else {
                                          return null;
                                        }
                                      },
                                      pinTheme: PinTheme(
                                        borderWidth: 0,
                                        shape: PinCodeFieldShape.box,
                                        activeColor: Colors
                                            .transparent, // No border color for active field
                                        selectedColor: Colors
                                            .transparent, // No border color for selected field
                                        inactiveColor: Colors
                                            .transparent, // No border color for inactive field
                                        selectedFillColor:
                                            Color.fromRGBO(38, 97, 27, 0.1),
                                        inactiveFillColor:
                                            Color.fromRGBO(38, 97, 27, 0.1),
                                        borderRadius: BorderRadius.circular(12),
                                        fieldHeight:
                                            isTab(context) ? 10.w : 15.w,
                                        fieldWidth:
                                            isTab(context) ? 10.w : 14.w,
                                        activeFillColor: hasError
                                            ? Colors.white
                                            : Color.fromRGBO(38, 97, 27, 0.1),
                                      ),
                                      cursorColor: Colors.black,
                                      animationDuration:
                                          Duration(milliseconds: 300),
                                      enableActiveFill: true,
                                      controller: _otpCodeController,
                                      keyboardType: TextInputType.number,
                                      boxShadows: [tBoxShadow],
                                      onCompleted: (v) {
                                        print("Completed");
                                      },
                                      onTap: () {
                                        print("Pressed");
                                      },
                                      onChanged: (value) {
                                        print(value);
                                        // setState(() {
                                        //   currentText = value;
                                        // });
                                      },
                                      beforeTextPaste: (text) {
                                        print("Allowing to paste $text");

                                        return true;
                                      },
                                    ),
                                  ),
                                  SizedBox(height: isTab(context) ? 3.h : 6.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Don't receive the code?",
                                        style: TextStyle(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 8.sp : 12),
                                      ),
                                      // Text(
                                      //   'Resend',
                                      //   style: TextStyle(
                                      //       color: tPrimaryColor,
                                      //       fontSize: isTab(context) ? 8.sp : 12),
                                      // ),
                                      SizedBox(
                                        width: isTab(context) ? 3 : 3,
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: tSecondaryColor,
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                        child: ArgonTimerButton(
                                          initialTimer: 30,
                                          height: isTab(context) ? 50 : 25,
                                          width: isTab(context) ? (70) : 100,
                                          borderRadius: isTab(context) ? 90 : 4,
                                          color: tPrimaryColor,
                                          child: !isResendOtp
                                              ? Text(
                                                  'RESEND OTP',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: isTab(context)
                                                          ? (8)
                                                          : (12)),
                                                )
                                              : SpinKitThreeBounce(
                                                  color: tWhite,
                                                  size: 30.0,
                                                ),
                                          loader: (timeLeft) {
                                            return Text(
                                              "$timeLeft",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: isTab(context)
                                                      ? 14.sp
                                                      : 12.sp,
                                                  fontWeight: FontWeight.w700),
                                            );
                                          },
                                          onTap: (startTimer, btnState) async {
                                            if (btnState ==
                                                ArgonButtonState.idle) {
                                              Map<String, String> param = {
                                                'contact_no': widget.mobileNum,
                                              };
                                              setState(() {
                                                isResendOtp = true;
                                              });
                                              print(param);
                                              var res = await UserAPI()
                                                  .sendOtp(context, param);
                                              print(res);
                                              if (res != null &&
                                                  res['status'] == 'OK') {
                                                setState(() {
                                                  isResendOtp = false;
                                                  // sessionId = res['details']['Details'];
                                                  // log("sessionId >> $sessionId");
                                                });
                                                GlobalSnackBar.showSnackBar(
                                                    context,
                                                    'OTP sent successfully');
                                                startTimer(30);
                                                SharedPreferences
                                                    sharedPreferences =
                                                    await SharedPreferences
                                                        .getInstance();
                                                sharedPreferences.setString(
                                                    "sessionId",
                                                    res['details']['Details']);
                                                print(sharedPreferences
                                                    .getString('sessionId'));
                                              } else {
                                                setState(() {
                                                  isResendOtp = false;
                                                });
                                                GlobalSnackBar.showSnackBar(
                                                    context,
                                                    res['error'].toString());
                                              }
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: isTab(context) ? 2.h : 7.h),
                                  Center(
                                    child: Button(
                                      onTap: (startLoading, stopLoading,
                                          btnState) async {
                                        startLoading();
                                        SharedPreferences sharedPreferences =
                                            await SharedPreferences
                                                .getInstance();
                                        // FirebaseMessaging _firebaseMessaging =
                                        //     FirebaseMessaging.instance;
                                        // _firebaseMessaging.getToken().then((token) async {

                                        FirebaseMessaging firebaseMessaging =
                                            FirebaseMessaging.instance;
                                        DeviceInfoPlugin deviceInfo =
                                            DeviceInfoPlugin();
                                        String deviceType = '';

                                        if (Platform.isAndroid) {
                                          AndroidDeviceInfo androidInfo =
                                              await deviceInfo.androidInfo;
                                          deviceType = 'Android';
                                        } else if (Platform.isIOS) {
                                          IosDeviceInfo iosInfo =
                                              await deviceInfo.iosInfo;
                                          deviceType = 'iOS';
                                        }
                                        print(
                                            'deviceType>>>>>>>>>>>>>>>>>>$deviceType');
                                        if (_formKey.currentState!.validate()) {
                                          var otpCode = _otpCodeController.text;
                                          print(otpCode);
                                          startLoading();
                                          firebaseMessaging
                                              .getToken()
                                              .then((value) async {
                                            var res = await UserAPI().verifyOtp(
                                                context,
                                                widget.mobileNum,
                                                otpCode,
                                                value.toString(),
                                                deviceType);
                                            print(res);

                                            if (res['status'] == 'OK') {
                                              var check = await UserAPI()
                                                  .checkApi(res['auth_code']);

                                              sharedPreferences.setString(
                                                  "authCode", res['auth_code']);
                                              sharedPreferences.setString(
                                                  "user_role", "teacher");
                                              log('checkkkk' +
                                                  check.toString());
                                              if (check != null &&
                                                  check['status'] == 'OK') {
                                                GlobalSnackBar.showSnackBar(
                                                    context,
                                                    'Logged in successfully');
                                                Estu.forceNavigateTo(
                                                    context,
                                                    BottomNavigation(
                                                      tabIndexId: 0,
                                                    ));
                                                stopLoading();
                                              } else {
                                                print("error");
                                                Estu.createAlert(context,
                                                    "Error", res["error"]);
                                                stopLoading();
                                              }
                                            } else {
                                              print("error11");
                                              Estu.createAlert(context, "Error",
                                                  res["error"]);
                                              stopLoading();
                                            }
                                          });
                                          //
                                        } else {
                                          print("error22");

                                          stopLoading();
                                        }
                                        // }
                                        // );
                                      },
                                      height: 6.5.h,
                                      // height:  "20",
                                      width: isTab(context) ? 100.w : 60.w,
                                      borderSide: BorderSide(
                                        color: tPrimaryColor,
                                      ),
                                      color: tPrimaryColor,
                                      textcolor: tWhite,
                                      bottonText: 'Verify OTP'.tr,
                                    ),
                                  ),
                                  SizedBox(
                                    height: isTab(context) ? 4.h : 4.h,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Estu().launchTCURL(context);
                                    },
                                    child: Center(
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "By login you agree to our",
                                              style: TextStyle(
                                                color: tGray,
                                                fontSize: isTab(context)
                                                    ? 6.sp
                                                    : 9.sp,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' Terms & Condition ',
                                              style: TextStyle(
                                                color: tblue,
                                                fontWeight: FontWeight.w500,
                                                fontSize: isTab(context)
                                                    ? 6.sp
                                                    : 8.sp,
                                              ),
                                            ),
                                            TextSpan(
                                              text: "and",
                                              style: TextStyle(
                                                color: tGray,
                                                fontSize: isTab(context)
                                                    ? 6.sp
                                                    : 8.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Estu().launchPrivacyURL(context);
                                    },
                                    child: Center(
                                      child: Text(
                                        "Privacy Policy",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: tblue,
                                            fontSize:
                                                isTab(context) ? 7.sp : 8.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: isTab(context) ? 2.h : 12.h),
                                  TextWidget(
                                      text: "Stay Involved, ".tr,
                                      color: tGray.withOpacity(0.5),
                                      fontWeight: FontWeight.w900,
                                      fontSize: isTab(context) ? 15.sp : 25.sp),
                                  TextWidget(
                                      text: "Stay Empowered !".tr,
                                      color: tGray.withOpacity(0.5),
                                      fontWeight: FontWeight.w900,
                                      fontSize: isTab(context) ? 15.sp : 25.sp),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextWidget(
                          text: "Proudly crafted with ".tr,
                          color: tPrimaryGray,
                          fontWeight: FontWeight.w600,
                          fontSize: isTab(context) ? 7.sp : 9.sp),
                      Image.asset(
                        'assets/icons/like_icon.png',
                        scale: 4,
                      ),
                      Text(
                        " in Hyderabad, India".tr,
                        style: TextStyle(
                            color: tPrimaryGray,
                            fontWeight: FontWeight.w600,
                            fontSize: isTab(context) ? 7.sp : 9.sp),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 1.5.h,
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
