import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';

import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:NXT_School_managment_teacher_parent/views/otpPage/otpPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../api_services/userApi.dart';
import '../../constants/constants.dart';
import 'package:sizer/sizer.dart';

import '../../responsive.dart';

class LoginPage extends StatefulWidget {
  LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernumbercontroller = TextEditingController();

  final _formKey = new GlobalKey<FormState>();

  late String username;

  bool hasError = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            // color: tWhite.withOpacity(0.9),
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
                scale: isTab(context) ? 3.5 : 4,
              ),
            ),
          ),
          body: Form(
            key: _formKey,
            child: Container(
              decoration: BoxDecoration(
                  color: tWhite,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [tBoxShadow]),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome, Parent!",
                          style: GoogleFonts.amaranth(
                            color: tPrimaryColor,
                            fontSize: isTab(context) ? 20.sp : 24.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          "Your child's journey starts here.".tr,
                          style: GoogleFonts.wixMadeforDisplay(
                            color: tGray,
                            fontSize: isTab(context) ? 12.sp : 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        // TextWidget(
                        //     text: "Your child's journey starts here.".tr,
                        //     color: tBlack,
                        //     fontSize: isTab(context) ? 12.sp : 12.sp,
                        //     fontWeight: FontWeight.w700),
                        SizedBox(
                          height: 2.h,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 2.5.h,
                            ),
                            TextWidget(
                                text: "enter_mobile_number".tr,
                                color: tBlack,
                                fontSize: isTab(context) ? 12.sp : 14.sp,
                                fontWeight: FontWeight.w600),
                            SizedBox(height: isTab(context) ? 1.h :1.h),
                            Container(
                              // decoration: BoxDecoration(
                              //     // color: tWhite,
                              //     borderRadius: BorderRadius.circular(10),
                              //     boxShadow: [tBoxShadow]),
                              child: TextFormField(
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "mobile_number_cant_be_empty".tr;
                                  } else if (value.length != 10 &&
                                      value.length < 10) {
                                    return 'mobile_number_must_be_10_digits'.tr;
                                  } else {
                                    return null;
                                  }
                                },
                                controller: _usernumbercontroller,
                                keyboardType: TextInputType.number,
                                style: TextStyle(
                                    fontSize: isTab(context) ? 12.sp : 14.sp),
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.allow(RegExp(
                                    "[0-9]",
                                  )),
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                decoration: InputDecoration(
                                  hintText: 'Enter Mobile Number',
                                  prefixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(left: 13),
                                        child: Image.asset(
                                          Images.FLAG,
                                          scale: isTab(context) ? 3 : 4.2,
                                        ),
                                      ),
                                      SizedBox(
                                        width: isTab(context) ? 2.w : 2.w,
                                      ),
                                      Image.asset(
                                        Images.VERTICLE,
                                        height: isTab(context) ? 30 : 30,
                                        width: isTab(context) ? 5 : 5,
                                        color: tlightGray,
                                      ),
                                      SizedBox(
                                        width: isTab(context) ? 2.w : 2.w,
                                      ),
                                    ],
                                  ),
                                  hintStyle: TextStyle(
                                      fontSize: isTab(context) ? 8.sp : 11.sp,
                                      color: tGray,
                                      fontFamily: 'WixMadefor',
                                      fontWeight: FontWeight.w500),
                                  fillColor: tWhite,
                                  filled: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(15.0),
                                    ),
                                  ),
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 15),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: tPrimaryColor,
                                      width:
                                          1.0, // Set the width of the border when focused
                                    ),
                                    borderRadius: BorderRadius.circular(
                                        15.0), // Set the border radius if needed
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: tPrimaryColor, width: 1.0),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 6.0.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextWidget(
                                text:
                                    "your_number_is_safe_with_us_we_dont_use_your_number"
                                        .tr
                                        .tr,
                                color: tGray,
                                fontWeight: FontWeight.w500,
                                fontSize: isTab(context) ? 7.sp : 9.sp),
                          ],
                        ),
                        SizedBox(
                          height: isTab(context) ? 0.5.h : 0.5.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextWidget(
                                text: "for_any_unsolicited_communication".tr.tr,
                                color: tGray,
                                fontWeight: FontWeight.w500,
                                fontSize: isTab(context) ? 7.sp : 9.sp),
                          ],
                        ),
                        SizedBox(
                          height: isTab(context) ? 4.h : 4.h,
                        ),
                        Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 0 : 0),
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: isTab(context) ? 15 : 25),
                              child: Button(
                                  height: 6.5.h,
                                  // height:  "20",
                                  width: isTab(context) ? 100.w : 60.w,
                                  borderSide: BorderSide(
                                    color: tPrimaryColor,
                                  ),
                                  color: tPrimaryColor,
                                  textcolor: tWhite,
                                  bottonText: 'get_otp'.tr,
                                  onTap: (startLoading, stopLoading,
                                      btnState) async {
                                    startLoading();
                                    if (_formKey.currentState!.validate()) {
                                      var res = await UserAPI().sendOtp(
                                          context, _usernumbercontroller.text);
                                      if (res != null &&
                                          res['status'] == 'OK') {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content: Text('OTP sent succesfully'),
                                        ));
                                        Estu.navigateTo(
                                            context,
                                            OtpPage(
                                                mobileNum:
                                                    _usernumbercontroller.text,
                                                sessionId:
                                                    res['details'].toString()));
                                      } else {
                                        Estu.createAlert(context, 'Oops',
                                            res['error'].toString());
                                      }
                                    }
                                    stopLoading();
                                  }),
                         
                         
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Proudly crafted with ".tr.tr,
                          style: GoogleFonts.redHatDisplay(
                              color: tPrimaryGray,
                              fontWeight: FontWeight.w600,
                              fontSize: isTab(context) ? 7.sp : 9.sp),
                        ),
                        Image.asset(
                          'assets/icons/like_icon.png',
                          scale: 4,
                        ),
                        Text(
                          " in Hyderabad, India".tr.tr,
                          style: GoogleFonts.redHatDisplay(
                              color: tPrimaryGray,
                              fontWeight: FontWeight.w600,
                              fontSize: isTab(context) ? 7.sp : 9.sp),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
