import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:flutter/material.dart';


class LeadingIcon extends StatefulWidget {
  const LeadingIcon({Key? key}) : super(key: key);

  @override
  State<LeadingIcon> createState() => _LeadingIconState();
}

class _LeadingIconState extends State<LeadingIcon> {
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
          onTap: () {
            Estu.navigateBack(context);
          },
          child: Container(
              margin: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: Image.asset(
                Images.ARROWLEFT,
                color: tPrimaryColor,
                scale: 4,
              )
              //  Icon(
              //   Icons.keyboard_arrow_left,
              //   color: tPrimaryColor,
              //   size: isTab(context) ? 20 : 30,
              // ),
              ),
        );
  }
}