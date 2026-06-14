import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/upload_marksheet/selectsubject/selectsubjectlanguage.dart';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/utils.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sizer/sizer.dart';

import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../responsive.dart';
import '../stdentdetailslist/studentDetailspage.dart';

class SelectSubjectPage extends StatefulWidget {
  final classId;
  final sectionID;
  const SelectSubjectPage({this.classId, this.sectionID});

  @override
  State<SelectSubjectPage> createState() => _SelectSubjectPageState();
}

class _SelectSubjectPageState extends State<SelectSubjectPage> {
  // final List<String> boxItems = [
  //   "Annual",
  //   "Quarterly",
  //   "Class Test",
  // ]; // You can replace this with your dynamic data.
  late int selectedIdx;
  @override
  @override
  void initState() {
    super.initState();
    selectedIdx = -1; // Initialize to no selection
    getExams();
  }

  var types;
  var sub_name;
  var sub_id;

  var examsData;
  var examsNOK;
  getExams() async {
    var response =
        await UserAPI().getExamTypes(context, widget.classId, widget.sectionID);
    if (response['status'] == 'OK') {
      setState(() {
        examsData = response["details"];
        types = response['single_subject'];
        sub_name = response['subject_name'];
        sub_id = response['subject_id'];
      });
      log("EXAM DATA ${response["details"].toString()}");
    } else {
      setState(() {
        examsNOK = response["status"];
        log("EXAM NOK ${response.toString()}");
      });
    }
  }

  appBar() {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: false,
      // leadingWidth: 25,
      elevation: 0,
      titleSpacing: 0,

      leading: IconButton(
          onPressed: () {
            Estu.navigateBack(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: tgreen,
          )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: examsData == null
          ? examsNOK == 'NOK'
              ? appBar()
              : appBar()
          : AppBar(
              backgroundColor: Colors.white,
              centerTitle: false,
              // leadingWidth: 25,
              elevation: 0,
              titleSpacing: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${examsData[0]['class']['name'].toString()} (${examsData[0]['section']['name'].toString()})",
                    style: TextStyle(
                        fontSize:isTab(context)?10.sp: 12.sp,
                        color: tBlack,
                        fontWeight: FontWeight.w600),
                  ),
                  Text(
                    examsData[0]['session']['title'].toString(),
                    style: TextStyle(
                        color: tGray,
                        fontWeight: FontWeight.w600,
                       fontSize:isTab(context)?8.sp: 12.sp,),
                  ),
                ],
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
                    )),
              ),
            ),
      body: examsData == null
          ? examsNOK == 'NOK'
              ? Center(
                  child: Lottie.asset(
                    Images.NO_DATA_LOTTIE,
                  ),
                )
              : Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      // childAspectRatio: 1.7,
                      // crossAxisCount: 2,
                      // mainAxisSpacing: 10,
                      // crossAxisSpacing: 8,
                      childAspectRatio: 01 / 0.7,
                      crossAxisCount:isTab(context)?3: 2, // Number of boxes in each row
                      crossAxisSpacing: 15.0,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: 4,
                    itemBuilder: (BuildContext context, int index) {
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          // height: 12.h,
                          // width: 50.w,
                          decoration: BoxDecoration(
                            boxShadow: [tBoxShadow],
                            color: tWhite,
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                        ),
                      );
                    },
                  ),
                )

          // Center(
          //     child: Container(
          //       height: isTab(context) ? 15.h : 15.h,
          //       child: SpinKitThreeBounce(color: tPrimaryColor),
          //     ),
          //   )
          : Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 01 / 0.7,
              crossAxisCount:isTab(context)?3: 2,  // Number of boxes in each row
                  crossAxisSpacing: 20.0, // Horizontal spacing between boxes
                ),
                itemCount: examsData.length,
                itemBuilder: (BuildContext context, int index) {
                  var data = examsData[index];
                  return GestureDetector(
                    onTap: types == SINGLE_SUBJECT
                        ? () {
                            setState(() {
                              selectedIdx = index;
                              print(index);
                            });
                            Estu.navigateTo(
                                context,
                                StudentDetailsList(
                                  examId: data['exam']['id'].toString(),
                                  subjectId: sub_id.toString(),
                                  classId: data['class']['id'].toString(),
                                  sectionId: data['section']['id'].toString(),
                                  subjectName: sub_name,
                                  examName: data['exam']['name'].toString(),
                                ));
                          }
                        : types == NO_SUBJECT
                            ? () {
                                setState(() {
                                  selectedIdx = index;
                                  print(index);
                                });
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      backgroundColor: tWhite,
                                      title: Text('Error'),
                                      content: Text('No Class Assign to you'),
                                    );
                                  },
                                );
                              }
                            : () {
                                setState(() {
                                  selectedIdx = index;
                                  print(index);
                                  log("PRINTING ID ${widget.classId.toString()} ${widget.sectionID.toString()} ${data['exam']['id'].toString()}");

                                  showSelectsubjextSectionBottomSheet(
                                      widget.classId,
                                      widget.sectionID,
                                      data['exam']['id'].toString(),
                                      data['exam']['name'].toString());
                                });
                              },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                      padding: EdgeInsets.symmetric(
                        horizontal: 5,
                      ),
                      decoration: BoxDecoration(
                        boxShadow: [tCardShadow],
                        color: selectedIdx == index ? tgreen : Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Center(
                        child: Text(
                          data['exam']['name'].toString(),
                          style: TextStyle(
                              color: selectedIdx == index
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: isTab(context) ? 8.sp : 12.sp),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }

  showSelectsubjextSectionBottomSheet(classId, sectionId, examId, examName) {
    return showModalBottomSheet(
      // isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (ctx) {
        return subjectlangubottomsheet(
          classId: classId,
          sectionId: sectionId,
          examId: examId,
          examName: examName,
        );
      },
    );
  }
}
