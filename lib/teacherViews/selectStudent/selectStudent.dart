import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/studentProfile.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../responsive.dart';
import '../../api_services/teacherApiServices/dairyApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../../globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import '../../globalWidgets/teacherGlobalWidgets/snackBar.dart';
import '../../providers/teacherProviders/dairyProvider.dart';
import 'components/searchBarStudent.dart';

class SelectStudent extends StatefulWidget {
  final bool isFromDairy;
  final String classId;
  final String sectionId;
  final Function(String) submitDairyStudents;
  final Function(String) submitAssignmentStudents;
  final Function(bool) enableAllStudents;
  final getDetails;

  SelectStudent({
    required this.classId,
    required this.sectionId,
    required this.submitDairyStudents,
    required this.enableAllStudents,
    required this.isFromDairy,
    required this.submitAssignmentStudents,
    required this.getDetails,
  });

  @override
  State<SelectStudent> createState() => _SelectStudentState();
}

class _SelectStudentState extends State<SelectStudent> {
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
      print(studentList);
      print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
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
      
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        leading: LeadingIcon(),
        backgroundColor: tWhite,
        title: Text(
          'Select students',
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 12.sp : 14.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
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
                        ? ListView.builder(
                            itemCount: 5,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  margin: EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16.0),
                                  width: double.infinity,
                                  height: 10.h,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadiusDirectional.only(
                                        bottomStart: Radius.circular(6),
                                        topStart: Radius.circular(6),
                                        topEnd: Radius.circular(6),
                                        bottomEnd: Radius.circular(6)),
                                  ),
                                ),
                              );
                            },
                          )
                        : Consumer<DairyProvider>(
                            builder: (context, provider, _) {
                              log('selected student list' +
                                  provider.selectedStudentList.toString());
                              return provider.studentsList.isEmpty
                                  ? Center(
                                      child: Text('No data Found'),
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
                                                                  'student_name']??
                                                                    '',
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
                                                          studentDetails['rool_number'] != null && studentDetails['rool_number'].toString().isNotEmpty
    ? Text(
        "Roll Number : " + studentDetails['rool_number'],
        style: GoogleFonts.nunito(
          color: tGray,
          fontSize: isTab(context) ? 8.sp : 9.sp,
          fontWeight: FontWeight.w500,
        ),
      )
    : Text(
        "Roll Number :",
        style: GoogleFonts.nunito(
          color: tGray,
          fontSize: isTab(context) ? 8.sp : 9.sp,
          fontWeight: FontWeight.w500,
        ),
      )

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
              widget.enableAllStudents(select);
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
                  widget.enableAllStudents(select);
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
                List result = dairyProvider.selectedStudentList
                    .where((element) => element['status'] == true)
                    .toList();
                List selectedStudentIdList = [];
                for (int i = 0; i < result.length; i++) {
                  selectedStudentIdList.add(result[i]['student_id']);
                }
                String studentsValue = selectedStudentIdList.join(',');
                if (studentsValue.isEmpty) {
                  log('studentsValue $studentsValue');
                  if (select) {
                    if (widget.isFromDairy) {
                      widget.submitDairyStudents(studentsValue);
                    } else {
                      widget.submitAssignmentStudents(studentsValue);
                    }
                    Estu.navigateBack(context);
                  } else {
                    GlobalSnackBar.showSnackBar(
                        context, 'Please select students');
                  }
                } else {
                  log('studentsValue $studentsValue');
                  if (widget.isFromDairy) {
                    widget.submitDairyStudents(studentsValue);
                  } else {
                    widget.submitAssignmentStudents(studentsValue);
                  }
                  Estu.navigateBack(context);
                }
              },
            ),
          ),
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
