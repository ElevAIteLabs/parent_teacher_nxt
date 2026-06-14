import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../globalWidgets/teacherGlobalWidgets/button.dart';
import '../../../responsive.dart';
import '../../childAssessedProfile/child_assessed_profile.dart';

class ChildAssessmentBody extends StatefulWidget {
  const ChildAssessmentBody({Key? key}) : super(key: key);

  @override
  State<ChildAssessmentBody> createState() => _ChildAssessmentBodyState();
}

class _ChildAssessmentBodyState extends State<ChildAssessmentBody> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(_scrollListener);
    // getMeritStudents();
    getStudentList();
    searchController = TextEditingController();
    attendanceController = TextEditingController();
    disciplineController = TextEditingController();
    totalController = TextEditingController();
  }

  List<TextEditingController> controllers = [];
  List list = [];

  // ignore: non_constant_identifier_names
  List score_categories = ['Marks', 'Attendance', 'Discipline'];
  ScrollController _scrollController = ScrollController();
  late TextEditingController searchController;
  late TextEditingController attendanceController;
  late TextEditingController disciplineController;
  late TextEditingController totalController;

  List data = [];
  var dataNOK;
  var totalPage;
  var currentPage;
  var search;
  int page = 0;

  var meritData;
  var meritDataNOK;

  // getMeritStudents() async {
  //   var res = await UserAPI().getMeritStu(context);
  //   if (res['status'] == 'OK') {
  //     setState(() {
  //       meritData = res['details'];
  //       print(meritData);
  //     });
  //   } else {
  //     setState(() {
  //       meritDataNOK = res['status'];
  //       print(meritDataNOK);
  //     });
  //   }
  // }

  getStudentList() async {
    var params = {
      "page": page.toString(),
      "search": search == null ? "" : search.toString(),
    };
    try {
      log("params - ${params.toString()}");
      var response =
          await UserAPI().getChildAssessmentStudentList(context, params);
      if (response['status'] == "OK") {
        setState(() {
          data.addAll(response['details']);
          totalPage = response['total_pages'];
          currentPage = response['current_page'];
        });

        log("RESPONSE - ${response.toString()}");
      } else {
        setState(() {
          dataNOK = response['status'].toString();
          data.clear();
        });
        log("RESPONSE - ${response.toString()}");
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  _scrollListener() {
    if (_scrollController.offset >=
            _scrollController.position.maxScrollExtent &&
        !_scrollController.position.outOfRange) {
      log(_scrollController.position.toString());
      if (currentPage < totalPage) {
        // if (currentPage == totalPages - 1) {
        log(page.toString());
        log(totalPage.toString());
        setState(() {
          log('Api reHitted');
          page++;
          log(page.toString());
          getStudentList();
        });
      }
    }
  }

  var meritUpdateData;
  var meritUpdateNOK;
  String errorMessage = '';
  String error = '';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: isTab(context) ? 5.h : 5.h,
                  decoration: BoxDecoration(
                      boxShadow: [tBoxShadow],
                      color: tWhite,
                      borderRadius: BorderRadius.all(Radius.circular(6))),
                  child: TextFormField(
                    maxLines: 1,
                    textInputAction: TextInputAction.search,
                    controller: searchController,
                    onFieldSubmitted: (value) {
                      setState(() {
                        data.clear();
                        dataNOK = null;
                        page = 0;
                        search = value.toString();
                        getStudentList();
                      });
                    },
                    decoration: InputDecoration(
                      // ignore: unnecessary_null_comparison
                      suffixIcon: searchController.text == null ||
                              searchController.text.isEmpty
                          ? null
                          : InkWell(
                              onTap: () {
                                setState(() {
                                  data.clear();
                                  totalPage = null;
                                  page = 0;
                                  currentPage = null;
                                  search = null;
                                  searchController.clear();
                                  dataNOK = null;
                                  getStudentList();
                                  // getMeritStudents();
                                });
                              },
                              child: Icon(
                                Icons.clear,
                                color: tred,
                              ),
                            ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5),
                            width: isTab(context) ? 1.5 : 1.5),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          vertical: isTab(context) ? 10 : 10,
                          horizontal: isTab(context) ? 12 : 12),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5),
                            width: isTab(context) ? 1.5 : 1.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5),
                            width: isTab(context) ? 1.5 : 1.5),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5),
                            width: isTab(context) ? 1.5 : 1.5),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                            color: tWhite.withOpacity(0.5),
                            width: isTab(context) ? 1.5 : 1.5),
                      ),
                      filled: true,
                      fillColor: tWhite,
                      isDense: true,
                      hintText: 'Search student name',
                      hintStyle: GoogleFonts.nunito(
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          color: tGray),
                      prefixIcon: Image.asset(
                        Images.SEARCH,
                        scale: isTab(context) ? 2 : 4,
                      ),
                    ),
                  ),
                ),
              ),
              // SizedBox(
              //   width: isTab(context) ? 2.w : 2.w,
              // ),
              // InkWell(
              //   onTap: () {},
              //   child: Container(
              //     padding: EdgeInsets.symmetric(vertical: isTab(context) ? 0.1.h : 0.6.h, horizontal: isTab(context) ? 1.5.w : 2.5.w),
              //     decoration: BoxDecoration(color: tWhite, borderRadius: BorderRadius.circular(6), boxShadow: [tBoxShadow]),
              //     child: Row(
              //       children: [
              //         Image.asset(
              //           Images.ARROWDOWN,
              //           scale: isTab(context) ? 3 : 4,
              //         ),
              //         SizedBox(
              //           width: isTab(context) ? 2.w : 1.w,
              //         ),
              //         Column(
              //           children: [
              //             Text(
              //               'A',
              //               style: TextStyle(color: tBlack, fontSize: isTab(context) ? 7.sp : 8.sp, fontWeight: FontWeight.w600),
              //             ),
              //             SizedBox(
              //               height: isTab(context) ? 0.1.h : 0.1.h,
              //             ),
              //             Text(
              //               'Z',
              //               style: TextStyle(color: tBlack, fontSize: isTab(context) ? 7.sp : 8.sp, fontWeight: FontWeight.w600),
              //             ),
              //             SizedBox(
              //               height: isTab(context) ? 0.5.h : 0.5.h,
              //             ),
              //           ],
              //         ),
              //       ],
              //     ),
              //   ),
              // )
            ],
          ),
          SizedBox(
            height: 3.h,
          ),
          Text(
            'Select Student',
            style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 15.sp : 14.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: 2.h,
          ),
          dataNOK == "NOK"
              ? Center(
                  child: Lottie.asset(
                    Images.NO_DATA_LOTTIE,
                  ),
                )
              : data.isEmpty
                  ? ListView.builder(
                      itemCount: 3,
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
                  : Expanded(
                      child: ListView.builder(
                        itemCount: data.length,
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        // physics: ScrollPhysics(),
                        controller: _scrollController,
                        itemBuilder: (BuildContext context, int index) {
                          if (index == data.length) {
                            return Center(child: CircularProgressIndicator());
                          }
                          if (errorMessage.isNotEmpty)
                            Positioned.fill(
                              child: Container(
                                color: tSecondaryColor,
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: Text(
                                      errorMessage,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18.0,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          var studentData = data[index];
                          return index == data.length
                              ? Center(
                                  child: CircularProgressIndicator(
                                      color: tPrimaryColor))
                              : Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: GestureDetector(
                                    onTap: (() {
                                      setState(() {
                                        totalController.clear();
                                      });
                                      showModalBottomSheet(
                                        // isDismissible: true,
                                        // enableDrag: false,
                                        isScrollControlled: true,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(20),
                                              topLeft: Radius.circular(20)),
                                        ),
                                        context: context,
                                        builder: (BuildContext context) {
                                          return childAssessmentBottomsheet(
                                              studentData, () {
                                            setState(() {
                                              data.clear();
                                              totalPage = null;
                                              page = 0;
                                              currentPage = null;
                                              search = null;
                                              searchController.clear();
                                              dataNOK = null;
                                              getStudentList();
                                            });
                                          });
                                        },
                                      );
                                    }),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: tWhite,
                                        boxShadow: [
                                          BoxShadow(
                                            color: tGray.withOpacity(0.1),
                                            blurRadius: 2,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.0, vertical: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: <Widget>[
                                            CircleAvatar(
                                              minRadius: 25,
                                              backgroundColor: tWhite,
                                              backgroundImage: NetworkImage(
                                                  (studentData['profile_photo']
                                                                  ?.isNotEmpty ==
                                                              true
                                                          ? studentData[
                                                              'profile_photo']
                                                          : null) ??
                                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR00x8y6J2m1hzL7yO4vI2DHoJXQg8NEKS3iQVmfV1UzA&s"),
                                            ),
                                            SizedBox(
                                              width: 1.w,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.7,
                                                  child: Text(
                                                    studentData['student_name'] ==
                                                            null
                                                        ? "STUDENT"
                                                        : studentData[
                                                            'student_name'],
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.left,
                                                    style: GoogleFonts.nunito(
                                                      color: tBlackShade,
                                                      fontSize: isTab(context)
                                                          ? 14.sp
                                                          : 13.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 1.w,
                                                ),
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.7,
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        'Roll no :  ',
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 11.sp
                                                                  : 9.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      Text(
                                                        '${studentData['rool_number'] == null ? "N/A" : studentData['rool_number']}',
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tGray,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 11.sp
                                                                  : 9.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                        },
                      ),
                    ),
        ],
      ),
    );
  }

  childAssessmentBottomsheet(studentData, loadData) {
    return WillPopScope(
      onWillPop: () async {
        list.clear();
        totalController.clear();
        controllers.clear();
        setState(() {
          error = '';
          loadData();
        });
        Navigator.pop(context);
        return false;
      },
      child: StatefulBuilder(builder: (context, setState) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: FractionallySizedBox(
            // Use FractionallySizedBox
            heightFactor: 0.5, // Set the height factor to 70%
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: UpdateMeritWidget(
                  studentData: studentData,
                  loadData: loadData,
                )
                // Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     mainAxisSize: MainAxisSize.min,
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Text(
                //             studentData['student_name'] == null ? "STUDENT" : studentData['student_name'],
                //             style: GoogleFonts.nunito(
                //               color: tPrimaryColor,
                //               fontSize: isTab(context) ? 16.sp : 15.sp,
                //               fontWeight: FontWeight.w700,
                //             ),
                //           ),
                //           GestureDetector(
                //             onTap: (() {
                //               list.clear();
                //               totalController.clear();

                //               controllers.clear();
                //               setState(() {
                //                 error = '';
                //                 loadData();
                //               });
                //               // getStudentList();
                //               Navigator.pop(context);
                //             }),
                //             child: Image.asset(
                //               Images.CLOSE,
                //               scale: 5,
                //             ),
                //           )
                //         ],
                //       ),
                //       Text(
                //         'Roll no : ${studentData['rool_number'] == null ? "N/A" : studentData['rool_number']}',
                //         style: GoogleFonts.nunito(
                //           color: tGray,
                //           fontSize: 9.sp,
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
                //       SizedBox(
                //         height: 1.h,
                //       ),
                //       Column(
                //         children: [
                //           ListView.builder(
                //             shrinkWrap: true,
                //             physics: NeverScrollableScrollPhysics(),
                //             itemCount: meritData[0]['merit_details'].length,
                //             itemBuilder: (context, index) {
                //               controllers.add(TextEditingController());
                //               var meritD = meritData[0]['merit_details'][index];
                //               controllers[index].text = studentData['merit_scores']['marks_scored'].toString();
                //               return Column(
                //                 children: [
                //                   Container(
                //                     decoration: ShapeDecoration(
                //                       color: Color.fromRGBO(36, 132, 58, 0.1),
                //                       shape: RoundedRectangleBorder(
                //                         borderRadius: BorderRadius.circular(16),
                //                       ),
                //                     ),
                //                     child: Padding(
                //                       padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
                //                       child: Row(
                //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //                         children: [
                //                           Text(
                //                             meritD['name'],
                //                             style: GoogleFonts.nunito(
                //                               color: tGray,
                //                               fontSize: isTab(context) ? 13.sp : 12.sp,
                //                               fontWeight: FontWeight.w700,
                //                             ),
                //                           ),
                //                           Container(
                //                             width: 30.w,
                //                             decoration: ShapeDecoration(
                //                               color: tWhite,
                //                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                //                             ),
                //                             child: Padding(
                //                               padding: EdgeInsets.symmetric(
                //                                 horizontal: 8.0,
                //                               ),
                //                               child: Row(
                //                                 mainAxisAlignment: MainAxisAlignment.start,
                //                                 crossAxisAlignment: CrossAxisAlignment.center,
                //                                 children: [
                //                                   Container(
                //                                     width: 14.w,
                //                                     height: 4.h,
                //                                     child: TextFormField(
                //                                       controller: controllers[index],
                //                                       onChanged: (name) async {
                //                                         int enteredValue = int.tryParse(name) ?? 0;
                //                                         if (enteredValue > int.parse(meritD['max_marks'].toString())) {
                //                                           setState(() {
                //                                             controllers[index].clear();
                //                                           });
                //                                         } else {
                //                                           var param = {
                //                                             "merit_id": meritD['id'].toString(),
                //                                             "student_id": studentData['student_id'].toString(),
                //                                             "marks": controllers[index].text.toString(),
                //                                           };
                //                                           var response = await UserAPI().updateMerit(context, param);
                //                                           log(response.toString());
                //                                           if (response['status'] == 'OK') {
                //                                             setState(() {
                //                                               meritUpdateData = response["details"];
                //                                               error = '';
                //                                               totalController.text = response['average'].toString();
                //                                               loadData();
                //                                             });
                //                                             log("UPDATE DATA ${response.toString()}");
                //                                           } else {
                //                                             ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                //                                               content: Text(response["error"].toString()),
                //                                               duration: Duration(seconds: 1),
                //                                             ));
                //                                             setState(() {
                //                                               meritUpdateNOK = response["status"];
                //                                               error = response["error"];
                //                                               controllers[index].clear();
                //                                               totalController.clear();
                //                                               log("NOT UPDATE ${response.toString()}");
                //                                             });
                //                                           }
                //                                           list.clear(); // Clear previous values
                //                                           for (int i = 0; i < meritData.length; i++) {
                //                                             list.add(controllers[i].text);
                //                                             list.remove("");
                //                                             list.remove(" ");
                //                                             list.remove("  ");
                //                                           }
                //                                           log("${controllers[index].text.toString()}");
                //                                           log(list.toString());
                //                                         }
                //                                       },
                //                                       style: GoogleFonts.nunito(
                //                                         color: tBlackShade,
                //                                         fontSize: 12.sp,
                //                                         fontWeight: FontWeight.w800,
                //                                       ),
                //                                       textAlign: TextAlign.end,
                //                                       keyboardType: TextInputType.number,
                //                                       decoration: InputDecoration(
                //                                         contentPadding: EdgeInsets.only(left: 10, bottom: 18),
                //                                         border: InputBorder.none,
                //                                       ),
                //                                       // validator: (value) {
                //                                       //   if (value!.isEmpty) {
                //                                       //     return 'Please enter the score';
                //                                       //   }
                //                                       //   return null;
                //                                       // },
                //                                     ),
                //                                   ),
                //                                   SizedBox(
                //                                     width: 1.w,
                //                                   ),
                //                                   Text(
                //                                     '/   ${meritD['max_marks']}',
                //                                     textAlign: TextAlign.center,
                //                                     style: GoogleFonts.nunito(
                //                                       color: Color(0xFFAAAAAA),
                //                                       fontSize: 12.sp,
                //                                       fontWeight: FontWeight.w500,
                //                                     ),
                //                                   )
                //                                 ],
                //                               ),
                //                             ),
                //                           )
                //                         ],
                //                       ),
                //                     ),
                //                   ),
                //                   SizedBox(
                //                     height: 1.h,
                //                   ),
                //                 ],
                //               );
                //             },
                //           ),
                //           SizedBox(
                //             height: 1.h,
                //           ),
                //         ],
                //       ),
                //       SizedBox(
                //         height: 2.h,
                //       ),
                //       Center(
                //         child: Container(
                //           decoration: ShapeDecoration(
                //             color: tWhite,
                //             shape: RoundedRectangleBorder(
                //               borderRadius: BorderRadius.circular(8),
                //             ),
                //             shadows: [scoreBoxShadow],
                //           ),
                //           child: Padding(
                //             padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
                //             child: Row(
                //               mainAxisSize: MainAxisSize.min,
                //               children: [
                //                 Text(
                //                   'Total Score',
                //                   style: TextStyle(
                //                     color: tBlackShade,
                //                     fontSize: 12.sp,
                //                     fontWeight: FontWeight.w700,
                //                   ),
                //                 ),
                //                 SizedBox(
                //                   width: 5.w,
                //                 ),
                //                 Container(
                //                   width: 20.w,
                //                   height: 8.w,
                //                   decoration: ShapeDecoration(
                //                     color: Color.fromRGBO(36, 132, 58, 0.1),
                //                     shape: RoundedRectangleBorder(
                //                       side: BorderSide(width: 1, color: tPrimaryColor),
                //                       borderRadius: BorderRadius.circular(8),
                //                     ),
                //                   ),
                //                   child: TextFormField(
                //                     readOnly: true,
                //                     controller: totalController,
                //                     style: GoogleFonts.nunito(
                //                       color: tBlackShade,
                //                       fontSize: 14.sp,
                //                       fontWeight: FontWeight.w500,
                //                     ),
                //                     textAlign: TextAlign.center,
                //                     keyboardType: TextInputType.number,
                //                     decoration: InputDecoration(
                //                       border: InputBorder.none,
                //                     ),
                //                     // validator: (value) {
                //                     //   if (value!.isEmpty) {
                //                     //     return 'Please enter the score';
                //                     //   }
                //                     //   return null;
                //                     // },
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         ),
                //       ),
                //       SizedBox(
                //         height: 2.w,
                //       ),
                //       error == '' || error == null
                //           ? SizedBox(
                //               height: 3.h,
                //             )
                //           : Center(
                //               child: Text(
                //                 error,
                //                 style: TextStyle(
                //                   color: tred,
                //                   fontSize: 9.sp,
                //                   fontWeight: FontWeight.w700,
                //                 ),
                //               ),
                //             ),
                //       SizedBox(
                //         height: 2.w,
                //       ),
                //       Center(
                //         child: Button(
                //           bottonText: "submit".tr,
                //           borderSide: BorderSide(
                //             color: tPrimaryColor,
                //           ),
                //           color: tPrimaryColor,
                //           textcolor: tWhite,
                //           fontWeight: FontWeight.w500,
                //           height: 6.h,
                //           width: 50.w,
                //           onTap: (
                //             startLoading,
                //             BtnState,
                //             stopLoading,
                //           ) {
                //             if (marksController.text.isEmpty || marksController.text == " ") {
                //               setState(() {
                //                 error = "Marks Field is Empty";
                //               });
                //             } else if (attendanceController.text.isEmpty || attendanceController.text == " ") {
                //               setState(() {
                //                 error = "Attendance Field is Empty";
                //               });
                //             } else if (disciplineController.text.isEmpty || disciplineController.text == " ") {
                //               setState(() {
                //                 error = "Discipline Field is Empty";
                //               });
                //             } else if (totalController.text.isEmpty || totalController.text == " ") {
                //               setState(() {
                //                 error = "Total Field is Empty";
                //               });
                //             } else {}
                //             setState(() {
                //               error = '';
                //             });
                //             Estu.navigateTo(context, StudentAssessedProfile());
                //           },
                //         ),
                //       )
                //     ],
                //   ),

                ),
          ),
        );
      }),
    );
  }
}

// ignore: must_be_immutable
class UpdateMeritWidget extends StatefulWidget {
  UpdateMeritWidget({this.studentData, this.loadData});
  var studentData;
  var loadData;
  @override
  State<UpdateMeritWidget> createState() => _UpdateMeritWidgetState();
}

class _UpdateMeritWidgetState extends State<UpdateMeritWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("STUDENT DATA PRINTING _____ ${widget.studentData.toString()}");

    getMeritStudents();
    getMeritSubject();
    getUpdatedMeritData();
    totalController = TextEditingController(text: "0");
    controller = TextEditingController();
  }

  late TextEditingController controller;
  List<TextEditingController> controllers = [];
  List<TextEditingController> remarks_controller = [];
  List list = [];

  var meritData;
  var meritDataNOK;

  var subjectData;
  var subjectNOK;

  var examList;

  var selectedID;
  var selectedName;
  var performance;

  late TextEditingController totalController;

  var meritUpdateData;
  var meritUpdateNOK;

  String error = '';
  var meritUpdatedData;
  var meritUpdatedDataNOK;
  getUpdatedMeritData() async {
    var id = selectedID == null ? "" : selectedID.toString();
    var studentId = widget.studentData['student_id'].toString();
    var param = {
      "exam_id": id,
      "student_id": studentId,
    };

    var res = await UserAPI().getUpdatedMeritData(context, param);
    if (res['status'] == 'OK') {
      setState(() {
        meritUpdatedData = res['details'];
        totalController = TextEditingController(text: res['total'].toString());

        //for(var index = 0; index < res['details'].length; index++) {
        //   setState(() {
        //     controllers.add(
        //       TextEditingController(
        //         text: meritUpdatedData[index]['marks_scored'] == null || meritUpdatedData[index]['marks_scored'] == ""
        //             ? ""
        //             : meritUpdatedData[index]['marks_scored'].toString(),
        //       ),
        //     );
        //     print("Index: $index");
        //     print("marks_scored: ${meritUpdatedData[index]['marks_scored']}");
        //     print("Controller Value: ${controllers[index].text}");
        //   });
        // }

        print(meritUpdatedData);
      });
    } else {
      setState(() {
        meritUpdatedDataNOK = res['status'];
        print(meritUpdatedDataNOK);
      });
    }
  }

  getMeritStudents() async {
    var id = selectedID == null ? "" : selectedID.toString();
    var param = {"exam_id": id};
    var res = await UserAPI().getMeritStu(context, param);
    if (res['status'] == 'OK') {
      setState(() {
        meritData = res['details'];
        print(meritData);
      });
    } else {
      setState(() {
        meritDataNOK = res['status'];
        print(meritDataNOK);
      });
    }
  }

  getMeritSubject() async {
    var param = {"student_id": ""};
    var res = await UserAPI().getMerisExams(context, param);
    if (res['status'] == 'OK') {
      setState(() {
        subjectData = res['details'];
        examList = res['details']['exam'];
        print(meritData);
      });
    } else {
      setState(() {
        subjectNOK = res['status'];
        print(meritDataNOK);
      });
    }
  }

  List<Map<String, dynamic>> listPerfromanceData = [];
  Map<String, dynamic>? getDataMarkItemRemoval(int index) {
    try {
      return listPerfromanceData.singleWhere((data) => data['index'] == index);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return subjectNOK == "NOK"
        ? Center(
            child: Lottie.asset(
              Images.NO_DATA_LOTTIE,
            ),
          )
        : subjectData == null
            ? Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.studentData['student_name'] == null
                                ? "STUDENT"
                                : widget.studentData['student_name'],
                            style: GoogleFonts.nunito(
                              color: tPrimaryColor,
                              fontSize: isTab(context) ? 16.sp : 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          GestureDetector(
                            onTap: (() {
                              setState(() {
                                list.clear();
                                totalController.clear();
                                selectedID = null;
                                selectedName = null;
                                controllers.clear();
                                error = '';
                                widget.loadData();
                              });
                              Navigator.pop(context);
                            }),
                            child: Image.asset(
                              Images.CLOSE,
                              scale: 5,
                            ),
                          )
                        ],
                      ),
                      Text(
                        'Roll no : ${widget.studentData['rool_number'] == null ? "N/A" : widget.studentData['rool_number']}',
                        style: GoogleFonts.nunito(
                          color: tGray,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(
                        height: 1.h,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 10, bottom: 10, right: 10),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: InkWell(
                            onTap: () {
                              showBottomSheet();
                            },
                            child: Container(
                              height: 45,
                              decoration: BoxDecoration(
                                color: tWhite,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: tWhite,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: tGray.withOpacity(0.05),
                                    blurRadius: 5,
                                    spreadRadius: 2,
                                    offset: Offset.fromDirection(0.2, 0.2),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      selectedID == null
                                          ? "Select Exam Type"
                                          : selectedName.toString(),
                                      style: GoogleFonts.nunito(
                                        color: tGray,
                                        fontSize:
                                            isTab(context) ? 13.sp : 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: selectedID == null
                                          ? () {
                                              showBottomSheet();
                                            }
                                          : () {
                                              setState(() {
                                                selectedID = null;
                                                selectedName = null;
                                                meritData = null;
                                                meritDataNOK = null;
                                                meritUpdatedData = null;
                                                meritUpdatedDataNOK = null;
                                                controllers.clear();
                                                getMeritStudents();
                                                getUpdatedMeritData();
                                              });
                                            },
                                      child: Icon(
                                        selectedID == null
                                            ? Icons.arrow_drop_down
                                            : Icons.clear,
                                        color: selectedID == null ? null : tred,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      controller.text.isEmpty //perf == null
                          ? SizedBox()
                          : Container(
                              height: 35,
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                                child: Row(
                                  children: [
                                    Text(
                                      "Performance : ",
                                      style: GoogleFonts.nunito(
                                        color: tBlack,
                                        fontSize:
                                            isTab(context) ? 13.sp : 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      performance.toString(),
                                      style: GoogleFonts.nunito(
                                        color: tPrimaryColor,
                                        fontSize:
                                            isTab(context) ? 13.sp : 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                        child: Text(
                          "Child Assessment Marks",
                          style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: isTab(context) ? 13.sp : 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      meritDataNOK == "NOK" || meritUpdatedDataNOK == "NOK"
                          ? Center(
                              child: Lottie.asset(
                                Images.NO_DATA_LOTTIE,
                              ),
                            )
                          : meritData == null || meritUpdatedData == null
                              ? Center(
                                  child: CircularProgressIndicator(),
                                )
                              : Column(
                                  children: [
                                    ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: meritUpdatedData.length,
                                      itemBuilder: (context, index) {
                                        log("DATA______________${meritUpdatedData[index]['remarksarks_scored'].toString()}");
                                        controllers.add(
                                          TextEditingController(
                                            text: meritUpdatedData[index]
                                                            ['marks_scored'] ==
                                                        null ||
                                                    meritUpdatedData[index]
                                                            ['marks_scored'] ==
                                                        ""
                                                ? ""
                                                : meritUpdatedData[index]
                                                        ['marks_scored']
                                                    .toString(),
                                          ),
                                        );
                                        remarks_controller.add(
                                            TextEditingController(
                                                text: meritUpdatedData[index]
                                                        ['remarks']
                                                    .toString()));
                                        // var getP =
                                        //     getDataMarkItemRemoval(index);
                                        var meritD =
                                            meritData['merit_details'][index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 5),
                                          child: Container(
                                            decoration: ShapeDecoration(
                                              color: Color.fromRGBO(
                                                  36, 132, 58, 0.1),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                            ),
                                            child: Column(
                                              children: [
                                                Container(
                                                  // decoration: ShapeDecoration(
                                                  //   color: Color.fromRGBO(36, 132, 58, 0.1),
                                                  //   shape: RoundedRectangleBorder(
                                                  //     borderRadius: BorderRadius.circular(16),
                                                  //   ),
                                                  // ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 10.0,
                                                            vertical: 8.0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          meritD['name'],
                                                          style: GoogleFonts
                                                              .nunito(
                                                            color: tGray,
                                                            fontSize:
                                                                isTab(context)
                                                                    ? 13.sp
                                                                    : 12.sp,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                        ),
                                                        Column(
                                                          children: [
                                                            Container(
                                                              width: 30.w,
                                                              decoration:
                                                                  ShapeDecoration(
                                                                color: tWhite,
                                                                shape: RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8)),
                                                              ),
                                                              child: Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                  horizontal:
                                                                      8.0,
                                                                ),
                                                                child: Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Container(
                                                                      width:
                                                                          14.w,
                                                                      height:
                                                                          4.h,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            controllers[index],
                                                                        onChanged:
                                                                            (name) async {
                                                                          if (name ==
                                                                              "") {
                                                                          } else {
                                                                            int enteredValue =
                                                                                int.tryParse(name) ?? 0;
                                                                            if (enteredValue >
                                                                                int.parse(meritD['max_marks'].toString())) {
                                                                              setState(() {
                                                                                controllers[index].clear();
                                                                              });
                                                                            } else {
                                                                              var param = {
                                                                                "merit_id": meritD['id'].toString(),
                                                                                "student_id": widget.studentData['student_id'].toString(),
                                                                                "marks": controllers[index].text.toString(),
                                                                                "exam_id": selectedID.toString(),
                                                                                "remarks": remarks_controller[index].text.isEmpty ? "" : remarks_controller[index].text.toString()
                                                                              };
                                                                              var response = await UserAPI().updateMerit(context, param);
                                                                              log(response.toString());
                                                                              if (response['status'] == 'OK') {
                                                                                setState(() {
                                                                                  meritUpdateData = response["details"];
                                                                                  error = '';
                                                                                  totalController.text = response['average'].toString();
                                                                                  widget.loadData();
                                                                                  controller.clear();
                                                                                  performance = null;
                                                                                });
                                                                                log("UPDATE DATA ${response.toString()}");
                                                                              } else {
                                                                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                                  content: Text(response["error"].toString()),
                                                                                  duration: Duration(seconds: 1),
                                                                                ));
                                                                                setState(() {
                                                                                  meritUpdateNOK = response["status"];
                                                                                  error = response["error"];
                                                                                  controllers[index].clear();
                                                                                  controller.clear();
                                                                                  totalController.clear();
                                                                                  performance = null;

                                                                                  log("NOT UPDATE ${response.toString()}");
                                                                                });
                                                                              }
                                                                            }
                                                                            list.clear(); // Clear previous values
                                                                            for (int i = 0;
                                                                                i < meritData.length;
                                                                                i++) {
                                                                              list.add(controllers[i].text);
                                                                              list.remove("");

                                                                              list.remove(" ");
                                                                              list.remove("  ");
                                                                            }
                                                                            log("${controllers[index].text.toString()}");
                                                                            log(list.toString());
                                                                          }
                                                                        },
                                                                        style: GoogleFonts
                                                                            .nunito(
                                                                          color:
                                                                              tBlackShade,
                                                                          fontSize:
                                                                              12.sp,
                                                                          fontWeight:
                                                                              FontWeight.w800,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.end,
                                                                        keyboardType:
                                                                            TextInputType.number,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          contentPadding: EdgeInsets.only(
                                                                              left: 10,
                                                                              bottom: 18),
                                                                          border:
                                                                              InputBorder.none,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          1.w,
                                                                    ),
                                                                    Text(
                                                                      '/   ${meritD['max_marks']}',
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: GoogleFonts
                                                                          .nunito(
                                                                        color: Color(
                                                                            0xFFAAAAAA),
                                                                        fontSize:
                                                                            12.sp,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            ),

                                                            // getP == null
                                                            //     ? SizedBox()
                                                            //     : Text(
                                                            //         performance.toString(),
                                                            //         style: GoogleFonts.nunito(
                                                            //           color: tPrimaryColor,
                                                            //           fontSize: isTab(context) ? 13.sp : 12.sp,
                                                            //           fontWeight: FontWeight.w700,
                                                            //         ),
                                                            //       ),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10,
                                                          bottom: 10,
                                                          top: 10,
                                                          right: 10),
                                                  child: Container(
                                                    height: 45,
                                                    decoration: BoxDecoration(
                                                      color: tWhite,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      border: Border.all(
                                                        color: tWhite,
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color:
                                                              tGray.withOpacity(
                                                                  0.05),
                                                          blurRadius: 5,
                                                          spreadRadius: 2,
                                                          offset: Offset
                                                              .fromDirection(
                                                                  0.2, 0.2),
                                                        ),
                                                      ],
                                                    ),
                                                    child: TextFormField(
                                                      maxLines: 1,
                                                      textInputAction:
                                                          TextInputAction
                                                              .search,
                                                      controller:
                                                          remarks_controller[
                                                              index],
                                                      onChanged: (name) async {
                                                        if (name == "") {
                                                        } else {
                                                          int enteredValue =
                                                              int.tryParse(
                                                                      name) ??
                                                                  0;
                                                          if (enteredValue >
                                                              int.parse(meritD[
                                                                      'max_marks']
                                                                  .toString())) {
                                                            setState(() {
                                                              controllers[index]
                                                                  .clear();
                                                            });
                                                          } else {
                                                            var param = {
                                                              "merit_id": meritD[
                                                                      'id']
                                                                  .toString(),
                                                              "student_id": widget
                                                                  .studentData[
                                                                      'student_id']
                                                                  .toString(),
                                                              "marks":
                                                                  controllers[
                                                                          index]
                                                                      .text
                                                                      .toString(),
                                                              "exam_id":
                                                                  selectedID
                                                                      .toString(),
                                                              "remarks": remarks_controller[
                                                                          index]
                                                                      .text
                                                                      .isEmpty
                                                                  ? ""
                                                                  : remarks_controller[
                                                                          index]
                                                                      .text
                                                                      .toString()
                                                            };
                                                            var response =
                                                                await UserAPI()
                                                                    .updateMerit(
                                                                        context,
                                                                        param);
                                                            log(response
                                                                .toString());
                                                            if (response[
                                                                    'status'] ==
                                                                'OK') {
                                                              setState(() {
                                                                meritUpdateData =
                                                                    response[
                                                                        "details"];
                                                                error = '';
                                                                totalController
                                                                    .text = response[
                                                                        'average']
                                                                    .toString();
                                                                widget
                                                                    .loadData();
                                                                controller
                                                                    .clear();
                                                                performance =
                                                                    null;
                                                              });
                                                              log("UPDATE DATA ${response.toString()}");
                                                            } else {
                                                              ScaffoldMessenger
                                                                      .of(
                                                                          context)
                                                                  .showSnackBar(
                                                                      SnackBar(
                                                                content: Text(response[
                                                                        "error"]
                                                                    .toString()),
                                                                duration:
                                                                    Duration(
                                                                        seconds:
                                                                            1),
                                                              ));
                                                              setState(() {
                                                                meritUpdateNOK =
                                                                    response[
                                                                        "status"];
                                                                error = response[
                                                                    "error"];
                                                                controllers[
                                                                        index]
                                                                    .clear();
                                                                controller
                                                                    .clear();
                                                                totalController
                                                                    .clear();
                                                                performance =
                                                                    null;

                                                                log("NOT UPDATE ${response.toString()}");
                                                              });
                                                            }
                                                          }
                                                          list.clear(); // Clear previous values
                                                          for (int i = 0;
                                                              i <
                                                                  meritData
                                                                      .length;
                                                              i++) {
                                                            list.add(
                                                                controllers[i]
                                                                    .text);
                                                            list.remove("");

                                                            list.remove(" ");
                                                            list.remove("  ");
                                                          }
                                                          log("${controllers[index].text.toString()}");
                                                          log(list.toString());
                                                        }
                                                      },
                                                      decoration:
                                                          InputDecoration(
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          borderSide: BorderSide(
                                                              color: tWhite
                                                                  .withOpacity(
                                                                      0.5),
                                                              width:
                                                                  isTab(context)
                                                                      ? 1.5
                                                                      : 1.5),
                                                        ),
                                                        contentPadding:
                                                            EdgeInsets.symmetric(
                                                                vertical: isTab(
                                                                        context)
                                                                    ? 10
                                                                    : 10,
                                                                horizontal:
                                                                    isTab(context)
                                                                        ? 12
                                                                        : 12),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          borderSide: BorderSide(
                                                              color: tWhite
                                                                  .withOpacity(
                                                                      0.5),
                                                              width:
                                                                  isTab(context)
                                                                      ? 1.5
                                                                      : 1.5),
                                                        ),
                                                        border:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          borderSide: BorderSide(
                                                              color: tWhite
                                                                  .withOpacity(
                                                                      0.5),
                                                              width:
                                                                  isTab(context)
                                                                      ? 1.5
                                                                      : 1.5),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          borderSide: BorderSide(
                                                              color: tWhite
                                                                  .withOpacity(
                                                                      0.5),
                                                              width:
                                                                  isTab(context)
                                                                      ? 1.5
                                                                      : 1.5),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          borderSide: BorderSide(
                                                              color: tWhite
                                                                  .withOpacity(
                                                                      0.5),
                                                              width:
                                                                  isTab(context)
                                                                      ? 1.5
                                                                      : 1.5),
                                                        ),
                                                        suffixIcon: controller
                                                                .text.isEmpty
                                                            ? null
                                                            : InkWell(
                                                                onTap: () {
                                                                  setState(() {
                                                                    controller
                                                                        .clear();
                                                                  });
                                                                },
                                                                child: Icon(
                                                                  Icons.clear,
                                                                  color: tred,
                                                                ),
                                                              ),
                                                        filled: true,
                                                        fillColor: tWhite,
                                                        isDense: true,
                                                        hintText:
                                                            'Add Performance',
                                                        hintStyle:
                                                            GoogleFonts.nunito(
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 10.sp
                                                                    : 12.sp,
                                                                color: tGray),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 1.h,
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(
                                      height: 1.h,
                                    ),
                                  ],
                                ),
                      meritDataNOK == "NOK" || meritUpdatedDataNOK == "NOK"
                          ? SizedBox()
                          : meritData == null || meritUpdatedData == null
                              ? SizedBox()
                              : SizedBox(
                                  height: 2.h,
                                ),
                      meritDataNOK == "NOK" || meritUpdatedDataNOK == "NOK"
                          ? SizedBox()
                          : meritData == null || meritUpdatedData == null
                              ? SizedBox()
                              : Center(
                                  child: Container(
                                    decoration: ShapeDecoration(
                                      color: tWhite,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      shadows: [scoreBoxShadow],
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.0, vertical: 8),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Total Score',
                                            style: TextStyle(
                                              color: tBlackShade,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            width: 20.w,
                                            height: 8.w,
                                            decoration: ShapeDecoration(
                                              color: Color.fromRGBO(
                                                  36, 132, 58, 0.1),
                                              shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                    width: 1,
                                                    color: tPrimaryColor),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            child: TextFormField(
                                              readOnly: true,
                                              controller: totalController,
                                              style: GoogleFonts.nunito(
                                                color: tBlackShade,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              textAlign: TextAlign.center,
                                              keyboardType:
                                                  TextInputType.number,
                                              decoration: InputDecoration(
                                                border: InputBorder.none,
                                              ),
                                              // validator: (value) {
                                              //   if (value!.isEmpty) {
                                              //     return 'Please enter the score';
                                              //   }
                                              //   return null;
                                              // },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                      SizedBox(
                        height: 2.w,
                      ),
                      // ignore: unnecessary_null_comparison
                      error == '' || error == null
                          ? SizedBox(
                              height: 3.h,
                            )
                          : Center(
                              child: Text(
                                error,
                                style: TextStyle(
                                  color: tred,
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                      SizedBox(
                        height: 2.w,
                      ),
                      Center(
                        child: Button(
                          bottonText: "submit".tr,
                          borderSide: BorderSide(
                            color: tPrimaryColor,
                          ),
                          color: tPrimaryColor,
                          textcolor: tWhite,
                          fontWeight: FontWeight.w500,
                          height: 6.h,
                          width: 50.w,
                          onTap: (
                            startLoading,
                            BtnState,
                            stopLoading,
                          ) {
                            if (selectedID == null) {
                              setState(() {
                                error = "Please Select Exam";
                              });
                            } else {
                              setState(() {
                                error = '';
                                widget.loadData();
                              });
                              Estu.navigateBack(context);
                              Estu.forceNavigateTo(
                                context,
                                StudentAssessedProfile(
                                  studentData: widget.studentData,
                                  examId: selectedID.toString(),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        height: 2.w,
                      ),
                    ],
                  ),
                ),
              );
  }

  showPerformanceBottomSheet(index) {
    return showModalBottomSheet(
        enableDrag: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(20), topLeft: Radius.circular(20)),
        ),
        context: context,
        builder: (BuildContext context) {
          return FractionallySizedBox(
            heightFactor: 1,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
              child: Container(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Add Performance",
                          style: GoogleFonts.nunito(
                            color: tPrimaryColor,
                            fontSize: isTab(context) ? 16.sp : 15.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        GestureDetector(
                          onTap: (() {
                            Navigator.pop(context);
                          }),
                          child: Image.asset(
                            Images.CLOSE,
                            scale: 5,
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 10, bottom: 10, top: 10, right: 10),
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                          color: tWhite,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: tWhite,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: tGray.withOpacity(0.05),
                              blurRadius: 5,
                              spreadRadius: 2,
                              offset: Offset.fromDirection(0.2, 0.2),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          maxLines: 1,
                          textInputAction: TextInputAction.search,
                          controller: controller,
                          onChanged: (value) {
                            setState(() {});
                          },
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: tWhite.withOpacity(0.5),
                                  width: isTab(context) ? 1.5 : 1.5),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: isTab(context) ? 10 : 10,
                                horizontal: isTab(context) ? 12 : 12),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: tWhite.withOpacity(0.5),
                                  width: isTab(context) ? 1.5 : 1.5),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: tWhite.withOpacity(0.5),
                                  width: isTab(context) ? 1.5 : 1.5),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: tWhite.withOpacity(0.5),
                                  width: isTab(context) ? 1.5 : 1.5),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: tWhite.withOpacity(0.5),
                                  width: isTab(context) ? 1.5 : 1.5),
                            ),
                            suffixIcon: controller.text.isEmpty
                                ? null
                                : InkWell(
                                    onTap: () {
                                      setState(() {
                                        controller.clear();
                                      });
                                    },
                                    child: Icon(
                                      Icons.clear,
                                      color: tred,
                                    ),
                                  ),
                            filled: true,
                            fillColor: tWhite,
                            isDense: true,
                            hintText: 'Add Performance',
                            hintStyle: GoogleFonts.nunito(
                                fontSize: isTab(context) ? 10.sp : 12.sp,
                                color: tGray),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 2.w,
                    ),
                    Center(
                      child: Button(
                        bottonText: "submit".tr,
                        borderSide: BorderSide(
                          color: tPrimaryColor,
                        ),
                        color: tPrimaryColor,
                        textcolor: tWhite,
                        fontWeight: FontWeight.w500,
                        height: 6.h,
                        width: 50.w,
                        onTap: (
                          startLoading,
                          BtnState,
                          stopLoading,
                        ) {
                          if (controller.text.isEmpty) {
                          } else {
                            setState(() {
                              performance = controller.text;
                              listPerfromanceData.add({
                                "index": index,
                                "performance_remark": controller.text
                              });
                              log("LIST OF PERFROMANCE REMARKS __> $listPerfromanceData");
                            });
                            Estu.navigateBack(context);
                          }
                        },
                      ),
                    ),
                    SizedBox(
                      height: 2.w,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }

  showBottomSheet() {
    return showModalBottomSheet(
      enableDrag: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(20), topLeft: Radius.circular(20)),
      ),
      context: context,
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.7,
          child: Container(
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    "Select Exam Type",
                    style: GoogleFonts.nunito(
                      color: tBlack,
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  trailing: GestureDetector(
                    onTap: (() {
                      // getStudentList();

                      Navigator.pop(context);
                    }),
                    child: Image.asset(
                      Images.CLOSE,
                      scale: 5,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: examList.length,
                    itemBuilder: (context, index) {
                      var data = examList[index];
                      return ListTile(
                        onTap: () {
                          setState(() {
                            selectedID = data['id'];
                            selectedName = data["name"];
                            meritData = null;
                            meritDataNOK = null;
                            error = "";
                            meritUpdatedData = null;
                            meritUpdatedDataNOK = null;
                            controllers.clear();
                            getMeritStudents();
                            getUpdatedMeritData();
                          });

                          Estu.navigateBack(context);
                        },
                        tileColor: selectedID == data['id']
                            ? Color.fromRGBO(36, 132, 58, 0.1)
                            : tWhite,
                        title: Text(
                          data["name"].toString(),
                          style: GoogleFonts.nunito(
                            color: tGray,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
