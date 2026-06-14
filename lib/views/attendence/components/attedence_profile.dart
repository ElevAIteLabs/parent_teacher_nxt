import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

// ignore: must_be_immutable
class AttendenceProfile extends StatelessWidget {
  AttendenceProfile({
    required this.studentDetails,
    Key? key,
  }) : super(key: key);
  var studentDetails;
  @override
  Widget build(BuildContext context) {
    return Container(
        height: 13.h,
        decoration: BoxDecoration(
            color: tPrimaryColor.withOpacity(0.105),
            borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        studentDetails['profile_photo'] != null &&
                                studentDetails['profile_photo']
                                    .toString()
                                    .isNotEmpty
                            ? CircleAvatar(
                                radius: isTab(context) ? 60 : 35,
                                backgroundImage: NetworkImage(
                                    studentDetails['profile_photo'].toString()),
                              )
                            : Container(
                              height: isTab(context) ? 100 : 65,
                              width: isTab(context) ? 100 : 65,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle, color: tGray.withOpacity(0.5)),
                                child: Icon(
                                  Icons.person,
                                  size: 40,
                                )),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                studentDetails['student_name'],
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 10.sp : 14.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                              Text(
                                "Roll no : ".tr + studentDetails['rool_number'],
                                style: TextStyle(
                                    color: tGray,
                                    fontSize: isTab(context) ? 8.sp : 10.sp,
                                    fontWeight: FontWeight.w600),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${studentDetails['student_class']['title']} ',
                                    style: TextStyle(
                                        color: tGray,
                                        fontSize: isTab(context) ? 8.sp : 10.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    "section".tr +
                                        "- ${studentDetails['student_section']['section_name']}",
                                    style: TextStyle(
                                        color: tGray,
                                        fontSize: isTab(context) ? 8.sp : 10.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    // GestureDetector(
                    //     onTap: () {},
                    //     child: Image.asset(
                    //       Images.SWAP,
                    //       scale: 3,
                    //     ))
                  ],
                )
              ]),
        ));
  }
}
