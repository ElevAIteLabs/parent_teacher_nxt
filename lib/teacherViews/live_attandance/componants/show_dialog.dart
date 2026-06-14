
import 'dart:async';
import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../globalWidgets/teacherGlobalWidgets/button.dart';
 

Future<void> showCustomDialog(BuildContext context, String message) async {
  return showDialog(
    context: context,
    barrierDismissible: true, // Dismiss when tapping outside
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: tWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: 16.0),
              TextWidget(
                text: message,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.0),
              // Lottie.asset(Images.COUPON_APPLIED_LOTTIE, height: 16.h),
              SizedBox(height: 16.0),
              Button2(
                  height: 4.6.h,
                  width: 35.w,
                  borderSide: BorderSide(
                    color: tPrimaryColor,
                  ),
                  bottonText: 'OK',
                  onTap: (startLoading, stopLoading, btnState) async {
                    Navigator.of(context).pop();
                  }),
            ],
          ),
        ),
      );
    },
  );
}
