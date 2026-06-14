import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/imageConstant.dart';
import '../../logiPage/loginPage.dart';

class ChooseScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: isTab(context) ? 6.h : 6.h,
            ),
            Image.asset(
              Images.Logo,
              height: MediaQuery.of(context).size.height / 2.5,
              width: double.infinity,
              // fit: BoxFit.cover,
            ),
            Text(
              "I am",
              style: TextStyle(
                color: tPrimaryColor,
                fontSize: isTab(context) ? 28.sp : 30.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: isTab(context) ? 6.h : 6.h,
            ),
            Row(
              children: [
                RoleContainer(text: "Teacher", navigate: LoginScreen()),
                SizedBox(
                  width: isTab(context) ? 5.w : 5.w,
                ),
                RoleContainer(text: "Parent", navigate: Text("data")),
              ],
            ),
            SizedBox(
              height: isTab(context) ? 3.h : 3.h,
            ),
            RoleContainer(text: "Driver", navigate: Text("data")),
          ],
        ),
      ),
    );
  }
}

class RoleContainer extends StatelessWidget {
  const RoleContainer({
    Key? key,
    this.text,
    this.navigate,
  }) : super(key: key);
  final text;
  final navigate;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Estu.navigateTo(context, navigate);
      },
      child: Container(
          width: 140,
          height: 100,
          decoration: BoxDecoration(
              color: tPrimaryColor, borderRadius: BorderRadius.circular(15)),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                  color: tWhite, fontSize: 15.sp, fontWeight: FontWeight.w400),
            ),
          )),
    );
  }
}
