//Suyog
// import 'package:argon_buttons_flutter/argon_buttons_flutter.dart';
import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';

import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../api_services/userApi.dart';
import '../../constants/constants.dart';
import 'package:sizer/sizer.dart';
import 'package:device_info_plus/device_info_plus.dart';
import '../../responsive.dart';
import '../choose_student_card/choose_studentcard.dart';

class OtpPage extends StatefulWidget {
  OtpPage({Key? key, this.mobileNum, this.sessionId}) : super(key: key);
  final mobileNum;
  final sessionId;
  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController _otpCodeController = TextEditingController();

  final _formKey = new GlobalKey<FormState>();
  int secondsRemaining = 30;
  bool enableResend = false;
  late Timer timer;
  late String username;
  @override
  void initState() {
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (secondsRemaining != 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        setState(() {
          enableResend = true;
        });
      }
    });
    super.initState();
  }

  void _resendCode() {
    //other code here
    setState(() {
      secondsRemaining = 30;
      enableResend = false;
    });
  }

  bool hasError = false;
  void displayDialog(context, title, text) => showDialog(
        context: context,
        builder: (context) => AlertDialog(
            backgroundColor: tWhite, title: Text(title), content: Text(text)),
      );
  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: tWhite ,
            // image: DecorationImage(
            //   image: AssetImage(
            //       'assets/images/splashScreen.png'), // Replace with your background image path
            //   fit: BoxFit.cover, // You can adjust the fit as needed
            // ),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            scrolledUnderElevation: 0.0,
            backgroundColor: Colors.transparent,
            elevation: 0,
            leadingWidth: 80,
            leading: GestureDetector(
              onTap: () {
                Estu.navigateBack(context);
              },
              child: Image.asset(
                Images.BACK_ICON,
                scale: 4.5,
              ),
            ),
          ),
          body: Container(
            margin: EdgeInsets.only(top: 20),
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
                          // crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: isTab(context) ? 0.5.h : 0.5.h,
                                ),
                                Text(
                                  "OTP Verification",
                                  style: GoogleFonts.amaranth(
                                    color: tPrimaryColor,
                                    fontSize: isTab(context) ? 20.sp : 24.sp,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                TextWidget(
                                    text:
                                        "Enter the OTP sent to your mobile".tr,
                                    color: tGray,
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                                TextWidget(
                                    text: '+91' + widget.mobileNum,
                                    color: tPrimaryGray,
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    fontWeight: FontWeight.w600),
                                SizedBox(height: isTab(context) ? 2.h : 10.h),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isTab(context) ? 15.w : 23,
                                  ),
                                  child: PinCodeTextField(
                                    inputFormatters: <TextInputFormatter>[
                                      FilteringTextInputFormatter.allow(
                                          RegExp("[0-9]")),
                                      LengthLimitingTextInputFormatter(4),
                                    ],
                                    //backgroundColor: Colors.white,
                                    appContext: context,
                                    pastedTextStyle: TextStyle(
                                      color: tBlack,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textStyle: TextStyle(
                                        fontSize:
                                            isTab(context) ? 12.sp : 15.sp),
                                    length: 4,
                                    obscureText: false,
                                    obscuringCharacter: '*',

                                    blinkWhenObscuring: true,
                                    animationType: AnimationType.fade,
                                    validator: (v) {
                                      if (v!.length < 4 || v.length == 0) {
                                        return "otp_length_did_not_match".tr;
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
                                      fieldHeight: isTab(context) ? 10.w : 14.w,
                                      fieldWidth: isTab(context) ? 10.w : 14.w,
                                      activeFillColor: hasError
                                          ? Colors.white
                                          : Color.fromRGBO(38, 97, 27, 0.1),
                                    ),
                                    cursorColor: Colors.black,
                                    animationDuration:
                                        Duration(milliseconds: 300),
                                    enableActiveFill: true,
                                    //errorAnimationController: errorController,
                                    controller: _otpCodeController,
                                    keyboardType: TextInputType.number,
                                    // boxShadows: [tBoxShadow],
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
                                SizedBox(height: isTab(context) ? 3.h : 3.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    TextWidget(
                                        text: "didnt_receive_the_code".tr,
                                        color: tBlack,
                                        fontWeight: FontWeight.w600,
                                        fontSize:
                                            isTab(context) ? 7.sp : 10.sp),
                                    Container(
                                      child: InkWell(
                                        onTap: enableResend
                                            ? () async {
                                                username = widget.mobileNum;
                                                print(username);
                                                var res = await UserAPI()
                                                    .sendOtp(context,
                                                        widget.mobileNum);
                                                log(res.toString());

                                                _resendCode();
                                              }
                                            : null,
                                        child: enableResend
                                            ? Container(
                                                // padding: EdgeInsets.symmetric(
                                                //     horizontal: 0, vertical: 2),
                                                // decoration: BoxDecoration(
                                                //     // color: tGreen2,
                                                //     borderRadius:
                                                //         BorderRadius.circular(
                                                //             4)),
                                                child: TextWidget(
                                                    text: 'resend'.tr,
                                                    textAlign: TextAlign.center,
                                                    fontWeight: FontWeight.w600,
                                                    color: tPrimaryColor,
                                                    fontSize: isTab(context)
                                                        ? 7.sp
                                                        : 9.sp),
                                              )
                                            : TextWidget(
                                                text:
                                                    'Resend ($secondsRemaining s)'
                                                        .tr,
                                                fontWeight: FontWeight.w600,
                                                color: tPrimaryColor,
                                                fontSize: isTab(context)
                                                    ? 7.sp
                                                    : 11.sp,
                                                textAlign: TextAlign.center,
                                              ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: isTab(context) ? 2.h : 4.h),
                                Center(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: isTab(context) ? 0 : 0),
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: isTab(context) ? 15 : 25),
                                      // height: isTab(context) ? 70 : 50,
                                      // width: isTab(context) ? 100.w : 100.w,
                                      child: Button(
                                          height: 6.5.h,
                                          // height:  "20",
                                          width: isTab(context) ? 100.w : 60.w,
                                          borderSide: BorderSide(
                                            color: tPrimaryColor,
                                          ),
                                          color: tPrimaryColor,
                                          textcolor: tWhite,
                                          bottonText: 'Verify OTP'.tr,
                                          onTap: (startLoading, stopLoading,
                                              btnState) async {
                                            startLoading();
                                            SharedPreferences
                                                sharedPreferences =
                                                await SharedPreferences
                                                    .getInstance();

                                            FirebaseMessaging
                                                _firebaseMessaging =
                                                FirebaseMessaging.instance;
                                            _firebaseMessaging
                                                .getToken()
                                                .then((token) async {
                                              DeviceInfoPlugin deviceInfo =
                                                  DeviceInfoPlugin();
                                              String deviceType = '';

                                              if (Platform.isAndroid) {
                                                AndroidDeviceInfo androidInfo =
                                                    await deviceInfo
                                                        .androidInfo;
                                                deviceType = 'Android';
                                              } else if (Platform.isIOS) {
                                                IosDeviceInfo iosInfo =
                                                    await deviceInfo.iosInfo;
                                                deviceType = 'iOS';
                                              }
                                              print(
                                                  'deviceType>>>>>>>>>>>>>>>>>>$deviceType');
                                              if (_formKey.currentState!
                                                  .validate()) {
                                                startLoading();
                                                var otpCode =
                                                    _otpCodeController.text;
                                                print(otpCode);
                                                startLoading();
                                                var res =
                                                    await UserAPI().verifyOtp(
                                                  context,
                                                  widget.mobileNum,
                                                  //widget.sessionId,
                                                  otpCode,
                                                  token!,
                                                  deviceType,
                                                );

                                                if (res['status'] == 'OK') {
                                                  sharedPreferences.setString(
                                                      "authCode",
                                                      res['auth_code']);
                                                  sharedPreferences.setString(
                                                      "user_role", "parent");
                                                  var check = await UserAPI()
                                                      .checkApi(
                                                          res['auth_code']);
                                                  print('checkkkk');
                                                  print(check);
                                                  if (check != null &&
                                                      check['status'] == 'OK') {
                                                    sharedPreferences.setString(
                                                        "contact_no",
                                                        check['detail']
                                                                ['contact_no']
                                                            .toString());
                                                    sharedPreferences.setString(
                                                        "userId",
                                                        check['detail']['id']
                                                            .toString());
                                                    sharedPreferences.setString(
                                                        "username",
                                                        check['detail']
                                                                ['username']
                                                            .toString());
                                                    sharedPreferences.setString(
                                                        'userRole',
                                                        check['detail']
                                                            ['user_role']);

                                                    Estu.forceNavigateTo(
                                                        context, StudentCard());
                                                  } else {
                                                    stopLoading();
                                                    displayDialog(
                                                      context,
                                                      'oops'.tr,
                                                      'user_not_found'.tr,
                                                    );
                                                  }
                                                } else {
                                                  stopLoading();
                                                  displayDialog(
                                                    context,
                                                    'Oops!',
                                                    res['error'],
                                                  );
                                                }
                                                //
                                              } else {
                                                stopLoading();
                                              }
                                            });
                                          }),
                                   
                                   
                                    ),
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
                                              fontSize:
                                                  isTab(context) ? 6.sp : 9.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: ' Terms & Condition ',
                                            style: TextStyle(
                                              color: tblue,
                                              fontWeight: FontWeight.w500,
                                              fontSize:
                                                  isTab(context) ? 6.sp : 8.sp,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "and",
                                            style: TextStyle(
                                              color: tGray,
                                              fontSize:
                                                  isTab(context) ? 6.sp : 8.sp,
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
                                SizedBox(height: isTab(context) ? 13.h : 12.h),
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
      ],
    );
  }
}
