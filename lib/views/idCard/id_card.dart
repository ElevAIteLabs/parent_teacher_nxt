import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/profileImage.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class IdCard extends StatefulWidget {
  const IdCard({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<IdCard> createState() => _IdCardState();
}

class _IdCardState extends State<IdCard> {
  @override
  Widget build(BuildContext context) {
    TextStyle classStyle = GoogleFonts.nunito(
        fontWeight: FontWeight.w600,
        color: tPrimaryColor,
        fontSize: isTab(context) ? 8.sp : 12.sp);

    return Scaffold(
      appBar: globalAppBar(context, "id_card".tr),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                // alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: tWhite,
                  border: Border.all(color: tPrimaryColor,width: 5),
                  boxShadow: [tBoxShadow],
                ),
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Image.asset(
                          color: tPrimaryColor,
                          (Images.ID_CARD_SECTOR),
                        ),
                        Positioned.fill(
                          bottom: isTab(context) ? -160 : -60,
                          child: Align(
                            alignment: Alignment.center,
                            child: ProfileImage(
                              height: isTab(context) ? 12.h : 12.h,
                              borderColor: tPrimaryColor,
                              imgUrl: widget.studntDetails['profile_photo']
                                  .toString(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isTab(context) ? 5.h : 5.h),
                    Text(
                      widget.studntDetails['student_name'],
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: tBlack,
                          fontSize: isTab(context) ? 14.sp : 16.sp),
                    ),
                    // SizedBox(height: 0.8.h),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:"Class : ",
                            style: classStyle,
                          ),
                          TextSpan(
                            text: widget.studntDetails['student_class']
                                ['title'],
                            style: classStyle,
                          ),

                          // WidgetSpan(
                          //   child: Transform.translate(
                          //     offset: const Offset(2, -4),
                          //     child: Text('th',
                          //         textScaleFactor: 0.7, style: classStyle),
                          //   ),
                          // ),
                          // TextSpan(text: ' class', style: classStyle),
                        ],
                      ),
                    ),
                    // SizedBox(height: 0.8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Roll no :'.tr,
                          style: GoogleFonts.wixMadeforDisplay(
                              fontWeight: FontWeight.w600,
                              color: tBlack,
                              fontSize: isTab(context) ? 10.sp : 12.sp),
                        ),
                        SizedBox(width: isTab(context) ? 1.w : 1.w),
                        Text(
                          widget.studntDetails['rool_number'],
                          style: GoogleFonts.wixMadeforDisplay(
                              fontWeight: FontWeight.w600,
                              color: tGray,
                              fontSize: isTab(context) ? 8.sp : 12.sp),
                        ),
                      ],
                    ),

                    gapWidget(),
                    Text(
                      'academic_year'.tr,
                      style: GoogleFonts.wixMadeforDisplay(
                          fontWeight: FontWeight.w600,
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 11.sp),
                    ),
                    Text(
                      widget.studntDetails['academic_year']['title'],
                      style: GoogleFonts.wixMadeforDisplay(
                          fontWeight: FontWeight.w600,
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 11.sp),
                    ),
                    gapWidget(),
                    Text(
                      'phone_number'.tr,
                      style: GoogleFonts.wixMadeforDisplay(
                          fontWeight: FontWeight.w600,
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 12.sp),
                    ),
                    SizedBox(height: isTab(context) ? 0.8.h : 0.8.h),
                    Text(
                      widget.studntDetails['phone_number'],
                      style: GoogleFonts.wixMadeforDisplay(
                          fontWeight: FontWeight.w600,
                          color: tBlack,
                          fontSize: isTab(context) ? 10.sp : 12.sp),
                    ),
                    gapWidget(),
                    Text(
                      'date_of_birth'.tr,
                      style: GoogleFonts.wixMadeforDisplay(
                          fontWeight: FontWeight.w600,
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 12.sp),
                    ),
                    SizedBox(height: isTab(context) ? 0.8.h : 0.8.h),
                    Text(
                      widget.studntDetails['date_of_birth'],
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: tBlack,
                          fontSize: isTab(context) ? 12.sp : 14.sp),
                    ),
                    gapWidget(),
                    Text(
                      'blood_group'.tr,
                      style: GoogleFonts.wixMadeforDisplay(
                          fontWeight: FontWeight.w600,
                          color: tGray,
                          fontSize: isTab(context) ? 8.sp : 12.sp),
                    ),
                    // SizedBox(height: 0.8.h),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                //'fg',
                                widget.studntDetails['blood_group'] == ""
                                    ? 'Unknown'
                                    : widget.studntDetails['blood_group'],
                            style:GoogleFonts.wixMadeforDisplay(
                                fontWeight: FontWeight.w700,
                                color: tBlack,  
                                fontSize: isTab(context) ? 8.sp : 12.sp),
                          ),
                          // WidgetSpan(
                          //   child: Transform.translate(
                          //     offset: const Offset(2, -4),
                          //     child: Text('+',
                          //         textScaleFactor: 0.7,
                          //         style: GoogleFonts.nunito(
                          //             fontWeight: FontWeight.w700,
                          //             color: tBlack,
                          //             fontSize: isTab(context) ? 8.sp : 12.sp)),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    SizedBox(height: isTab(context) ? 2.h : 2.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  SizedBox gapWidget() => SizedBox(height: isTab(context) ? 3.h : 3.h);
}
