import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
// import '../../../constants/imageConstant.dart';
import '../../../responsive.dart';
class SpecialDays extends StatefulWidget {
  const SpecialDays({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;
  @override
  State<SpecialDays> createState() => _SpecialDaysState();
}

class _SpecialDaysState extends State<SpecialDays> {
  var specialDays;
  var resNok;
  fetchSpecialDays() async {
    var response = await UserAPI().getSpecialdays(context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        specialDays = response['details'];
      });
      // print(specializationTitle);
      // print(specializationId);
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchSpecialDays();
  }

  @override
  Widget build(BuildContext context) {
    return resNok == 'NOK'
        ? Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
            decoration: BoxDecoration(
                color: tWhite, boxShadow: [tBoxShadow], borderRadius: BorderRadius.circular(10.0), border: Border.all(color: Colors.white)),
            child: Column(children: [
              Row(
                children: [
                  Text(
                    'special_days'.tr,
                    // staffs[index]['name'],
                    style: TextStyle(
                      fontSize: isTab(context) ? 9.sp : 12.sp,
                      color: tGray,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Divider(
                color: tDivider,
                height: isTab(context) ? 3.h : 3.h,
              ),
              Text('No_special_day_found'.tr),
            ]))
        : Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
            decoration: BoxDecoration(
                color: tWhite, boxShadow: [tBoxShadow], borderRadius: BorderRadius.circular(10.0), border: Border.all(color: Colors.white)),
            child: specialDays == null
                ? Container(
                    padding: EdgeInsets.all(10),
                    child: SpinKitRotatingCircle(
                      color: Colors.white,
                      // size: loaderWidth ,
                    ),
                  )
                : Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'special_days'.tr,
                            // staffs[index]['name'],
                            style: TextStyle(
                              fontSize: isTab(context) ? 9.sp : 12.sp,
                              color: tGray,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        ],
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: specialDays.length,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            var specialDayDetails = specialDays[index];
                            return Column(
                              children: [
                                Divider(
                                  color: tDivider,
                                  height: isTab(context) ? 3.h : 3.h,
                                ),
                                SizedBox(height: isTab(context) ? 1.h : 1.h),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 3.w),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            specialDayDetails['date'],
                                            // staffs[index]['name'],
                                            style: TextStyle(
                                              fontSize: isTab(context) ? 11.sp : 13.sp,
                                              color: tBlack,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {},
                                            icon: Icon(Icons.calendar_month),
                                            color: tViolet,
                                            iconSize: isTab(context) ? 40 : 28,
                                          )
                                        ],
                                      ),
                                      Text(
                                        specialDayDetails['title'],
                                        style: TextStyle(
                                          fontSize: isTab(context) ? 7.sp : 10.sp,
                                          color: tGray,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }),
                    ],
                  ),
          );
  }
}
