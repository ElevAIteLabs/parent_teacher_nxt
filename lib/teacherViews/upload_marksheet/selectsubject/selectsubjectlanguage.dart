import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/utils.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sizer/sizer.dart';

import '../../../../globalWidgets/button.dart';
import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../responsive.dart';
import '../stdentdetailslist/studentDetailspage.dart';
// import '../../selectsubject/selectsubject.dart';

class subjectlangubottomsheet extends StatefulWidget {
  final classId;
  final sectionId;
  final examId;
  final examName;

  subjectlangubottomsheet({
    this.classId,
    this.sectionId,
    this.examId,
    this.examName,
  });

  @override
  State<subjectlangubottomsheet> createState() =>
      _subjectlangubottomsheetState();
}

class _subjectlangubottomsheetState extends State<subjectlangubottomsheet> {
  // final List<String> boxItems = [
  //   "Telugu",
  //   "Hindi",
  //   "Maths",
  //   "Science",
  // ]; // You can replace this with your dynamic data.
  late int selectedIdx;
  @override
  @override
  void initState() {
    super.initState();
    selectedIdx = -1; // Initialize to no selection
    getExamSubject();
    setState(() {
      selectedSection = "null";
    });
  }

  var examData;
  var examNOK;
  getExamSubject() async {
    var response = await UserAPI().getExamSubject(context, widget.classId,
        widget.sectionId, widget.examId); //, widget.id);
    if (response['status'] == 'OK') {
      setState(() {
        examData = response["details"];
      });
      log("SECTION DATA ${response["details"].toString()}");
    } else {
      setState(() {
        examNOK = response["status"];
        log("SECTION NOK ${response.toString()}");
      });
    }
  }

  var selectedSection;
  var selectedSubjectName;

  var error;

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(vertical:isTab(context)?10: 20),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Select Subject",
                    style: TextStyle(
                        color: Colors.black,
                              fontSize:isTab(context)?10.sp: 14.sp,
                        fontWeight: FontWeight.w700),
                  ),
                  GestureDetector(  
                    onTap: () {
                      Estu.navigateBack(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(2),
                      decoration:
                          BoxDecoration(color: tred, shape: BoxShape.circle),
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 25.0,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              decoration: BoxDecoration(
                  color: tgreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10)),
              height: 0.5.h,
              width: double.infinity,
            ),
            examData == null
                ? examNOK == 'NOK'
                    ? Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            // childAspectRatio: 1.7,
                            // crossAxisCount: 2,
                            // mainAxisSpacing: 10,
                            // crossAxisSpacing: 8,
                            childAspectRatio: 01 / 0.6,
                            crossAxisCount: 2, // Number of boxes in each row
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
                : Container(
                    height:isTab(context)?18.5.h: 30.h,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 20),
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: 01 / 0.7,
                          crossAxisCount: 2, // Number of boxes in each row
                          crossAxisSpacing:
                              20.0, // Horizontal spacing between boxes
                          // mainAxisSpacing: 8.0, // Vertical spacing between boxes
                        ),
                        itemCount: examData.length,
                        itemBuilder: (BuildContext context, int index) {
                          var data = examData[index];
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIdx = index;
                                print(index);
                                selectedSection = data['id'].toString();
                                selectedSection = data['id'].toString();
                                selectedSubjectName =
                                    data['subject_name'].toString();
                                log(selectedSection.toString());
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 0, vertical: 10),
                              decoration: BoxDecoration(
                                boxShadow: [tCardShadow],
                                color: selectedIdx == index
                                    ? tgreen
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Center(
                                child: Text(data['subject_name'].toString(),
                                    style: TextStyle(
                                        color: selectedIdx == index
                                            ? Colors.white
                                            : Colors.black,
                                        fontWeight: FontWeight.w600,
                                              fontSize:isTab(context)?10.sp: 14.sp,)),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
            SizedBox(
              height:isTab(context)?0.5.h: 1.4.h,
            ),
            selectedIdx == -1
                ? error == null
                    ? SizedBox()
                    : Text(error.toString(),
                        style: TextStyle(
                            color: tred,
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp))
                : SizedBox(),
            SizedBox(
             height:isTab(context)?0.h: 10,
            ),
            Button(
                borderSide: BorderSide(color: tgreen),
                color: tgreen,
                width: 50.w,
                height: 6.5.h,
                textcolor: Colors.white,
                bottonText: 'Submit',
                onTap: selectedIdx == -1
                    ? (startLoading, stopLoading, btnState) async {
                        setState(() {
                          error = "Select one subject";
                        });
                        log(error.toString());
                      }
                    : (startLoading, stopLoading, btnState) async {
                        startLoading();
                        Estu.navigateBack(context);

                        Estu.navigateTo(
                            context,
                            StudentDetailsList(
                                classId: widget.classId,
                                sectionId: widget.sectionId,
                                examId: widget.examId,
                                subjectId: selectedSection.toString(),
                                subjectName: selectedSubjectName,
                                examName: widget.examName));

                        stopLoading();
                      }),
          ],
        ));
  }
}
