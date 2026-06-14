import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/imageConstant.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';

class Payroll extends StatefulWidget {
  const Payroll({Key? key}) : super(key: key);

  @override
  State<Payroll> createState() => _PayrollState();
}

class _PayrollState extends State<Payroll> {
  var payrollOk;
  var resNOK;
  getTeacherPayroll() async {
    var responce = await HomeScreenAPI().getPayroll(context);
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        payrollOk = responce['details'];
        print(payrollOk);
        // debugPrint('print(payrollOk);: $print(payrollOk);');
      });
    } else {
      setState(() {
        resNOK = responce['status'];
        print(resNOK);
      });
    }
  }

  void initState() {
    getTeacherPayroll();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.forceNavigateTo(
            context,
            BottomNavigation(
              tabIndexId: 0,
            ));
      },
      child: Scaffold(
          backgroundColor: tWhite,
          appBar: AppBar(
            scrolledUnderElevation: 0.0,
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Estu.forceNavigateTo(
                    context,
                    BottomNavigation(
                      tabIndexId: 0,
                    ));
              },
              child: Container(
                  margin: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.asset(
                    Images.ARROWLEFT,
                    scale: 4,
                  )),
            ),
            backgroundColor: tWhite,
            title: Text(
              'payroll'.tr,
              style: GoogleFonts.nunito(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 13.sp,
                  fontWeight: FontWeight.w700),
            ),
          ),
          body: payrollOk == null
              ? resNOK == "NOK"
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [Center(child: Text('No Payroll found'))],
                    )
                  : Container(
                      color: tWhite,
                      height: isTab(context) ? 130 : 130,
                      child: SpinKitThreeBounce(
                        color: tPrimaryColor,
                        size: 30.0,
                      ),
                    )
              : SingleChildScrollView(
                  child: Column(children: [
                  Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: tWhite,
                        boxShadow: [tBoxShadow]),
                    child: Column(
                      children: [
                        SizedBox(
                          height: isTab(context) ? 2.h : 2.h,
                        ),
                        Column(
                          children: [
                            Text(
                              "Payroll Information",
                              style: GoogleFonts.nunito(
                                  color: tBlack,
                                  fontSize: isTab(context) ? 10.sp : 13.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: isTab(context) ? 5.w : 5.w,
                                  vertical: isTab(context) ? 3.h : 3.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        "CTC",
                                        style: GoogleFonts.nunito(
                                            color: tGray,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        "Total Deduction Monthly",
                                        style: GoogleFonts.nunito(
                                            color: tGray,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        "Total Deduction Yearly",
                                        style: GoogleFonts.nunito(
                                            color: tGray,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      // Text(
                                      //   "Blood group",
                                      //   style: GoogleFonts.nunito(color: tGray, fontSize: isTab(context) ? 8.sp : 10.sp, fontWeight: FontWeight.w500),
                                      // ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: isTab(context) ? 5.w : 5.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        ":",
                                        style: GoogleFonts.nunito(
                                            color: tGray,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        ":",
                                        style: GoogleFonts.nunito(
                                            color: tGray,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        ":",
                                        style: GoogleFonts.nunito(
                                            color: tGray,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      // Text(
                                      //   ":",
                                      //   style: GoogleFonts.nunito(color: tGray, fontSize: isTab(context) ? 8.sp : 10.sp, fontWeight: FontWeight.w500),
                                      // ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: isTab(context) ? 8.w : 8.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        payrollOk['ctc'].toString(),
                                        style: GoogleFonts.nunito(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        payrollOk['total_deduction_monthly']
                                            .toString(),
                                        // widget.basicInformationDetails['date_of_birth'].toString(),
                                        style: GoogleFonts.nunito(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      Text(
                                        payrollOk['total_deduction_yearly']
                                            .toString(),
                                        // widget.basicInformationDetails['date_of_birth'].toString(),
                                        style: GoogleFonts.nunito(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      SizedBox(
                                        height: isTab(context) ? 2.h : 2.h,
                                      ),
                                      // Text(
                                      //   '',
                                      //   // widget.basicInformationDetails['date_of_birth'].toString(),
                                      //   style: GoogleFonts.nunito(color: tBlack, fontSize: isTab(context) ? 8.sp : 10.sp, fontWeight: FontWeight.w600),
                                      // ),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ]))),
    );
  }
}
