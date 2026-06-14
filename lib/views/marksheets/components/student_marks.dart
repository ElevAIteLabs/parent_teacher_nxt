import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:sizer/sizer.dart';

import '../../../globalWidgets/downloadButton.dart';

class studentMarks extends StatefulWidget {
  const studentMarks({Key? key}) : super(key: key);

  @override
  State<studentMarks> createState() => _studentMarksState();
}

class _studentMarksState extends State<studentMarks> {
  List<String> Data1 = [
    '7th (B) ' + 'class'.tr,
    '6th ' + 'class'.tr,
  ];
  List<String> Data2 = [
    'Roll no : 102',
    'Roll no : 02',
  ];
  List<String> Data3 = [
    '2022 - 2023',
    '2021 - 2022',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        titleSpacing: 5,
        centerTitle: false,
        elevation: 2,
        backgroundColor: tWhite,
        leading: GestureDetector(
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
                scale: 4,
              )),
        ),
        actions: [],
        title: Text(
          "Murail Naidu's " + 'marksheets'.tr,
          style: TextStyle(
              color: tBlack,
              fontSize: isTab(context) ? 11.sp : 16.sp,
              fontWeight: FontWeight.w600),
        ),
      ),
      // appBar: globalAppBar(
      //   context,
      // "Murail Naidu's " + 'marksheets'.tr,
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: isTab(context) ? 1.h : 0.9.h),
            Container(
              // height: 900,
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: 2,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    child: Container(
                      decoration: ShapeDecoration(
                          color: tWhite,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6)),
                          shadows: [tCardShadow]),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 12, top: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  Data1[index],
                                  style: TextStyle(
                                    color: tBlack,
                                    fontWeight: FontWeight.w700,
                                    fontSize: isTab(context) ? 10.sp : 15.sp,
                                  ),
                                ),
                                SizedBox(
                                    height: isTab(context) ? 0.4.h : 0.4.h),
                                Text(
                                  Data2[index],
                                  style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                                SizedBox(
                                    height: isTab(context) ? 0.2.h : 0.2.h),
                                Text(
                                  Data3[index],
                                  style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 12, right: 12, bottom: 10),
                                child: Container(
                                  width: isTab(context) ? 33.w : 36.w,
                                  height: isTab(context) ? 10.h : 11.h,
                                  decoration: ShapeDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment(0.00, -1.00),
                                      end: Alignment(0, 1),
                                      colors: [
                                        Colors.white
                                            .withOpacity(0.20000000298023224),
                                        Color(0x4CBABABA),
                                        Color(0x7F757575)
                                      ],
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(6),
                                        bottomRight: Radius.circular(6),
                                      ),
                                    ),
                                  ),
                                  child: Image.asset(
                                    Images.FILE,
                                    scale: isTab(context) ? 3 : 4,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 14),
                                child: DownloadButton(
                                  borderSide: BorderSide.none,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        Images.FILE_DOWNLOAD,
                                        color: tWhite,
                                        scale: isTab(context) ? 2.5 : 4,
                                      ),
                                      SizedBox(
                                          width:
                                              isTab(context) ? 1.5.w : 1.5.w),
                                      Text(
                                        'download'.tr,
                                        style: TextStyle(
                                            color: tWhite,
                                            fontSize:
                                                isTab(context) ? 7.sp : 11.sp,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  color: tGreen3,
                                  height: 5.h,
                                  width: isTab(context) ? 20.w : 30.w,
                                  onTap:
                                      (startLoading, stopLoading, btnState) {},
                                  textcolor: tWhite,
                                ),
                              ),
                              SizedBox(height: isTab(context) ? 1.2.h : 1.2.h),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
