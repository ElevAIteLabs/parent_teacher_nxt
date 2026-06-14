import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/imageConstant.dart';

class HomeSteperCard2 extends StatefulWidget {
  const HomeSteperCard2({Key? key}) : super(key: key);

  @override
  State<HomeSteperCard2> createState() => _HomeSteperCard2State();
}

class _HomeSteperCard2State extends State<HomeSteperCard2> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Container(
            decoration: BoxDecoration(
                color: tWhite, borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: isTab(context) ? 12 : 8,
                      vertical: isTab(context) ? 12 : 7),
                  decoration: BoxDecoration(
                      color: tWhite, borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              Images.HOME,
                              scale: 4,
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 12),
                              child: Text(
                                'School',
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: 9.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                            )
                          ]),
                      SizedBox(
                        height: 0.4.h,
                      ),
                      Text(
                        'Reached : 09:00 AM',
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 5.sp : 8.sp,
                            fontWeight: FontWeight.w400),
                      ),
                      SizedBox(
                        height: 0.4.h,
                      ),
                      Text(
                        'Left : 09:00 AM',
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 5.sp : 8.sp,
                            fontWeight: FontWeight.w400),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
