import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/globalWidgets/no_data_found.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import '../../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../../../responsive.dart';

class SpecialDays extends StatefulWidget {
  const SpecialDays({Key? key}) : super(key: key);

  @override
  State<SpecialDays> createState() => _SpecialDaysState();
}

class _SpecialDaysState extends State<SpecialDays> {
  void initState() {
    super.initState();
    getBirthdayData();
  }

  List specialDays = [];
  bool isGettingData = false;
  getBirthdayData() async {
    setState(() {
      isGettingData = true;
    });
    var res = await HomeScreenAPI().getSpecialDays(context);
    if (res['status'] == 'OK') {
      setState(() {
        isGettingData = false;
      });
      specialDays = res['details'];
    } else {
      setState(() {
        isGettingData = false;
      });
    }
    log('special days $res');
  }

  @override
  Widget build(BuildContext context) {
    return CardWidget(
      child: Padding(
        padding: EdgeInsets.only(
            left: isTab(context) ? 3.5.w : 3.5.w,
            top: isTab(context) ? 2.h : 2.h,
            bottom: isTab(context) ? 2.h : 2.h,
            right: isTab(context) ? 1.5.w : 1.5.w),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'special_days'.tr,
                  // staffs[index]['name'],
                  style: GoogleFonts.nunito(
                    fontSize: isTab(context) ? 10.sp : 12.sp,
                    color: tGray,
                    fontWeight: FontWeight.w700,
                  ),
                )
              ],
            ),
            Divider(
              color: tDivider,
              thickness: 1.3,
              height: isTab(context) ? 3.h : 3.h,
            ),
            isGettingData
                ? SpinKitThreeBounce(
                    color: tPrimaryColor,
                    size: 30,
                  )
                : specialDays.isEmpty
                    ? Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemCount: specialDays.length,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (index != 0)
                                Divider(
                                  height: isTab(context) ? 20 : 20,
                                  thickness: 1,
                                  color: tlightGray,
                                ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${Estu().formatDate(specialDays[index]['date'] ?? DateTime.now())}',
                                    // staffs[index]['name'],
                                    style: GoogleFonts.nunito(
                                      fontSize: isTab(context) ? 11.sp : 13.sp,
                                      color: tBlack,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Image.asset(
                                      Images.CALENDARICON,
                                      // color: tblue,
                                    ),
                                    color: tViolet,
                                    iconSize: isTab(context) ? 25 : 25,
                                  )
                                ],
                              ),
                              Text(
                                '${specialDays[index]['title']}',
                                style: GoogleFonts.nunito(
                                  fontSize: isTab(context) ? 8.sp : 10.sp,
                                  color: tGray,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          );
                        },
                      ),
          ],
        ),
      ),
    );
  }
}
