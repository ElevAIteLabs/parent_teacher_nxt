import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/profileApi.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/classProvider.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/components/viewStudentsHomePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
// import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalWidgets/text_widget.dart';
import '../../../providers/teacherProviders/homeProvider.dart';
import '../../../responsive.dart';
import 'nextClass.dart';

class StartClass extends StatefulWidget {
  const StartClass({Key? key}) : super(key: key);

  @override
  State<StartClass> createState() => _StartClassState();
}

class _StartClassState extends State<StartClass> {
  var teacherDetails;
  var responce;
  var resNOK;
  //TeachersDetailsApis
  fetchTeacherDetails() async {
    final prefs = await SharedPreferences.getInstance();
    var responce = await ProfileApi().teacherProfile(context);
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        teacherDetails = responce['details'];
        print(teacherDetails);
        prefs.setString('teacherName', teacherDetails['name']);
        prefs.setString('teacherImage', teacherDetails['profile_image']);
        // if (teacherDetails['class_details'].isNotEmpty) {
        //   classDetailsProvider.checkTeacherIsClassTeacher(true);
        //   classDetailsProvider.getClassDetaila(teacherDetails);
        // } else {
        //   classDetailsProvider.checkTeacherIsClassTeacher(false);
        // }
        if (teacherDetails['class_details'] == null) {
          classDetailsProvider.checkTeacherIsClassTeacher(false);
        } else {
          if (teacherDetails['class_details'].isNotEmpty) {
            classDetailsProvider.checkTeacherIsClassTeacher(true);
            classDetailsProvider.getClassDetaila(teacherDetails);
          } else {
            classDetailsProvider.checkTeacherIsClassTeacher(false);
          }
        }
        // prefs.setString('className', teacherDetails['class_details']['title'] ?? '');
        // prefs.setString('sectionName', teacherDetails['section_details']['section_name'] ?? '');
        // prefs.setString('classId', teacherDetails['class_details']['id'] ?? '');
        // prefs.setString('sectionId', teacherDetails['section_details']['id'] ?? '');
        print(teacherDetails);
        // debugPrint('print(teacherDetails);: $print(teacherDetails);');
      });
    } else {
      setState(() {
        resNOK = responce['status'];
        print(resNOK);
      });
    }
  }

  ClassDetailsProvider classDetailsProvider = ClassDetailsProvider();

  void initState() {
    super.initState();
    fetchTeacherDetails();
    classDetailsProvider =
        Provider.of<ClassDetailsProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return
        //  teacherDetails == null
        //     ?
        resNOK == 'NOK'
            ? Center(
                child: Lottie.asset(
                  Images.NO_DATA_LOTTIE,
                ),
              )
            // :
            // Container(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(16),
            //       color: tWhite,
            //       boxShadow: [tBoxShadow],
            //     ),
            //     height: isTab(context) ? 13.h : 15.h,
            //     child: SpinKitThreeBounce(
            //         duration: Duration(milliseconds: 1000),
            //         color: tPrimaryColor),
            //   )
            : Container(
              margin: EdgeInsets.only(top: 5),
                padding: EdgeInsets.symmetric(
                    horizontal: isTab(context) ? 3.w : 3.w,
                    vertical: isTab(context) ? 1.h : 2.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: tWhite,
                  boxShadow: [tBoxShadow],
                ),
                child:
                    Consumer<HomeProvider>(builder: (context, homeProvider, _) {
                  if (homeProvider.enabledClassDetails) {
                    if (teacherDetails == null) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          width: double.infinity,
                          height: 10.h,
                          decoration: BoxDecoration(
                            boxShadow: [tBoxShadow],
                            color: tWhite,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    } else {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                // height: isTab(context) ? 70 : 10,
                                width: 74.w,
                                child: Text(
                                  '${teacherDetails['campus_name']}',
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 11.sp : 14.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: isTab(context) ? 1.h : 1.h,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 20, horizontal: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color:  Color.fromRGBO(28, 22, 131, 0.059),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      // width: isTab(context) ? 42.w : 52.w,
                                      child: Expanded(
                                        child: Text(
                                          'class'.tr +
                                              " : " +
                                              '${teacherDetails['class_details'] != null ? teacherDetails['class_details']['title'].toString() : '-'}',
                                          style: GoogleFonts.wixMadeforDisplay(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 9.sp : 11.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          maxLines: 2,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      'Strength : ${teacherDetails['student_details_count']}',
                                      style: GoogleFonts.wixMadeforDisplay(
                                        color: tBlack,
                                        fontSize: isTab(context) ? 9.sp : 10.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Section'.tr +
                                          " : " +
                                          '(${teacherDetails['section_details'] is Map ? teacherDetails['section_details']['section_name'] : '-'})',
                                      style: GoogleFonts.wixMadeforDisplay(
                                        color: tBlack,
                                        fontSize: isTab(context) ? 9.sp : 11.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: isTab(context) ? 1.h : 1.h,
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: tWhite),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'class_teacher'.tr + " : ",
                                        style: GoogleFonts.nunito(
                                          color: tGray,
                                          fontSize:
                                              isTab(context) ? 9.sp : 10.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${teacherDetails['name']}',
                                        style: GoogleFonts.nunito(
                                          color: tPrimaryColor,
                                          fontSize:
                                              isTab(context) ? 10.sp : 10.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                Estu.forceNavigateTo(
                                    context, ViewStudentsHomePage());
                              },
                              //   onTap: (startLoading, stopLoading,
                              //       btnState) async {
                              // Estu.forceNavigateTo(
                              //     context, ViewStudentsHomePage());
                              //   },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: isTab(context) ? 18 : 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color:  Color.fromRGBO(28, 22, 131, 0.059),
                                  border: Border.all(
                                    color: Color.fromRGBO(36, 132, 58, 0.2),
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize
                                      .min, // Ensures the row only takes the space it needs
                                  children: [
                                    Text(
                                      "View Student",
                                      style: GoogleFonts.wixMadeforDisplay(
                                        color: tPrimaryColor,
                                        fontSize:
                                            isTab(context) ? 10.sp : 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(width: 1.w),
                                    Image.asset(
                                      Images.HOME_LEFT_HORIZONAT_ARROW,
                                      scale: isTab(context) ? 2 : 3,
                                      color: tPrimaryColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  } else {
                    return teacherDetails == null
                        ? ProfileShimmer()
                        : Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    backgroundImage: NetworkImage(
                                      teacherDetails['profile_image']
                                                  ?.isNotEmpty ==
                                              true
                                          ? teacherDetails['profile_image']
                                          : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR00x8y6J2m1hzL7yO4vI2DHoJXQg8NEKS3iQVmfV1UzA&s',
                                    ),
                                    radius: isTab(context) ? 45 : 30,
                                  ),
                                  SizedBox(
                                    width: 3.w,
                                  ),
                                  Column(
                                    // crossAxisAlignment:
                                    //     CrossAxisAlignment.start,
                                    // mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: isTab(context) ? 42.w : 55.w,
                                            child: TextWidget(
                                                text: teacherDetails['name'],
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                                color: tBlack,
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 12.sp,
                                                fontWeight: FontWeight.w700),
                                          ),
                                          //  Spacer(),
                                          Image.asset(
                                            Images.RING,
                                            scale: isTab(context) ? 2 : 4,
                                          )
                                        ],
                                      ),
                                      // SizedBox(
                                      //     height: isTab(context) ? 1.h : 0.5.h),
                                      teacherDetails['class_details'] == null
                                          ? SizedBox()
                                          : Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                TextWidget(
                                                  text: 'Class : ',
                                                  fontSize: isTab(context)
                                                      ? 9.sp
                                                      : 11.sp,
                                                  color: tPrimaryColor,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                Container(
                                                  width: 50.w,
                                                  child: Column(
                                                     crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      if (teacherDetails[
                                                              'class_details']
                                                          .isNotEmpty)
                                                        RichText(
                                                          text: TextSpan(
                                                            style: GoogleFonts
                                                                .nunito(
                                                              color: tBlack,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 7.sp
                                                                      : 9.sp,
                                                            ),
                                                            children: [
                                                              TextSpan(
                                                                text: teacherDetails ==
                                                                        null
                                                                    ? ""
                                                                    : teacherDetails[
                                                                                'class_details'] ==
                                                                            null
                                                                        ? ""
                                                                        : teacherDetails!['class_details']![
                                                                                'title']
                                                                            .toString(),
                                                                style: GoogleFonts.nunito(
                                                                    color:
                                                                        tblackcolor,
                                                                    fontSize: isTab(
                                                                            context)
                                                                        ? 7.sp
                                                                        : 8.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700),
                                                              ),
                                                              // WidgetSpan(
                                                              //   child: Transform
                                                              //       .translate(
                                                              //     offset:
                                                              //         const Offset(
                                                              //             0.0,
                                                              //             -4.0),
                                                              //     child: Text(
                                                              //       'th',
                                                              //       style: GoogleFonts.nunito(
                                                              //           fontSize: isTab(
                                                              //                   context)
                                                              //               ? 8.sp
                                                              //               : 10
                                                              //                   .sp,
                                                              //           color:
                                                              //               tblackcolor,
                                                              //           fontWeight:
                                                              //               FontWeight
                                                              //                   .w700),
                                                              //     ),
                                                              //   ),
                                                              // ),
                                                              // TextSpan(
                                                              //   text: ' ' +
                                                              //       teacherDetails[
                                                              //               'section_details']
                                                              //           [
                                                              //           'section_name'],
                                                              //   style: GoogleFonts.nunito(
                                                              //       color:
                                                              //           tblackcolor,
                                                              //       fontSize: isTab(
                                                              //               context)
                                                              //           ? 7.sp
                                                              //           : 9.sp,
                                                              //       fontWeight:
                                                              //           FontWeight
                                                              //               .w700),
                                                              // ),
                                                            ],
                                                          ),
                                                        ),
                                                      if (teacherDetails[
                                                              'class_details']
                                                          .isNotEmpty)
                                                        GestureDetector(
                                                          onTap: (){
                                                            print(teacherDetails);
                                                          },
                                                          child: Text(
                                                            "Section" +
                                                                ' ' +
                                                               (teacherDetails['section_details'] is Map &&
                                                                        teacherDetails['section_details']['section_name'] is String
                                                                    ? teacherDetails['section_details']['section_name']
                                                                    : "N/A"),
                                                                        style: GoogleFonts.nunito(
                                                                      color:
                                                                          tblackcolor,
                                                                      fontSize: isTab(
                                                                              context)
                                                                          ? 7.sp
                                                                          : 9.sp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700),
                                                          ),
                                                        )
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            )
                                    ],
                                  ),
                                ],
                              ),
                              // Divider(
                              //   color: tlightGray,
                              //   height: isTab(context) ? 1.5.h : 3.h,
                              // ),
                              
                             
                              SizedBox(height: isTab(context) ? 1.h : 1.h),
                              NextClass(),
                            ],
                          );
                  }
                }),
              );
  }
}
