import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../constants/teacherConstants/constants.dart';

class Myprofile extends StatefulWidget {
  const Myprofile({Key? key}) : super(key: key);

  @override
  State<Myprofile> createState() => _MyprofileState();
}

class _MyprofileState extends State<Myprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
   
 scrolledUnderElevation: 0.0,),
      body: Container(
        margin: EdgeInsets.all(isTab(context) ? 2.h : 2.h),
        decoration: BoxDecoration(color: tWhite, boxShadow: [tBoxShadow]),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(isTab(context) ? 15 : 15),
              decoration: BoxDecoration(
                  color: tPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.all(Radius.circular(3))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: MediaQuery.of(context).size.height / 10,
                        width: isTab(context) ? 50 : 50,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6rFQxCQoIjy1uH54YWbFK_tYr0D-zgZSOsA&usqp=CAU"),
                              fit: BoxFit.fill,
                            ),
                            shape: BoxShape.circle),
                      ),
                      SizedBox(width: isTab(context) ? 2.w : 2.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Avinash Naidu",
                            style: TextStyle(
                              color: tlightblack,
                              fontSize: isTab(context) ? 8.sp : 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Sr. Maths teacher ",
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: isTab(context) ? 6.sp : 9.sp,
                                color: tGray),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: isTab(context) ? 15 : 15,
            ),
            Text(
              "Basic Information",
              style: TextStyle(
                  fontSize: isTab(context) ? 14.sp : 16.sp, color: tBlack),
            ),
            SizedBox(
              height: isTab(context) ? 15 : 15,
            ),
            Column(
              children: [],
            )
          ],
        ),
      ),
    );
  }
}
