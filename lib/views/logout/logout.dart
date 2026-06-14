// ignore_for_file: use_build_context_synchronously

import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:NXT_School_managment_teacher_parent/apptypeScreen.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/userApi.dart';
import '../../globalWidgets/button.dart';

class Logout extends StatefulWidget {
  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  SizedBox(height: 5.h),
                  Center(
                    child: TextWidget(
                        text: 'logout'.tr,
                        color: tBlack,
                        fontSize: isTab(context) ? 14.sp : 14.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: 2.5.h,
                  ),
                  Center(
                    child: TextWidget(
                        text: 'do_you_want_to_log_out'.tr,
                        color: tBlack,
                        fontSize: isTab(context) ? 9.sp : 11.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 1.5.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          // width: 40.w,
                          // height: 7.h,
                          child: Button(
                              height: isTab(context) ? 6.h : 5.h,
                              borderRadius: 6.0,
                              borderSide: BorderSide(
                                color: tPrimaryColor,
                              ),
                              color: tWhite,
                              textcolor: tPrimaryColor,
                              bottonText: 'Yes',
                              onTap:
                                  (startLoading, stopLoading, btnState) async {
                                startLoading();
                                SharedPreferences sharedPreferences =
                                    await SharedPreferences.getInstance();
                                SharedPreferences pref =
                                    await SharedPreferences.getInstance();
                                var authCode;
                                setState(() {
                                  authCode =
                                      sharedPreferences.getString('authCode');
                                });
                                var res = await UserAPI().getlogout(context);
                                print(res);
                                if (res != null && res['status'] == 'OK') {
                                  stopLoading();
                                  await sharedPreferences.clear();
                                  await pref.clear();
                                  sharedPreferences.remove(authCode);
                                  Estu.forceNavigateTo(context, AppTypeScreen());
                                  stopLoading();
                                } else {
                                  stopLoading();
                                  AwesomeDialog(
                                      context: context,
                                      dialogType: DialogType.error,
                                      animType: AnimType.rightSlide,
                                      // dialogType: DialogType.ERROR,
                                      // animType: AnimType.RIGHSLIDE,
                                      headerAnimationLoop: true,
                                      title: 'Logout Failed',
                                      desc: 'Please retry',
                                      btnOkOnPress: () {
                                        // Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //         builder: (context) => MainScreen()));
                                      },
                                      btnOkIcon: Icons.cancel,
                                      btnOkColor: Colors.red);
                                  stopLoading();
                                }
                                stopLoading();
                              }),
                        ),
                      ),
                      SizedBox(
                        width: 6.w,
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Estu.navigateBack(context);
                          },
                          child: Container(
                              height: isTab(context) ? 6.h : 5.h,
                              // padding: EdgeInsets.symmetric(
                              //     vertical: isTab(context) ? 12.5 : 0.9.h,
                              //     horizontal: isTab(context) ? 18.5.w : 16.5.w),
                              decoration: BoxDecoration(
                                  color: tPrimaryColor,
                                  border: Border.all(
                                      color: tPrimaryColor, width: 1.5),
                                  borderRadius: BorderRadius.circular(6)),
                              child: Center(
                                child: TextWidget(
                                    text: 'No',
                                    color: tWhite,
                                    // fontWeight: isTab(context)?,
                                    fontSize: isTab(context) ? 13.sp : 13.sp),
                              )),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 1.h)
                ],
              ),
            ),
          ),
          Positioned(
          top: -30,
            child: Container(
              height: isTab(context) ? 70 : 50,
              width: isTab(context) ? 70 : 50,
              decoration: BoxDecoration(
                  color: tWhite,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: tWhite),
                  boxShadow: [tBoxShadow]),
              child: Container(
                height: isTab(context) ? 70 : 50,
                width: isTab(context) ? 70 : 50,
                decoration: BoxDecoration(
                    color: tPrimaryColor,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: tWhite,
                      width: 3,
                    ),
                    boxShadow: [tBoxShadow]),
                child: Transform.rotate(
                  angle: 160.2,
                  child: Icon(
                    Icons.logout,
                    color: tWhite,
                    size: isTab(context) ? 30 : 20,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
