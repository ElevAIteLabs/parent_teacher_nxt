import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/apptypeScreen.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/teacherApiServices/userApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';

class Logoutpage extends StatefulWidget {
  @override
  State<Logoutpage> createState() => _LogoutpageState();
}

class _LogoutpageState extends State<Logoutpage> {
  var isLogout = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: isTab(context) ? 16 : 16),
              child: Column(
                children: [
                  SizedBox(
                    height: isTab(context) ? 5.h : 5.h,
                  ),
                  Center(
                    child: Text(
                      'logout'.tr,
                      style: TextStyle(
                          color: tBlack,
                          fontSize: isTab(context) ? 12.sp : 14.sp,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: isTab(context) ? 3.5.h : 3.5.h,
                  ),
                  Center(
                    child: Text(
                      'do_you_want_to_log_out'.tr,
                      style: TextStyle(
                          color: tBlack,
                          fontSize: isTab(context) ? 9.sp : 12.sp,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.5.h : 2.5.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: isTab(context) ? 32.w : 40.w,
                        height: isTab(context) ? 65 : 45,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            // padding: EdgeInsets.symmetric(vertical: isTab(context) ? 12.5 : 12, horizontal: isTab(context) ? 18.5.w : 16.5.w),
                            side: BorderSide(
                                color: tPrimaryColor,
                                width: isTab(context) ? 1.5 : 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            final prefs = await SharedPreferences.getInstance();
                            setState(() {
                              isLogout = true;
                            });
                            var res = await UserAPI().logOut(context);
                            log('logoutres >>>> $res');
                            if (res['status'] == 'OK') {
                              setState(() {
                                isLogout = false;
                              });
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text('Successfully Logged Out'),
                              ));
                              Estu.navigateBack(context);
                              Estu.forceNavigateTo(context, AppTypeScreen());
                              prefs.clear();
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text('Logout failed!'),
                              ));
                              log('Something wrong');
                            }
                          },
                          child: isLogout
                              ? Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: tPrimaryColor,
                                    ),
                                  ),
                                )
                              : Text(
                                  'Yes',
                                  style: TextStyle(
                                    color: tPrimaryColor,
                                    fontSize: isTab(context) ? 10.sp : 13.sp,
                                  ),
                                ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Estu.navigateBack(context);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: isTab(context) ? 12.5 : 10,
                              horizontal: isTab(context) ? 15.5.w : 16.5.w),
                          decoration: BoxDecoration(
                              color: tPrimaryColor,
                              border:
                                  Border.all(color: tPrimaryColor, width: 1.5),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(
                            'No',
                            style: TextStyle(
                                color: tWhite,
                                fontSize: isTab(context) ? 10.sp : 13.sp),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: isTab(context) ? 4.h : 4.h,
                  )
                ],
              ),
            ),
          ),
          Positioned(
            top: -25,
            left: isTab(context) ? 35.5.w : 43.w,
            child: Container(
              height: isTab(context) ? 6.h : 6.h,
              width: isTab(context) ? 6.h : 6.h,
              decoration: BoxDecoration(
                  color: tWhite,
                  border:
                      Border.all(color: tWhite, width: isTab(context) ? 4 : 4),
                  borderRadius: BorderRadius.circular(60),
                  boxShadow: [tBoxShadow]),
              child: Container(
                height: isTab(context) ? 6.h : 6.h,
                width: isTab(context) ? 6.w : 6.w,
                decoration: BoxDecoration(
                    color: tPrimaryColor,
                    borderRadius: BorderRadius.circular(30)),
                child: Image.asset(
                  Images.LOGOUT,
                  scale: isTab(context) ? 2 : 3,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
