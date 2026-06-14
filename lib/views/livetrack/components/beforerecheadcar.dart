import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';

class beforereachedCard extends StatefulWidget {
  const beforereachedCard({Key? key}) : super(key: key);

  @override
  State<beforereachedCard> createState() => _beforereachedCardState();
}

class _beforereachedCardState extends State<beforereachedCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Container(
          decoration: BoxDecoration(
              boxShadow: [tBoxShadow],
              border: Border.all(color: tPrimaryColor, width: 1.5),
              color: tWhite,
              borderRadius: BorderRadius.circular(8)),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: isTab(context) ? 12 : 8,
                    vertical: isTab(context) ? 12 : 7),
                decoration: BoxDecoration(
                    color: tWhite, borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'School',
                        style: TextStyle(
                          color: tBlack,
                          fontSize: 10.sp,
                          fontFamily: 'nonito',
                        ),
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      Row(
                        children: [
                          Image.asset(
                            Images.MEMBEERS,
                            scale: isTab(context) ? 3.5 : 4.5,
                          ),
                          SizedBox(
                            width: 1.w,
                          ),
                          Text(
                            '05',
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 6.sp : 8.sp,
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
