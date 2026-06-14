import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/views/bottomNavigationParent.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
// import 'package:mnc_identifier_face/mnc_identifier_face.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/userApi.dart';
import '../../constants/imageConstant.dart';
import '../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../globalWidgets/text_widget.dart';
import '../../responsive.dart';
import '../choose_student_card/choose_studentcard.dart';

class StudentProfile extends StatefulWidget {
  const StudentProfile({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;
  @override
  State<StudentProfile> createState() => _StudentProfileState();
}

class _StudentProfileState extends State<StudentProfile> {
  // final _mncIdentifierFacePlugin = MncIdentifierFace();
  var response;
  var studentProfile;
  var resNok;
  var result;
  var registeredDetails;

  fetchStudentProfile() async {
    log(widget.studntDetails.toString());
    var response = await UserAPI().getStudentProfile(
        context, widget.studntDetails['student_id'].toString());
    if (response['status'] != null && response['status'] == 'OK') {
      setState(() {
        studentProfile = response['details'];
        print('studentProfile.......>>>>>>>>>');
        log(studentProfile.toString());
      });
    } else {
      setState(() {
        resNok = response['status'];
      });
    }
  }

  void initState() {
    fetchStudentProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.forceNavigateTo(
            context,
            BottomNavigationParent(
              tabIndexId: 0,
            ));
      },
      child: Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: tWhite,
          shadowColor: Colors.white,
          scrolledUnderElevation: 0.0,
          centerTitle: true,
          title: Text(
            "student_profile".tr,
            style: TextStyle(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 15.sp,
                fontWeight: FontWeight.w600),
          ),
        ),
        body: resNok == 'NOK'
            ? Center(
                child: Lottie.asset(
                  Images.NO_DATA_LOTTIE,
                ),
              )
            : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      SizedBox(
                        height: isTab(context) ? 2.h : 2.h,
                      ),
                      GestureDetector(
                        onTap: () {
                          // log(studentProfile.toString());
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 2.h, horizontal: 3.5.w),
                              decoration: BoxDecoration(
                                  boxShadow: [tBoxShadow],
                                  color: Color(0xFFECF2FF),
                                  borderRadius: BorderRadius.circular(10)),
                              child: studentProfile == null
                                  ? ProfileShimmer()
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Row(
                                          children: [
                                            studentProfile['profile_photo'] ==
                                                        null ||
                                                    studentProfile[
                                                            'profile_photo'] ==
                                                        ""
                                                ? CircleAvatar(
                                                    radius: isTab(context)
                                                        ? 45
                                                        : 45,
                                                    backgroundImage: AssetImage(
                                                        Images.PROFILE),
                                                  )
                                                : CircleAvatar(
                                                    radius: isTab(context)
                                                        ? 45
                                                        : 45,
                                                    backgroundImage:
                                                        NetworkImage(
                                                      studentProfile[
                                                          'profile_photo'],
                                                    ),
                                                  ),
                                            SizedBox(
                                              width: isTab(context) ? 2.w : 4.w,
                                            ),
                                            studentProfile == null
                                                ? TextShimmer()
                                                : Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        studentProfile[
                                                            'student_name'],
                                                        style: TextStyle(
                                                            color: tBlack,
                                                            fontSize:
                                                                isTab(context)
                                                                    ? 9.sp
                                                                    : 12.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        maxLines: 2,
                                                      ),
                                                      SizedBox(
                                                        height: isTab(context)
                                                            ? 0.5.h
                                                            : 0.6.h,
                                                      ),
                                                      Text(
                                                        'roll_no'.tr +
                                                            ' : ' +
                                                            studentProfile[
                                                                'rool_number'],
                                                        style: TextStyle(
                                                            color: tBlack,
                                                            fontSize:
                                                                isTab(context)
                                                                    ? 8.sp
                                                                    : 10.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                      SizedBox(
                                                        height: isTab(context)
                                                            ? 0.5.h
                                                            : 0.6.h,
                                                      ),
                                                      Text(
                                                        studentProfile[
                                                                    'student_class'] ==
                                                                null
                                                            ? ""
                                                            : studentProfile[
                                                                        'student_class']
                                                                    ['title'] +
                                                                '' +
                                                                studentProfile[
                                                                        'student_section']
                                                                    [
                                                                    'section_name'],
                                                        style: TextStyle(
                                                            color: tGreen,
                                                            fontSize:
                                                                isTab(context)
                                                                    ? 8.sp
                                                                    : 10.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                      ),
                                                    ],
                                                  ),
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            SizedBox(
                                              height: 2.h,
                                            ),
                                          
                                            // studentProfile[
                                            //             'student_face_registered'] !=
                                            //         true
                                            //     ? GestureDetector(
                                            //         onTap: () async {
                                            //           // Perform liveness detection
                                            //           result =
                                            //               await _mncIdentifierFacePlugin
                                            //                   .startLivenessDetection();
                                            //           // print(
                                            //           //     'Student: ${details['student_name']}');
                                            //           print(result
                                            //               ?.toJson()
                                            //               .toString());

                                            //           // Update the student's liveness result and refresh UI
                                            //           setState(() {});
                                            //         },
                                            //         child: result == null
                                            //             ? Icon(
                                            //                 Icons.camera,
                                            //                 color: Colors.grey,
                                            //               )
                                            //             : Button2(
                                            //                 height: 4.6.h,
                                            //                 width: 20.w,
                                            //                 borderSide:
                                            //                     BorderSide(
                                            //                   color:
                                            //                       tPrimaryColor,
                                            //                 ),
                                            //                 textcolor: tWhite,
                                            //                 color:
                                            //                     tPrimaryColor,
                                            //                 bottonText:
                                            //                     'Submit',
                                            //                 onTap: (startLoading,
                                            //                     stopLoading,
                                            //                     btnState) async {
                                            //                   startLoading();
                                            //                   print(
                                            //                       "submitted");

                                            //                   // Extract image paths from detection result
                                            //                   List<dynamic>?
                                            //                       detectionResults =
                                            //                       result
                                            //                           ?.detectionResult;
                                            //                   if (detectionResults !=
                                            //                       null) {
                                            //                     // Extract image paths
                                            //                     List<String>
                                            //                         imagePaths =
                                            //                         detectionResults
                                            //                             .map((result) =>
                                            //                                 result
                                            //                                     .imagePath)
                                            //                             .toList()
                                            //                             .cast<
                                            //                                 String>();
                                            //                     print(
                                            //                         "Image Paths: $imagePaths");

                                            //                     // Send all images in one request

                                            //                     var resNok;
                                            //                     var response =
                                            //                         await UserAPI
                                            //                             .getRegisterStudent(
                                            //                       context,
                                            //                       widget
                                            //                           .studntDetails[
                                            //                               'student_id']
                                            //                           .toString(), // Assuming you have student_id in details
                                            //                       imagePaths, // Pass all image paths to the API
                                            //                     );
                                            //                     if (response !=
                                            //                         null) {
                                            //                       stopLoading();
                                            //                       setState(() {
                                            //                         registeredDetails =
                                            //                             response;

                                            //                         print(
                                            //                             'registeredDetails<<<<<<<.......>>>>>>>>>$registeredDetails');
                                            //                         print(
                                            //                             registeredDetails);
                                            //                         showCustomDialog(
                                            //                             context,
                                            //                             registeredDetails['success'] ==
                                            //                                     true
                                            //                                 ? registeredDetails['message']
                                            //                                 : registeredDetails['error']);
                                            //                         fetchStudentProfile();
                                            //                       });
                                            //                     } else {
                                            //                       stopLoading();
                                            //                       setState(() {
                                            //                         resNok = response[
                                            //                                 'message'] ??
                                            //                             'Unknown error';
                                            //                         print(
                                            //                             'errrorrrr heereee');
                                            //                       });
                                            //                     }
                                            //                     print(
                                            //                         "Response from API: $response");
                                            //                   }
                                            //                 }),
                                            //       )
                                            //     : Container()
                                          ],
                                        ),
                                      ],
                                    ),
                            ),
                            SizedBox(height: isTab(context) ? 1.2.h : 1.2.h),
                            studentProfile == null
                                ? FittedBox(
                                    fit: BoxFit.fill,
                                    child: VideoShimmer(),
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                        color: tWhite,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [tCardShadow]),
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 4.w),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Text(
                                                'basic_information'.tr,
                                                style: TextStyle(
                                                    color: tBlack,
                                                    fontSize: isTab(context)
                                                        ? 11.sp
                                                        : 14.sp,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'admission_number'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      studentProfile[
                                                              'admission_number']
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                  height: isTab(context)
                                                      ? 2.h
                                                      : 2.h),

                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'date_of_birth'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      studentProfile[
                                                              'date_of_birth']
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              studentProfile['academic_year'] ==
                                                      null
                                                  ? SizedBox(
                                                      height: isTab(context)
                                                          ? 0.h
                                                          : 0.h,
                                                    )
                                                  : SizedBox(
                                                      height: isTab(context)
                                                          ? 0.h
                                                          : 0.h,
                                                    ),
                                              studentProfile['academic_year'] ==
                                                      null
                                                  ? Container()
                                                  : Row(
                                                      children: [
                                                        Expanded(
                                                          flex: 3,
                                                          child: Text(
                                                            'acadamic_year'.tr,
                                                            style: TextStyle(
                                                                color: tGray,
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 9.sp
                                                                    : 10.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                          ),
                                                        ),
                                                        // SizedBox(
                                                        //   width: 10.3.w,
                                                        // ),
                                                        Expanded(
                                                          child: Text(
                                                            ':',
                                                            style: TextStyle(
                                                                color: tGray,
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 9.sp
                                                                    : 10.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                          ),
                                                        ),
                                                        // SizedBox(
                                                        //   width: 6.w,
                                                        // ),
                                                        Expanded(
                                                          flex: 3,
                                                          child: Text(
                                                            //  'jhj',
                                                            studentProfile[
                                                                        'academic_year']
                                                                    ['title']
                                                                .toString(),
                                                            style: TextStyle(
                                                                color: tBlack,
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 9.sp
                                                                    : 10.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'gender'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 23.5.w,
                                                  // ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 6.w,
                                                  // ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      studentProfile['gender']
                                                          .replaceRange(
                                                              0,
                                                              1,
                                                              studentProfile[
                                                                      'gender'][0]
                                                                  .toUpperCase()),
                                                      style: TextStyle(
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'blood_group'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 15.w,
                                                  // ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 6.w,
                                                  // ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      studentProfile[
                                                              'blood_group'] ??
                                                          '',
                                                      style: TextStyle(
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              // SizedBox(
                                              //   height: 3.5.h,
                                              // ),

                                              SizedBox(
                                                height:
                                                    isTab(context) ? 4.h : 4.h,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                            SizedBox(height: isTab(context) ? 1.2.h : 1.2.h),
                            studentProfile == null
                                ? FittedBox(
                                    fit: BoxFit.fill,
                                    child: VideoShimmer(),
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                        color: tWhite,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [tCardShadow]),
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 4.w),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Text(
                                                'contact_information'.tr,
                                                style: TextStyle(
                                                    color: tBlack,
                                                    fontSize: isTab(context)
                                                        ? 11.sp
                                                        : 13.sp,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'father_name'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 16.w,
                                                  // ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 6.w,
                                                  // ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      (studentProfile['parentDetails']
                                                                      [
                                                                      'name_of_the_father']
                                                                  ?.isNotEmpty ==
                                                              true
                                                          ? studentProfile[
                                                                  'parentDetails']
                                                              [
                                                              'name_of_the_father']
                                                          : 'Father’s name not available'), // Default text if name_of_the_father is null or empty
                                                      style: TextStyle(
                                                        color: tBlack,
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 10.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'contact_no'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 18.w,
                                                  // ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 6.w,
                                                  // ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      (studentProfile['parentDetails']
                                                                      [
                                                                      'contact_number']
                                                                  ?.isNotEmpty ==
                                                              true
                                                          ? studentProfile[
                                                                  'parentDetails']
                                                              ['contact_number']
                                                          : 'Contact not available'), // Default text if contact_number is null or empty
                                                      style: TextStyle(
                                                        color: tBlack,
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 10.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'email'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 28.w,
                                                  // ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 6.w,
                                                  // ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      (studentProfile['parentDetails']
                                                                      ['email']
                                                                  ?.isNotEmpty ==
                                                              true
                                                          ? studentProfile[
                                                                  'parentDetails']
                                                              ['email']
                                                          : ' '), // Default text if email is null or empty
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(
                                                        color: tBlack,
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 10.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    isTab(context) ? 2.h : 2.h,
                                              ),
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      'address'.tr,
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(
                                                  //   width: 23.w,
                                                  // ),
                                                  Expanded(
                                                    child: Text(
                                                      ':',
                                                      style: TextStyle(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                    ),
                                                  ),
                                                  // SizedBox(width: 6.w),
                                                  Expanded(
                                                    flex: 3,
                                                    child: Text(
                                                      (studentProfile['parentDetails']
                                                                          [
                                                                          'current_address']
                                                                      ?.isNotEmpty ==
                                                                  true
                                                              ? studentProfile[
                                                                      'parentDetails']
                                                                  [
                                                                  'current_address']
                                                              : studentProfile[
                                                                      'parentDetails']
                                                                  [
                                                                  'permanent_address']) ??
                                                          " ", // Default text if both are null or empty
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 3,
                                                      style: TextStyle(
                                                        color: tBlack,
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 10.sp,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                  height: isTab(context)
                                                      ? 1.6.h
                                                      : 1.6.h),
                                            ],
                                          ),
                                        ),
                                      ],
                                    )),
                            SizedBox(height: isTab(context) ? 1.2.h : 1.2.h),
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 1.h),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadiusDirectional.circular(10),
                                color: tPrimaryColor.withOpacity(0.1),
                              ),
                              child: ListTile(
                                contentPadding: EdgeInsets.only(
                                    left: isTab(context) ? 2.w : 8.w),
                                leading: Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        color: tPrimaryColor,
                                        shape: BoxShape.circle),
                                    child: Image.asset(
                                      Images.LOGOUT,
                                      scale: isTab(context) ? 2 : 3,
                                    )),
                                title: Text(
                                  'logout'.tr,
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: tBlack,
                                      fontSize: isTab(context) ? 8.sp : 12.sp),
                                ),
                                onTap: () {
                                  logoutBottomsheet(context);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: isTab(context) ? 3.4.h : 3.4.h),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

Future<void> showCustomDialog(BuildContext context, String message) async {
  return showDialog(
    context: context,
    barrierDismissible: true, // Dismiss when tapping outside
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: tWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: 16.0),
              TextWidget(
                text: message,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.0),
              // Lottie.asset(Images.COUPON_APPLIED_LOTTIE, height: 16.h),
              SizedBox(height: 16.0),
              Button2(
                  height: 4.6.h,
                  width: 35.w,
                  borderSide: BorderSide(
                    color: tPrimaryColor,
                  ),
                  bottonText: 'OK',
                  onTap: (startLoading, stopLoading, btnState) async {
                    Navigator.of(context).pop();
                  }),
            ],
          ),
        ),
      );
    },
  );
}
