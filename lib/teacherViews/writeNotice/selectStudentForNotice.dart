import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/dairyApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/snackBar.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/dairyProvider.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/studentProfile.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/selectStudent/components/searchBarStudent.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalAppbar.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';

class SelectStudentFromNotice extends StatefulWidget {
  final String classId;
  final String sectionId;
  final title;
  final description;
  final expiryDate;

  SelectStudentFromNotice({
    required this.classId,
    required this.sectionId,
    this.title,
    this.description,
    this.expiryDate,
  });

  @override
  State<SelectStudentFromNotice> createState() =>
      _SelectStudentFromNoticeState();
}

class _SelectStudentFromNoticeState extends State<SelectStudentFromNotice> {
  DairyProvider dairyProvider = DairyProvider();

  @override
  void initState() {
    super.initState();
    dairyProvider = Provider.of<DairyProvider>(context, listen: false);
    getDairyDetails();
    log('dfewfwewwdqwwewevwwecweve');
  }

  List studentList = [];
  bool isGettingStudents = false;

  getDairyDetails() async {
    setState(() {
      isGettingStudents = true;
    });
    var studentListRes = await DairyApi().getStudentDetailsBySectionAndClass(
        context, widget.classId, widget.sectionId);
    if (studentListRes['status'] == "OK") {
      log(studentListRes.toString());
      dairyProvider.studentsList = studentListRes['details'];
      studentList = studentListRes['details'];
      dairyProvider.selectedStudentList.clear();
      for (int i = 0; i < dairyProvider.studentsList.length; i++) {
        Map<String, dynamic> map = {
          'student_id': '${dairyProvider.studentsList[i]['student_id']}',
          'status': false,
        };
        dairyProvider.selectedStudentList.add(map);
      }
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

  bool select = false;
  bool isSelectAllStudents = false;
  @override
  Widget build(BuildContext context) {
    // final _dairyProvider = Provider.of<DairyProvider>(context,listen: true);
    return Scaffold(
      backgroundColor: tWhite,
      appBar: globalAppBar(context, 'Select students'.tr),
      //  appBar: AppBar(

      //   centerTitle: true,
      //   leading: GestureDetector(
      //     onTap: () {
      //       Estu.navigateBack(context);
      //     },
      //     child: Container(
      //       margin: EdgeInsets.all(12),
      //       decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(4),
      //           border: Border.all(color: tGray, width: 1)),
      //       child: Icon(
      //         Icons.keyboard_arrow_left,
      //         color: tBlack,
      //         size: isTab(context) ? 20 : 30,
      //       ),
      //     ),
      //   ),
      //   backgroundColor: tWhite,
      //   title: Text(
      //     'Select students',
      //     style: GoogleFonts.nunito(
      //         color: tBlack,
      //         fontSize: isTab(context) ? 12.sp : 14.sp,
      //         fontWeight: FontWeight.w600),
      //   ),
      // ),
      body: Column(
        children: [
          SizedBox(height: 2.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Consumer<DairyProvider>(builder: (context, provider, _) {
              return SearchBarStudent(
                getSearch: provider.searchDairyStudentsList,
                intaialText: provider.searchKey,
                searchList: studentList,
                getSort: showSortBottomSheet,
              );
            }),
          ),
          SizedBox(height: 1.h),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                child: Column(
                  children: [
                    // FutureBuilder<StudentListModel>(
                    //   builder: (context, snapshot) {
                    //     if (snapshot.connectionState != ConnectionState.done) {
                    //       log('dfewfwewwdqwwewevwwecweve fasfasfas');
                    //       return Center(
                    //         child: SpinKitThreeBounce(
                    //           color: tPrimaryColor,
                    //           size: 30,
                    //         ),
                    //       );
                    //     }
                    //     if (snapshot.hasError) {
                    //       log(' snapshot.hasError >>  ${snapshot.error}');
                    //       return Center(child: Text('Something went wrong'));
                    //     }
                    //     if (snapshot.hasData) {
                    //       log('dfewfwewwdqwwewevwwecweve');
                    //       List<StudenListDetails> studentList = snapshot.data!.details;
                    isGettingStudents
                        ? SpinKitThreeBounce(
                            size: 30,
                            color: tPrimaryColor,
                          )
                        : Consumer<DairyProvider>(
                            builder: (context, provider, _) {
                              log('selected student listttt' +
                                  provider.selectedStudentList.toString());
                              return provider.studentsList.isEmpty
                                  ? Center(
                                      child: Lottie.asset(
                                        Images.NO_DATA_LOTTIE,
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: provider.studentsList.length,
                                      scrollDirection: Axis.vertical,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        var studentDetails =
                                            provider.studentsList[index];
                                        return Padding(
                                          padding:
                                              EdgeInsets.symmetric(vertical: 5),
                                          child: CardWidget(
                                            child: Column(
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 0.5.h,
                                                      horizontal: 1.w),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          Estu.navigateTo(
                                                              context,
                                                              StudentProfile(
                                                                  studentDetails:
                                                                      studentDetails));
                                                        },
                                                        child: CircleAvatar(
                                                          radius: 35,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          // backgroundImage: NetworkImage(studentDetails['profile_photo'] ?? ''),
                                                          child:
                                                              CachedNetworkImage(
                                                            imageUrl:
                                                                studentDetails[
                                                                        'profile_photo'] ??
                                                                    '',
                                                            errorWidget:
                                                                (context, url,
                                                                    error) {
                                                              return Icon(
                                                                  Icons.person);
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 2.w,
                                                      ),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              studentDetails[
                                                                  'student_name'],
                                                              style: GoogleFonts
                                                                  .nunito(
                                                                color: tBlack,
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 11.sp
                                                                    : 14.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                              maxLines: 2,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            SizedBox(
                                                              height: 0.3.h,
                                                            ),
                                                            Text(
                                                              studentDetails[
                                                                  'rool_number'],
                                                              style: GoogleFonts
                                                                  .nunito(
                                                                color: tGray,
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 8.sp
                                                                    : 9.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Spacer(),
                                                      Transform.scale(
                                                        scale: 1.2,
                                                        child: Checkbox(
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          2)),
                                                          side:
                                                              MaterialStateBorderSide
                                                                  .resolveWith(
                                                            (Set<MaterialState>
                                                                states) {
                                                              if (states.contains(
                                                                  MaterialState
                                                                      .selected)) {
                                                                return BorderSide(
                                                                  width: 1.5,
                                                                  color:
                                                                      tPrimaryColor,
                                                                );
                                                              }
                                                              return BorderSide(
                                                                width: 1.5,
                                                                color:
                                                                    tPrimaryColor,
                                                              );
                                                            },
                                                          ),
                                                          checkColor:
                                                              tPrimaryColor,
                                                          activeColor: tWhite,
                                                          value: provider.getStudentSelectedStatus(
                                                              studentDetails[
                                                                      'student_id']
                                                                  .toString(),
                                                              isSelectAllStudents),
                                                          onChanged:
                                                              (bool? value) {
                                                            print(value);
                                                            print(
                                                                'isSelectAllStudents');
                                                            print(
                                                                isSelectAllStudents);
                                                            print(
                                                                'isSelectAllStudents');

                                                            provider.changeStudentStatus(
                                                                studentDetails[
                                                                        'student_id']
                                                                    .toString(),
                                                                value!,
                                                                isSelectAllStudents);
                                                          },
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
                                    );
                            },
                          ),

                    //     } else {
                    //       return Center(
                    //         child: Text('No data Found'),
                    //       );
                    //     }
                    //   },
                    // ),

                    // SizedBox(
                    //   height: 2.h,
                    // ),
                  ],
                ),
              ),
            ),
          ),
          ListTile(
            onTap: () {
              setState(() {
                select = !select;
                isSelectAllStudents = !isSelectAllStudents;
              });
            },
            leading: Transform.scale(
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
                  borderRadius: BorderRadius.all(Radius.circular(3)),
                ),
                value: select,
                onChanged: (bool? value) {
                  setState(() {
                    select = value!;
                    isSelectAllStudents = value;
                  });
                },
              ),
            ),
            horizontalTitleGap: 0,
            title: Text(
              "Send to all students",
              style: GoogleFonts.nunito(
                color: tBlack,
                fontSize: isTab(context) ? 8.sp : 12.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(
            height: 1.h,
          ),
          Container(
            height: isTab(context) ? 70 : 50,
            width: 50.w,
            child: Button2(
              borderSide: BorderSide(
                color: tPrimaryColor,
              ),
              color: tPrimaryColor,
              textcolor: tWhite,
              bottonText: 'Submit',
              onTap: (startLoading, stopLoading, btnState) async {
                startLoading();
                List result = dairyProvider.selectedStudentList
                    .where((element) => element['status'] == true)
                    .toList();
                List selectedStudentIdList = [];
                for (int i = 0; i < result.length; i++) {
                  selectedStudentIdList.add(result[i]['student_id']);
                }
                String studentsValue = selectedStudentIdList.join(',');

                if (studentsValue.isEmpty) {
                  stopLoading();
                  GlobalSnackBar.showSnackBar(
                      context, 'Please select students');

                  // Show a popup dialog
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                            backgroundColor: tWhite,
                        title: Text('No Students Found'),
                        content: Text('Please select at least one student.'),
                        actions: [
                          TextButton(
                            child: Text('OK'),
                            onPressed: () {
                              Navigator.of(context).pop(); // Close the dialog
                            },
                          ),
                        ],
                      );
                    },
                  );
                } else {
                  log('studentsValue $studentsValue');
                  Map<String, String> params = {
                    'title': widget.title.toString(),
                    'description': widget.description.toString(),
                    'expiry_date': widget.expiryDate.toString(),
                    'send_all': select.toString(),
                    'selected_student_id': studentsValue.toString()
                  };
                  var res = await DairyApi().writeNotice(context, params);
                  if (res['status'] == "OK") {
                    stopLoading();
                    Estu.forceNavigateTo(
                        context,
                        BottomNavigation(
                          tabIndexId: 0,
                        ));
                  } else {
                    stopLoading();
                    GlobalSnackBar.showSnackBar(
                        context, 'Notice submitted Failed');
                  }
                }
              },
            ),
          ),

          // Container(
          //   height: isTab(context) ? 70 : 50,
          //   width: 50.w,
          //   child: Button2(
          //     borderSide: BorderSide(
          //       color: tPrimaryColor,
          //     ),
          //     color: tPrimaryColor,
          //     textcolor: tWhite,
          //     bottonText: 'Submit',
          //     onTap: (startLoading, stopLoading, btnState) async {
          //       startLoading();
          //       List result = dairyProvider.selectedStudentList
          //           .where((element) => element['status'] == true)
          //           .toList();
          //       List selectedStudentIdList = [];
          //       for (int i = 0; i < result.length; i++) {
          //         selectedStudentIdList.add(result[i]['student_id']);
          //       }
          //       String studentsValue = selectedStudentIdList.join(',');
          //       if (studentsValue.isEmpty) {
          //         log('studentsValue $studentsValue');
          //         if (select) {
          //           Map<String, String> params = {
          //             'title': widget.title.toString(),
          //             'description': widget.description.toString(),
          //             'expiry_date': widget.expiryDate.toString(),
          //             'send_all': select.toString(),
          //             'selected_student_id': studentsValue.toString()
          //           };
          //           var res = await DairyApi().writeNotice(context, params);
          //           if (res['status'] == "OK") {
          //             Estu.forceNavigateTo(context, HomePageView());
          //           } else {
          //             -stopLoading();
          //             GlobalSnackBar.showSnackBar(
          //                 context, 'Notice submitted Failed');
          //           }
          //         } else {
          //           stopLoading();

          //           GlobalSnackBar.showSnackBar(
          //               context, 'Please select students');
          //         }
          //       } else {
          //         log('studentsValue $studentsValue');
          //         Map<String, String> params = {
          //           'title': widget.title.toString(),
          //           'description': widget.description.toString(),
          //           'expiry_date': widget.expiryDate.toString(),
          //           'send_all': select.toString(),
          //           'selected_student_id': studentsValue.toString()
          //         };
          //         var res = await DairyApi().writeNotice(context, params);
          //         if (res['status'] == "OK") {
          //           stopLoading();
          //           print(res);
          //           print(
          //               ">.................................................................");
          //           Estu.forceNavigateTo(context, HomePageView());
          //         } else {
          //           stopLoading();

          //           GlobalSnackBar.showSnackBar(
          //               context, 'Notice submitted Failed');
          //         }
          //       }
          //     },
          //   ),
          // ),
          SizedBox(
            height: 2.h,
          ),
        ],
      ),
    );
  }

  showSortBottomSheet() {
    return showModalBottomSheet(
      // isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (ctx) {
        final attendenceProvider = Provider.of<DairyProvider>(ctx);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20),
            Text(
              'Sort Options',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ListTile(
              onTap: () {
                Estu.navigateBack(context);
                attendenceProvider.getSortDetails('RollNumber');
              },
              title: Text('By Role number'),
            ),
            ListTile(
              onTap: () {
                Estu.navigateBack(context);
                attendenceProvider.getSortDetails('Alphabet');
              },
              title: Text('By Name'),
            ),
            SizedBox(height: 20),
          ],
        );
      },
    );
  }
}
