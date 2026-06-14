import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../../responsive.dart';
import 'student_details.dart';

class StudentSearch extends StatefulWidget {
  const StudentSearch({Key? key}) : super(key: key);

  @override
  State<StudentSearch> createState() => _StudentSearchState();
}

class _StudentSearchState extends State<StudentSearch> {
  final searchController = TextEditingController();

  List studentList = [];
  bool isGettingStudents = false;

  getSearchList(String value) async {
    studentList.clear();
    setState(() {
      isGettingStudents = true;
    });
    var studentListRes = await HomeScreenAPI().studentSearch(context, value);
    if (studentListRes['status'] == "OK") {
      log(studentListRes.toString());
      studentList = studentListRes['details'];
      setState(() {
        isGettingStudents = false;
      });
    } else {
      log(studentListRes.toString());
      setState(() {
        isGettingStudents = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getSearchList('');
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
            Estu.navigateBack(context);
          },
          child:  Container(
                      margin: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                        Images.ARROWLEFT,
                        color: tPrimaryColor,
                        scale: 4,
                      ))
        ),
        backgroundColor: tWhite,
        title: Text(
          'Search',
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 14.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      body: isGettingStudents
          ? Center(
              child: SpinKitThreeBounce(color: tPrimaryColor, size: 30),
            )
          : Column(
              children: [
                SizedBox(height: isTab(context) ? 1.h : 2.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(boxShadow: [tBoxShadow]),
                  child: TextFormField(
                    controller: searchController,
                    onEditingComplete: () {
                      getSearchList(searchController.text);
                    },
                    maxLines: 1,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5), width: 1.5),
                      ),
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5), width: 1.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5), width: 1.5),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5), width: 1.5),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5), width: 1.5),
                      ),
                      filled: true,
                      fillColor: tWhite,
                      isDense: true,
                      hintText: 'Search students',
                      hintStyle: TextStyle(
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          color: tGray),
                      prefixIcon: Image.asset(
                        Images.SEARCH,
                        scale: 3,
                      ),
                      // IconButton(
                      //     onPressed: () {},
                      //     icon: Icon(
                      //       Icons.search,
                      //       size: 35,
                      //       color: tGray,
                      //     ))
                    ),
                  ),
                ),
                SizedBox(height: 10),
                studentList.isEmpty
                    ? Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )
                    : Expanded(
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                          scrollDirection: Axis.vertical,
                          itemCount: studentList.length,
                          separatorBuilder: (context, index) {
                            return SizedBox(height: 10);
                          },
                          itemBuilder: (context, index) {
                            var details = studentList[index];
                            return GestureDetector(
                              onTap: () {
                                log(details.toString());
                                Estu.navigateTo(
                                  context,
                                  StudentDetails(studentDetails: details),
                                );
                              },
                              child: CardWidget(
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical:
                                              isTab(context) ? 0.5.h : 0.5.h,
                                          horizontal:
                                              isTab(context) ? 1.w : 1.w),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                                12.0), // Adjust the radius as needed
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
                                          ),
                                          // GestureDetector(
                                          //   onTap: () {
                                          //     // Estu.navigateTo(context, StudentProfile());
                                          //   },
                                          //   child: CircleAvatar(
                                          //     radius: 35,
                                          //     backgroundColor:
                                          //         Colors.transparent,
                                          //     // backgroundImage: NetworkImage(studentDetails['profile_photo'] ?? ''),
                                          //     child: CachedNetworkImage(
                                          //       imageUrl:
                                          //           '${details['profile_photo']}',
                                          //       errorWidget:
                                          //           (context, url, error) {
                                          //         return Icon(Icons.person);
                                          //       },
                                          //     ),
                                          //   ),
                                          // ),
                                          SizedBox(
                                            width: isTab(context) ? 2.w : 2.w,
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
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                SizedBox(
                                                  height: 0.3.h,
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
                                          ),
                                        ],
                                      ),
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
    );
  }
}
