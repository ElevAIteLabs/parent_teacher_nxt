import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:mnc_identifier_face/mnc_identifier_face.dart';
// import 'package:mnc_identifier_face/model/liveness_detection_result_model.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../bottomNavigation.dart/bottomNavigation.dart';
import '../../myProfile/studentProfile.dart';

class ViewStudentsHomePage extends StatefulWidget {
  const ViewStudentsHomePage({Key? key});

  @override
  State<ViewStudentsHomePage> createState() => _ViewStudentsHomePageState();
}

class _ViewStudentsHomePageState extends State<ViewStudentsHomePage> {
  // LivenessDetectionResult? livenessResult;
  // final mncIdentifierFacePlugin = MncIdentifierFace();
  @override
  void initState() {
    getStudentsViewList();
    // TODO: implement initState
    super.initState();
  }

  List studentList = [];
  bool isGettingStudents = false;
  String errorMessage = '';
  var registeredDetails;

  getStudentsViewList() async {
    studentList.clear();
    setState(() {
      isGettingStudents = true;
      errorMessage = '';
    });
    var studentListRes = await HomeScreenAPI().studentSearch(context, '');
    if (studentListRes != null && studentListRes['status'] == "OK") {
      studentList = studentListRes['details'];
      if (studentList.isNotEmpty) print('First student data: ${studentList[0]}');
      setState(() => isGettingStudents = false);
    } else {
      final err = studentListRes != null
          ? (studentListRes['error'] ?? 'No students found')
          : 'Failed to load students';
      print('ViewStudents error: $err');
      setState(() {
        isGettingStudents = false;
        errorMessage = err;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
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
          'View Students',
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 14.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      body: WillPopScope(
        onWillPop: () {
          return Estu.forceNavigateTo(
              context,
              BottomNavigation(
                tabIndexId: 0,
              ));
        },
        child: isGettingStudents == true
            ? Align(
                alignment: Alignment.center,
                child: SpinKitThreeBounce(
                  color: tPrimaryColor,
                  size: 30.0,
                ),
              )
            : errorMessage.isNotEmpty
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        errorMessage,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.nunito(
                            fontSize: 14, color: Colors.grey),
                      ),
                    ),
                  )
                : Builder(
              builder: (context) {
                return SingleChildScrollView(
                  child: Column(
                      children: [
                        ListView.builder(
                            physics: BouncingScrollPhysics(),
                            itemCount: studentList.length,
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemBuilder: (ctx, index) {
                              var details = studentList[index];
                              return GestureDetector(
                                onTap: () => Estu.navigateTo(
                                    context,
                                    StudentProfile(studentDetails: details)),
                                child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CardWidget(
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 0.5.h, horizontal: 1.w),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                                onTap: () {
                                                  // Estu.navigateTo(context, StudentProfile());
                                                },
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(
                                                      16.0), // Adjust the radius as needed
                                                  child: Container(
                                                    height: 8.h,
                                                    width: 15.w,
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          '${details['profile_photo']}',
                                                      fit: BoxFit.cover,
                                                      errorWidget:
                                                          (context, url, error) {
                                                        return Icon(Icons.person);
                                                      },
                                                    ),
                                                  ),
                                                )
                  
                                                //  Container(
                  
                                                //   height: 8.h,
                                                //   width: 15.w,
                                                //   child: CachedNetworkImage(
                                                //     imageUrl: '${details['profile_photo']}',
                                                //     fit: BoxFit.cover,
                                                //     errorWidget: (context, url, error) {
                                                //       return Icon(Icons.person);
                                                //     },
                                                //   ),
                                                // ),
                                                // child: CircleAvatar(
                                                //   radius: 35,
                  
                                                //   backgroundColor: Colors.transparent,
                                                //   // backgroundImage: NetworkImage(studentDetails['profile_photo'] ?? ''),
                                                //   child: CachedNetworkImage(
                                                //     imageUrl: '${details['profile_photo']}',
                                                //     fit: BoxFit.cover,
                                                //     errorWidget: (context, url, error) {
                                                //       return Icon(Icons.person);
                                                //     },
                                                //   ),
                                                // ),
                                                ),
                                            SizedBox(
                                              width: 3.w,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '${details['student_name']}',
                                                    style: GoogleFonts.nunito(
                                                      color: tBlack,
                                                      fontSize: isTab(context)
                                                          ? 11.sp
                                                          : 14.sp,
                                                      fontWeight: FontWeight.w700,
                                                    ),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                  SizedBox(
                                                    height: 0.6.h,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        'roll_no'.tr + ': ',
                                                        style: GoogleFonts.nunito(
                                                          color: tGray,
                                                          fontSize: isTab(context)
                                                              ? 8.sp
                                                              : 9.sp,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      Text(
                                                        '${details['rool_number']}',
                                                        style: GoogleFonts.nunito(
                                                          color: tGray,
                                                          fontSize: isTab(context)
                                                              ? 8.sp
                                                              : 9.sp,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 8.0),
                                                child: details[
                                                            'student_face_registered'] !=
                                                        true
                                                    ? GestureDetector(
                                                        // onTap: () async {
                                                        //   //Perform liveness detection
                                                        //   var result =
                                                        //       await mncIdentifierFacePlugin
                                                        //           .startLivenessDetection();
                                                        //   print(
                                                        //       'Student: ${details['student_name']}');
                                                        //   print(result
                                                        //       ?.toJson()
                                                        //       .toString());
                                                        //
                                                        //   // Update the student's liveness result and refresh UI
                                                        //   setState(() {
                                                        //     details['livenessResult'] =
                                                        //         result;
                                                        //   });
                                                        // },
                                                        child: details[
                                                                    'livenessResult'] ==
                                                                null
                                                            ? Icon(
                                                                Icons.camera,
                                                                color: Colors.grey,
                                                                size: 35,
                                                              )
                                                            : Button2(
                                                                height: 4.6.h,
                                                                width: 25.w,
                                                                borderSide:
                                                                    BorderSide(
                                                                  color:
                                                                      tPrimaryColor,
                                                                ),
                                                                textcolor: tWhite,
                                                                color: tPrimaryColor,
                                                                bottonText: 'Submit',
                                                                onTap: (startLoading,
                                                                    stopLoading,
                                                                    btnState) async {
                                                                  startLoading();
                                                                  print("submitted");
                  
                                                                  // Extract image paths from detection result
                                                                  List<dynamic>?
                                                                      detectionResults =
                                                                      details['livenessResult']
                                                                          ?.detectionResult;
                                                                  if (detectionResults !=
                                                                      null) {
                                                                    // Extract image paths
                                                                    List<String>
                                                                        imagePaths =
                                                                        detectionResults
                                                                            .map((result) =>
                                                                                result
                                                                                    .imagePath)
                                                                            .toList()
                                                                            .cast<
                                                                                String>();
                                                                    print(
                                                                        "Image Paths: $imagePaths");
                                                                    print(details[
                                                                            'student_id']
                                                                        .toString());
                                                                    // Send all images in one request
                  
                                                                    var resNok;
                                                                    var response =
                                                                        await UserAPI
                                                                            .getRegisterStudent(
                                                                      context,
                                                                      details['student_id']
                                                                          .toString(), // Assuming you have student_id in details
                                                                      imagePaths, // Pass all image paths to the API
                                                                    );
                                                                    if (response !=
                                                                        null) {
                                                                      stopLoading();
                                                                      setState(() {
                                                                        registeredDetails =
                                                                            response;
                  
                                                                        print(
                                                                            'registeredDetails<<<<<<<.......>>>>>>>>>$registeredDetails');
                                                                        print(
                                                                            registeredDetails);
                                                                        showCustomDialog(
                                                                            context,
                                                                            registeredDetails['success'] ==
                                                                                    true
                                                                                ? registeredDetails[
                                                                                    'message']
                                                                                : registeredDetails[
                                                                                    'error']);
                                                                        getStudentsViewList();
                                                                      });
                                                                    } else {
                                                                      stopLoading();
                                                                      setState(() {
                                                                        resNok = response[
                                                                                'message'] ??
                                                                            'Unknown error';
                                                                        print(
                                                                            'errrorrrr heereee');
                                                                      });
                                                                    }
                                                                    print(
                                                                        "Response from API: $response");
                                                                  }
                                                                }),
                                                      ) 
                                                    : Container(
                                                        child: TextWidget(
                                                          text: '',
                                                          fontSize: 10.sp,
                                                          fontWeight: FontWeight.w500,
                                                          color: tgreen,
                                                        ),
                                                      )),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ));
                            }),
                        // GestureDetector(
                        //   onTap: () {
                        //     print(livenessResult!.detectionResult.length);
                        //     print(livenessResult?.toJson().toString());
                        //   },
                        //   child: Text(
                        //     livenessResult?.toJson().toString() ?? "Data still empty",
                        //     textAlign: TextAlign.center,
                        //   ),
                        // ),
                      ],
                    ),
                );
              }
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
