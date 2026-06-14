// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../../constants/teacherConstants/constants.dart';
import '../../../globalFuctions/globalFunctions.dart';

import '../../api_services/teacherApiServices/userApi.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../childAssessment/child_assessment.dart';
import 'child_assessed_profile_body.dart';

class StudentAssessedProfile extends StatefulWidget {
  var studentData;
  var examId;
  StudentAssessedProfile({this.studentData, this.examId});

  @override
  State<StudentAssessedProfile> createState() => _StudentAssessedProfileState();
}

class _StudentAssessedProfileState extends State<StudentAssessedProfile> {
  var data;
  var dataNOK;
  getUserData() async {
    // Change Api Change ApiUrl
    var param = {
      "student_id": widget.studentData['student_id'].toString(),
      "exam_id": widget.examId.toString()
    };
    var res = await UserAPI().getMeritUserData(context, param);
    if (res['status'] == 'OK') {
      setState(() {
        data = res['details'];
        print("OK _> ${data.toString()}");
      });
    } else {
      setState(() {
        dataNOK = res['status'];
        print("NOK _> ${dataNOK.toString()}");
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserData();
    var printingParams = {
      "student_id": widget.studentData['student_id'].toString(),
      "exam_id": widget.examId,
    };

    log(printingParams.toString());
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Estu.forceNavigateTo(
          context,
          ChildAssessment(),
        );
        return false;
      },
      child: Scaffold(
          backgroundColor: tBackgraundColor,
          appBar: dataNOK == "NOK"
              ? AppBar(
                  backgroundColor: tWhite,
                  centerTitle: false,
                  // leadingWidth: 25,
                  elevation: 0,
                  titleSpacing: 0,

                  leading: GestureDetector(
                    onTap: () {
                      Estu.forceNavigateTo(
                        context,
                        ChildAssessment(),
                      );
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
                )
              : data == null
                  ? AppBar(
                      backgroundColor: tWhite,
                      centerTitle: false,
                      // leadingWidth: 25,
                      elevation: 0,
                      titleSpacing: 0,

                      leading: IconButton(
                          onPressed: () {
                            Estu.forceNavigateTo(
                              context,
                              ChildAssessment(),
                            );
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            color: tgreen,
                          )),
                    )
                  : AppBar(
                      backgroundColor: tWhite,
                      centerTitle: false,
                      // leadingWidth: 25,
                      elevation: 0,
                      titleSpacing: 0,
                      title: Text(
                        data['student_details']['student_name'].toString(),
                        style: GoogleFonts.nunito(
                            color: tBlack, fontWeight: FontWeight.w600),
                      ),

                      leading: IconButton(
                          onPressed: () {
                            Estu.forceNavigateTo(
                              context,
                              ChildAssessment(),
                            );
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            color: tgreen,
                          )),
                    ),
          body: dataNOK == "NOK"
              ? Center(
                  child: Lottie.asset(
                    Images.NO_DATA_LOTTIE,
                  ),
                )
              : data == null
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : SingleChildScrollView(
                      child: ChildAssessedProfileBody(
                      data: data,
                      studentData: widget.studentData,
                    ))),
    );
  }
}
