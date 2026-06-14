import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/notification_teacher/components/noticeborddetailspage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../../../constants/teacherConstants/constants.dart';
import '../../../../constants/teacherConstants/imageConstant.dart';
import '../../../../globalWidgets/no_data_found.dart';
import '../../../../providers/teacherProviders/homeProvider.dart';
import '../../../../responsive.dart';

class NoticeBoard extends StatefulWidget {
  const NoticeBoard({Key? key}) : super(key: key);

  @override
  State<NoticeBoard> createState() => _NoticeBoardState();
}

class _NoticeBoardState extends State<NoticeBoard> {
  @override
  void initState() {
    super.initState();
    getNoticePeroidData();
  }

  List noticeBoardData = [];
  bool isGettingData = false;
  getNoticePeroidData() async {
    setState(() {
      isGettingData = true;
    });
    var res = await HomeScreenAPI().getNoticeBoardData(context);
    if (res['status'] == 'OK') {
      print('OOOOOKKKKKK');
      setState(() {
        isGettingData = false;
      });
      noticeBoardData = res['details'];
      print('noticeBoardData>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$noticeBoardData');
      print(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
    } else {
      print('NOOOKKKKKK');
      setState(() {
        isGettingData = false;
      });
    }
    log('notice board res $res');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          // Divider(
          //     color: tDivider,
          //     thickness: 1.3,
          //     height: isTab(context) ? 3.h : 3.h),
          SizedBox(height: isTab(context) ? 1.h : 1.h),
          isGettingData
              ? SpinKitThreeBounce(
                  color: tPrimaryColor,
                  size: 30,
                )
              : noticeBoardData.isEmpty
                  ? Center(
                      child: Lottie.asset(
                        Images.NO_DATA_LOTTIE,
                      ),
                    )
                  : ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: noticeBoardData.length,
                      itemBuilder: (context, index) {
                        var details = noticeBoardData[index];
                        return GestureDetector(
                          onTap: () {
                            Estu.navigateTo(
                                context,
                                PrincipalNoticeDetails(
                                  NoticeImage:
                                      details['notice_image'].toString(),
                                  Description:
                                      details['description'].toString(),
                                  Tital: details['title'].toString(),
                                ));
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w,
                                vertical: isTab(context) ? 3.h : 2.h),
                            margin: EdgeInsets.symmetric(
                                vertical: isTab(context) ? 3.h : 0.5.h),
                            decoration: BoxDecoration(
                              color: tWhite,
                              boxShadow: [tBoxShadow],
                              borderRadius: BorderRadius.circular(14.0),
                              border: Border.all(color: tWhite),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${details['title']}',
                                  style: GoogleFonts.nunito(
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    color: tBlack,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                                // SizedBox(height: 5),
                                // HtmlWidget(
                                //   '${details['description']}',
                                //   // style: GoogleFonts.nunito(
                                //   //   fontSize: isTab(context) ? 9.sp : 12.sp,
                                //   //   color: tBlack,
                                //   //   fontWeight: FontWeight.w500,
                                //   // ),
                                //   // textAlign: TextAlign.left,
                                // ),
                                SizedBox(
                                  height: isTab(context) ? 3.h : 0.5.h,
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    '- Principal',
                                    // staffs[index]['name'],
                                    style: GoogleFonts.nunito(
                                      fontSize: isTab(context) ? 9.sp : 12.sp,
                                      color: tBlack,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Button(
                                  borderSide: BorderSide(
                                    color: tPrimaryColor,
                                  ),
                                  color: tPrimaryColor,
                                  textcolor: tWhite,
                                  bottonText: 'View Details',
                                  onTap: (
                                    startLoading,
                                    BtnState,
                                    stopLoading,
                                  ) {
                                    Estu.navigateTo(
                                        context,
                                        PrincipalNoticeDetails(
                                          NoticeImage: details['notice_image']
                                              .toString(),
                                          Description:
                                              details['description'].toString(),
                                          Tital: details['title'].toString(),
                                        ));
                                  },
                                  height: 5.h,
                                  width: 40.w,
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
        ],
      ),
    );
  }
}

class Todaybirtday extends StatefulWidget {
  final bool isInClass;

  const Todaybirtday({Key? key, required this.isInClass}) : super(key: key);
  @override
  State<Todaybirtday> createState() => _TodaybirtdayState();
}

class _TodaybirtdayState extends State<Todaybirtday> {
  void initState() {
    super.initState();
    homeProvider = Provider.of<HomeProvider>(context, listen: false);
    homeProvider.getBirthdayData(context);
  }

  HomeProvider homeProvider = HomeProvider();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: isTab(context) ? 3.w : 3.w,
          vertical: isTab(context) ? 3.h : 2.h),
      decoration: BoxDecoration(
          color: tWhite,
          boxShadow: [tBoxShadow],
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(color: tWhite)),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "today_birthday".tr,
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
              height: isTab(context) ? 3.h : 3.h),
          Consumer<HomeProvider>(builder: (context, provider, _) {
            return provider.isGettingData
                ? SpinKitThreeBounce(
                    color: tPrimaryColor,
                    size: 30,
                  )
                : provider.studentBirthDays.isEmpty
                    ? Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )
                    : ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemCount: provider.studentBirthDays.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          var details = provider.studentBirthDays[index];
                          return Column(
                            children: [
                              if (index != 0)
                                Divider(
                                  height: isTab(context) ? 3.h : 5.h,
                                  thickness: 1,
                                  color: tlightGray,
                                ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // details['profile_photo'] == null ?
                                  CircleAvatar(
                                    backgroundColor: tWhite,
                                    radius: 28,
                                    child: CachedNetworkImage(
                                      imageUrl: details['profile_photo']
                                                  ?.isNotEmpty ==
                                              true
                                          ? details['profile_photo']
                                          : 'https://www.vhv.rs/dpng/d/436-4363443_view-user-icon-png-font-awesome-user-circle.png',
                                      placeholder: (context, url) =>
                                          CircularProgressIndicator(), // Optional: Shows a loading indicator while the image is loading
                                      errorWidget: (context, url, error) =>
                                          Icon(Icons
                                              .person), // Displays an icon if the image fails to load
                                    ),
                                  ),

                                  SizedBox(width: isTab(context) ? 3.w : 3.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${details['student_name']}',
                                          style: GoogleFonts.nunito(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 10.sp : 12.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          maxLines: 2,
                                        ),
                                        SizedBox(
                                            height:
                                                isTab(context) ? 0.5.h : 0.5.h),
                                        Text(
                                          'roll_no'.tr +
                                              " : " +
                                              '${details['rool_number']}',
                                          style: GoogleFonts.nunito(
                                              color: tGray,
                                              fontSize:
                                                  isTab(context) ? 9.sp : 10.sp,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Image.asset(
                                    Images.BIRTHDAY,
                                    scale: isTab(context) ? 2.5 : 3.5,
                                  )
                                ],
                              ),
                            ],
                          );
                        },
                      );
          })
        ],
      ),
    );
  }
}
