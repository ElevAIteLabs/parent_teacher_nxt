import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/library/library_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../constants/imageConstant.dart';
import '../../constants/teacherConstants/constants.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({Key? key, this.studentId}) : super(key: key);
  final studentId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          backgroundColor: Colors.white,
          centerTitle: true,
          // leadingWidth: 25,
          elevation: 0,
          titleSpacing: 0,
          title: Text(
            "books_details".tr,
            style: TextStyle(
                fontSize: isTab(context) ? 10.sp : 14.sp,
                color: tblackcolor,
                fontWeight: FontWeight.w600),
          ),

          leading: IconButton(
            onPressed: () {
              Estu.navigateBack(context);
            },
            icon: Container(
                // margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  scale: 4,
                  color: tPrimaryColor,
                )),
          ),
        ),
        body: LibraryScreenBody(
          studentID: studentId,
        ));
  }
}
