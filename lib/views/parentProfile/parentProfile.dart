import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';

import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

class ViewProfile extends StatefulWidget {
  const ViewProfile({Key? key}) : super(key: key);

  @override
  State<ViewProfile> createState() => _ViewProfileState();
}

class _ViewProfileState extends State<ViewProfile> {
  var res;
  var parentedetails;
  var parentedetailsResNOK;

  fetchParentProfile() async {
    res = await UserAPI().getParentDetails(context);
    debugPrint(res.toString());
    if (res != null && res['status'] == 'OK') {
      setState(() {
        parentedetails = res['details'];

        print('parentedetails....>>>>>>>>>');
      });
    } else {
      setState(() {
        parentedetailsResNOK = res['status'];
      });
    }
  }

  calculateAge(DateTime birthDate) {
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;
    int month1 = currentDate.month;
    int month2 = birthDate.month;
    if (month2 > month1) {
      age--;
    } else if (month1 == month2) {
      int day1 = currentDate.day;
      int day2 = birthDate.day;
      if (day2 > day1) {
        age--;
      }
    }
    return age;
  }

  void initState() {
    fetchParentProfile();

    // fectVechileDetails();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.navigateBack(context);
      },
      child: Scaffold(
        backgroundColor: tWhite,
        appBar: AppBar(
          titleSpacing: 0.0,
          scrolledUnderElevation: 0.0,
          backgroundColor: tWhite,
          centerTitle: false,
          title: GestureDetector(
            onTap: () {
              // Estu.navigateTo(context, NotificationPage());
            },
            child: Text('Parent Profile Details',
                style: GoogleFonts.amaranth(
                    color: tBlack,
                    fontSize: isTab(context) ? 12.sp : 14.sp,
                    fontWeight: FontWeight.w700)),
          ),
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
                  color: tPrimaryColor,
                )),
          ),
        ),
        body:
            // parentedetails == null
            parentedetailsResNOK == 'NOK'
                // ? Center(
                //     child: Align(
                //     alignment: Alignment.center,
                //     child: CircularProgressIndicator(
                //       color: tPrimaryColor,
                //     ),
                //   ))
                ? Center(
                    child: Lottie.asset(
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 1.5.h),
                      child: Column(
                        children: [
                          parentedetails == null
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ProfileShimmer(),
                                  ],
                                )
                              : Container(
                                padding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                                margin: EdgeInsets.symmetric(vertical: 0,horizontal: 20),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: tWhite,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0xffD8D8D8),
                                          blurRadius: 6,
                                          offset: Offset(0, 1),
                                        ),
                                      ]),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          // parentedetails['profile_image'] != null
                                          parentedetails['profile_image'] !=
                                                      null &&
                                                  parentedetails[
                                                          'profile_image']
                                                      .isNotEmpty
                                              ? CircleAvatar(
                                                  radius: isTab(context)
                                                      ? 55
                                                      : 38,
                                      
                                                  //change 0.3 to any value you want
                                      
                                                  backgroundImage: NetworkImage(
                                                      parentedetails[
                                                          'profile_image']))
                                              : CircleAvatar(
                                                  radius: isTab(context)
                                                      ? 55
                                                      : 38,
                                      
                                                  //change 0.3 to any value you want
                                      
                                                  backgroundImage: AssetImage(
                                                      Images.PROFILE)),
                                          SizedBox(
                                            width: 2.w,
                                          ),
                                          parentedetails['name_of_the_father'] ==
                                                      null ||
                                                  parentedetails[
                                                          'name_of_the_father'] ==
                                                      ""
                                              ? Text(
                                                  parentedetails[
                                                      'name_of_the_mother'],
                                                  style: GoogleFonts.wixMadeforDisplay(
                                                      fontSize: isTab(context)
                                                          ? 12.sp
                                                          : 14.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      // fontFamily: 'nonito',
                                                      color: tBlack,
                                                      fontStyle:
                                                          FontStyle.normal),
                                                )
                                              : Text(
                                                  parentedetails[
                                                      'name_of_the_father'],
                                                  style: TextStyle(
                                                      fontSize: isTab(context)
                                                          ? 12.sp
                                                          : 14.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontFamily: 'nonito',
                                                      color: tBlack,
                                                      fontStyle:
                                                          FontStyle.normal),
                                                ),
                                        ],
                                      ),
                                    ],
                                  )),
                          SizedBox(
                            height: 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            child: parentedetails == null
                                ? Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                          vertical: 8.0, horizontal: 10.0),
                                      width: double.infinity,
                                      height: 40.h,
                                      decoration: BoxDecoration(
                                        boxShadow: [tBoxShadow],
                                        color: tWhite,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: tWhite,
                                        boxShadow: [tBoxShadow]),
                                    child: Column(children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 20, horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 20),
                                              child: Text(
                                                'Basic Information',
                                                style: GoogleFonts.amaranth(
                                                    fontSize: isTab(context)
                                                        ? 11.sp
                                                        : 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                    // fontFamily: 'nonito',
                                                    color: tBlack,
                                                    fontStyle: FontStyle.normal),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 1.5.h,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Relation',
                                                style: GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                'Age',
                                                style:GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                'Gender',
                                                style:GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                'Blood group',
                                                style:GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                'Phone Number',
                                                style: GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                'Email',
                                                style: GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Text(
                                                ':',
                                                style: GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                ':',
                                                style:GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                ':',
                                                style: TextStyle(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                ':',
                                                style: TextStyle(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                ':',
                                                style: TextStyle(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                ':',
                                                style: TextStyle(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    fontFamily: 'nonito',
                                                    color: tGray,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              parentedetails['name_of_the_father'] ==
                                                          null ||
                                                      parentedetails[
                                                              'name_of_the_father'] ==
                                                          ""
                                                  ? Text(
                                                      'Mother',
                                                      style: GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    )
                                                  : Text(
                                                      'Father',
                                                      style: GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              parentedetails['name_of_the_father'] !=
                                                          null ||
                                                      parentedetails[
                                                              'name_of_the_father'] !=
                                                          ""
                                                  ? parentedetails[
                                                                  'father_age'] ==
                                                              null ||
                                                          parentedetails[
                                                                  'father_age'] ==
                                                              ""
                                                      ? Text('--')
                                                      : Text(
                                                          parentedetails[
                                                              'father_age'],
                                                          // calculateAge(DateTime.parse(
                                                          //             parentedetails[
                                                          //                 'date_of_birth']))
                                                          //         .toString() +
                                                          //     ' Years',
                                                          style: GoogleFonts.wixMadeforDisplay(
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 9.sp
                                                                      : 12.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              // fontFamily:
                                                              //     'nonito',
                                                              color: tBlack,
                                                              fontStyle:
                                                                  FontStyle
                                                                      .normal),
                                                        )
                                                  : parentedetails[
                                                                  'mother_age'] ==
                                                              null ||
                                                          parentedetails[
                                                                  'mother_age'] ==
                                                              ""
                                                      ? Text('--')
                                                      : Text(
                                                          parentedetails[
                                                              'mother_age'],
                                                          // calculateAge(DateTime.parse(
                                                          //             parentedetails[
                                                          //                 'date_of_birth']))
                                                          //         .toString() +
                                                          //     ' Years',
                                                          style:GoogleFonts.wixMadeforDisplay(
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 9.sp
                                                                      : 12.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              // fontFamily:
                                                              //     'nonito',
                                                              color: tBlack,
                                                              fontStyle:
                                                                  FontStyle
                                                                      .normal),
                                                        ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              parentedetails['name_of_the_father'] ==
                                                          null ||
                                                      parentedetails[
                                                              'name_of_the_father'] ==
                                                          ""
                                                  ? Text(
                                                      'Female',
                                                      style: GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    )
                                                  : Text(
                                                      'Male',
                                                      style: GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              parentedetails['blood_group'] ==
                                                          null ||
                                                      parentedetails[
                                                              'blood_group'] ==
                                                          ""
                                                  ? Text(
                                                      '--',
                                                      style:GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    )
                                                  : Text(
                                                      parentedetails[
                                                          'blood_group'],
                                                      style: GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              Text(
                                                parentedetails['contact_number']
                                                    .toString(),
                                                style: GoogleFonts.wixMadeforDisplay(
                                                    fontSize: isTab(context)
                                                        ? 9.sp
                                                        : 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    // fontFamily: 'nonito',
                                                    color: tBlack,
                                                    fontStyle:
                                                        FontStyle.normal),
                                              ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                              parentedetails['email'] == null ||
                                                      parentedetails['email'] ==
                                                          ""
                                                  ? Text('--')
                                                  : Text(
                                                      parentedetails['email']
                                                          .toString(),
                                                      style:GoogleFonts.wixMadeforDisplay(
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 12.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          // fontFamily: 'nonito',
                                                          color: tBlack,
                                                          fontStyle:
                                                              FontStyle.normal),
                                                    ),
                                              SizedBox(
                                                height: 2.5.h,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 1.h,
                                      ),
                                      //     Container(
                                      //       child: Column(children: [
                                      //         Padding(
                                      //           padding: EdgeInsets.symmetric(
                                      //               vertical: 2.h, horizontal: 4.w),
                                      //           child: Row(
                                      //             mainAxisAlignment: MainAxisAlignment.center,
                                      //             children: [
                                      //               Text(
                                      //                 'Bus Information',
                                      //                 style: TextStyle(
                                      //                     fontSize: isTab(context) ? 11.sp : 14.sp,
                                      //                     fontWeight: FontWeight.w500,
                                      //                     fontFamily: 'nonito',
                                      //                     color: tBlack,
                                      //                     fontStyle: FontStyle.normal),
                                      //               ),
                                      //             ],
                                      //           ),
                                      //         ),
                                      //         SizedBox(
                                      //           height: 1.5.h,
                                      //         ),
                                      //         Row(
                                      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      //           children: [
                                      //             Column(
                                      //               crossAxisAlignment: CrossAxisAlignment.start,
                                      //               children: [
                                      //                 Text(
                                      //                   'Route no   ',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   'Bus no',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   'From',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   'To',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //             Column(
                                      //               children: [
                                      //                 Text(
                                      //                   '   :',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   '   :',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   '   :',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   '   :',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tGray,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //             Column(
                                      //               crossAxisAlignment: CrossAxisAlignment.start,
                                      //               children: [
                                      //                 Text(
                                      //                   '89',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tBlack,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   'AP16 CH 0621',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tBlack,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   'Kukatpally',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tBlack,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //                 Text(
                                      //                   'School',
                                      //                   style: TextStyle(
                                      //                       fontSize: isTab(context) ? 9.sp : 12.sp,
                                      //                       fontWeight: FontWeight.w400,
                                      //                       fontFamily: 'nonito',
                                      //                       color: tBlack,
                                      //                       fontStyle: FontStyle.normal),
                                      //                 ),
                                      //                 SizedBox(
                                      //                   height: 1.5.h,
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //           ],
                                      //         ),
                                      //         SizedBox(
                                      //           height: 5.h,
                                      //         ),
                                      //       ]),
                                      //     ),
                                    ]),
                                  ),
                          )
                        ],
                      ),
                    ),
                  ),
      ),
    );
  }
}
