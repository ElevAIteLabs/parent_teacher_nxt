import 'package:NXT_School_managment_teacher_parent/globalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/models/teacherModels/ClassAttendencelistModel.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../selectStudent/components/searchBarStudent.dart';

class ShowTotalAttendence extends StatefulWidget {
  const ShowTotalAttendence({Key? key, this.nextClassDetails});
  final nextClassDetails;
  @override
  State<ShowTotalAttendence> createState() => _ShowTotalAttendenceState();
}

class _ShowTotalAttendenceState extends State<ShowTotalAttendence> {
  List<bool> isPressed = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];
  List<String> studentName = <String>[
    'Avinash',
    'Manikanta',
    'Vamsi',
    'Gopi',
    'Chandu',
    'Pavan',
    'Sai',
    'Nihil'
  ];
  bool isChecked = false;
  late Future<ClassAttendenceListModel> classAttendenceApi;
  @override
  void initState() {
    classAttendenceApi = HomeScreenAPI().getStudentClassAttendenceListModel(
        context,
        widget.nextClassDetails['subject_timetable_id'].toString(),
        '',
        '',
        '',
        '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w),
      child: Column(
        children: [
          SizedBox(
            height: 1.h,
          ),
          SearchBarStudent(
            getSearch: () {},
            getSort: () {},
            intaialText: '',
            searchList: [],
          ),
          SizedBox(
            height: 1.h,
          ),
          Row(
            children: [
              Transform.scale(
                scale: 1.3,
                child: Checkbox(
                  side: MaterialStateBorderSide.resolveWith(
                    (Set<MaterialState> states) {
                      if (states.contains(MaterialState.selected)) {
                        return BorderSide(width: 1.5, color: tPrimaryColor);
                      }
                      return BorderSide(width: 1.5, color: tPrimaryColor);
                    },
                  ),
                  checkColor: tPrimaryColor,
                  activeColor: tWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(2)),
                  ),
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
              ),
              InkWell(
                onTap: () {
                  if (isChecked == true) {
                    isChecked = false;
                  } else {
                    isChecked = true;
                  }
                  setState(() {});
                },
                child: Text(
                  "Select all students present",
                  style: GoogleFonts.nunito(
                    color: tBlack,
                    fontSize: isTab(context) ? 8.sp : 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 1.h,
          ),
          Container(
            height: MediaQuery.of(context).size.height / 1.7,
            child: FutureBuilder<ClassAttendenceListModel>(
              future: classAttendenceApi,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return Align(
                      alignment: Alignment.center,
                      child: SpinKitThreeBounce(
                        color: tPrimaryColor,
                        size: 30.0,
                      ));
                }
                if (snapshot.hasError) {
                  print('Error of categoriess doctors ' +
                      snapshot.error.toString());
                }
                if (snapshot.hasData) {
                  return ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemCount: snapshot.data!.details.length,
                      scrollDirection: Axis.vertical,
                      itemBuilder: (ctx, index) {
                        var studentDetailsList = snapshot.data!.details[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 0.7.h),
                          child: CardWidget(
                            child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 0.5.h, horizontal: 1.h),
                                decoration: BoxDecoration(
                                    color: tWhite,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8))),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(30),
                                      child: Container(
                                        width: isTab(context) ? 250 : 15.w,
                                        height: isTab(context) ? 250 : 8.h,
                                        child: CachedNetworkImage(
                                          imageUrl: studentDetailsList
                                              .studentDetails.profilePhoto,
                                          fit: BoxFit.fill,
                                          progressIndicatorBuilder: (context,
                                                  url, downloadProgress) =>
                                              SpinKitThreeBounce(
                                            size: 10,
                                            color: tSecondaryColor,
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Image.asset(
                                            Images.PROFILE,
                                            scale: 3.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 1.h,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            studentDetailsList
                                                .studentDetails.studentName,
                                            style: GoogleFonts.nunito(
                                              color: tBlack,
                                              fontSize:
                                                  isTab(context) ? 9.sp : 13.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 1.h,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                "roll_no".tr + " : ",
                                                style: GoogleFonts.nunito(
                                                  color: tGray,
                                                  fontSize: isTab(context)
                                                      ? 6.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              Text(
                                                studentDetailsList
                                                    .studentDetails.roolNumber
                                                    .toString(),
                                                style: GoogleFonts.nunito(
                                                  color: tGray,
                                                  fontSize: isTab(context)
                                                      ? 6.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Spacer(),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          isPressed[index] = !isPressed[index];
                                        });
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 0.9.h, horizontal: 4.w),
                                        decoration: BoxDecoration(
                                          color: (index == 2)
                                              ? null
                                              : !isPressed[index]
                                                  ? tPrimaryColor
                                                  : tWhite,
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5)),
                                          border: (index == 2)
                                              ? null
                                              : Border.all(
                                                  width: 2,
                                                  color: tPrimaryColor,
                                                ),
                                        ),
                                        child: Text(
                                          'P',
                                          style: GoogleFonts.nunito(
                                            color: isPressed[index]
                                                ? tPrimaryColor
                                                : tWhite,
                                            fontSize:
                                                isTab(context) ? 10.sp : 15.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: (index == 2) ? null : 3.w,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          isPressed[index] = !isPressed[index];
                                        });
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 0.9.h, horizontal: 4.w),
                                        decoration: BoxDecoration(
                                            color: (index == 2)
                                                ? isPressed[index]
                                                    ? tPrimaryColor
                                                    : tWhite
                                                : isPressed[index]
                                                    ? Colors.red
                                                    : tWhite,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(5)),
                                            border: Border.all(
                                                width: 2,
                                                color: (index == 2)
                                                    ? tPrimaryColor
                                                    : Colors.red)),
                                        child: (index == 2)
                                            ? Text(
                                                'P',
                                                style: GoogleFonts.nunito(
                                                  color: isPressed[index]
                                                      ? tWhite
                                                      : tPrimaryColor,
                                                  fontSize: isTab(context)
                                                      ? 10.sp
                                                      : 15.sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              )
                                            : Text(
                                                "A",
                                                style: GoogleFonts.nunito(
                                                  color: isPressed[index]
                                                      ? tWhite
                                                      : Colors.red,
                                                  fontSize: isTab(context)
                                                      ? 10.sp
                                                      : 15.sp,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                  ],
                                )),
                          ),
                        );
                      });
                } else {
                  return Center(
                    child: Lottie.asset(
                      Images.NO_DATA_LOTTIE,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<dynamic> Bottomsheet(BuildContext context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: tWhite,
          content: GestureDetector(
            onTap: () {
              setState(() {});
            },
            child: Container(
              height: 28.h,
              width: 85.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // FlutterLogo(
                  //   size: 150,
                  // ),
                  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Text(
                      "are_you_sure_this_student_is_present_today".tr,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.nunito(
                          fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: 4.h,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: isTab(context) ? 6.h : 6.h,
                          width: 20.w,
                          child: Button(
                              borderSide: BorderSide(
                                color: tred,
                              ),
                              color: tred,
                              textcolor: tWhite,
                              bottonText: 'No',
                              onTap:
                                  (startLoading, stopLoading, btnState) async {
                                Navigator.of(context).pop();
                              }),
                        ),
                        SizedBox(
                          width: isTab(context) ? 4 : 8.w,
                        ),
                        Container(
                          height: isTab(context) ? 6.h : 6.h,
                          width: 20.w,
                          child: Button(
                              borderSide: BorderSide(
                                color: tPrimaryColor,
                              ),
                              color: tPrimaryColor,
                              textcolor: tWhite,
                              bottonText: 'Yes',
                              onTap:
                                  (startLoading, stopLoading, btnState) async {
                                Navigator.of(context).pop();
                                // startLoading();
                              }),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
