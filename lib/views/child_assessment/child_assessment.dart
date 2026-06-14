// import 'dart:developer';
// ignore_for_file: must_be_immutable

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/teacherApiServices/userApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../responsive.dart';

class ChildAssessmentParent extends StatefulWidget {
  var studntDetails;
  ChildAssessmentParent({Key? key, this.studntDetails}) : super(key: key);

  @override
  State<ChildAssessmentParent> createState() => _ChildAssessmentParentState();
}

class _ChildAssessmentParentState extends State<ChildAssessmentParent> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getMeritSubject();
    getUpdatedMeritData();
    print("STUDENT DATA PRINTING _____ ${widget.studntDetails.toString()}");
    totalController = TextEditingController();
  }

  List list = [];

  var meritUpdatedData;
  var meritUpdatedDataNOK;
  getUpdatedMeritData() async {
    var id = selectedID == null ? "" : selectedID.toString();
    var studentId = widget.studntDetails['student_id'].toString();
    var param = {
      "exam_id": id,
      "student_id": studentId,
    };

    var res = await UserAPI().getUpdatedMeritData(context, param);
    if (res['status'] == 'OK') {
      setState(() {
        meritUpdatedData = res['details'];
        totalController = TextEditingController(text: res['total'].toString());

        // for (var index = 0; index < res['details'].length; index++) {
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

  var subjectData;
  var subjectNOK;
  getMeritSubject() async {
    var param = {"student_id": widget.studntDetails['student_id'].toString()};
    var res = await UserAPI().getMerisExams(context, param);
    if (res['status'] == 'OK') {
      setState(() {
        subjectData = res['details'];
        examList = res['details']['exam'];
      });
    } else {
      setState(() {
        subjectNOK = res['status'];
      });
    }
  }

  var examList;
  var selectedID;
  var selectedName;

  late TextEditingController totalController;

  var meritUpdateData;
  var meritUpdateNOK;

  String errorMessage = '';
  String error = '';
  String dropdownValue = '';
  var selectedDropDownValue;
  List<String> dropDownList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: Colors.white,
        centerTitle: true,
        // leadingWidth: 25,
        elevation: 0,
        titleSpacing: 0,
        title: Text(
          "Child Assessment ",
          style: TextStyle(
              fontSize: isTab(context) ? 12.sp : 14.sp,
              color: tBlack,
              fontWeight: FontWeight.w600),
        ),

        leading: IconButton(
          onPressed: () {
            Estu.navigateBack(context);
          },
          icon: Container(
              // margin: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: Image.asset(
                Images.ARROWLEFT,
                color: tPrimaryColor,
                scale: 4,
              )),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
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
                      widget.studntDetails['student_name'] == null
                          ? "STUDENT"
                          : widget.studntDetails['student_name'],
                      style: GoogleFonts.nunito(
                        color: tPrimaryColor,
                        fontSize: isTab(context) ? 11.sp : 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Roll no : ${widget.studntDetails['rool_number'] == null ? "N/A" : widget.studntDetails['rool_number']}',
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
                  padding: const EdgeInsets.only(left: 0, bottom: 10, right: 0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: subjectNOK == "NOK"
                          ? () {}
                          : subjectData == null
                              ? () {}
                              : () {
                                  print('examList>>>>>>>>>>>>>>>$examList');
                                  print(
                                      'subjectData>>>>>>>>>>>>>>>$subjectData');
                                  if (examList.isEmpty) {
                                    // showDialog(
                                    //   context: context,
                                    //   builder: (BuildContext context) {
                                    //     return AlertDialog(
                                    //       title: Text('No Exams Available'),
                                    //       content: Text(
                                    //           'There are no exams available at the moment.'),
                                    //       actions: [
                                    //         TextButton(
                                    //           onPressed: () {
                                    //             Navigator.of(context).pop();
                                    //           },
                                    //           child: Text('OK'),
                                    //         ),
                                    //       ],
                                    //     );
                                    //   },
                                    // );
                                    return;
                                  }
                                  showModalBottomSheet(
                                    // isDismissible: true,
                                    enableDrag: false,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(20),
                                          topLeft: Radius.circular(20)),
                                    ),
                                    context: context,
                                    builder: (BuildContext context) {
                                      return FractionallySizedBox(
                                        heightFactor: 0.7,
                                        child: Container(
                                          child: subjectData == ''
                                              ? Center(
                                                  child: Lottie.asset(
                                                    Images.NO_DATA_LOTTIE,
                                                  ),
                                                )
                                              : Column(
                                                  children: [
                                                    ListTile(
                                                      title: Text(
                                                        "Select Exam Type",
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tBlack,
                                                          fontSize: 17.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                      trailing: GestureDetector(
                                                        onTap: (() {
                                                          // getStudentList();

                                                          Navigator.pop(
                                                              context);
                                                        }),
                                                        child: Image.asset(
                                                          Images.CLOSE,
                                                          scale: 5,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: ListView.builder(
                                                        itemCount:
                                                            examList.length,
                                                        itemBuilder:
                                                            (context, index) {
                                                          var data =
                                                              examList[index];
                                                          return ListTile(
                                                            onTap: () {
                                                              setState(() {
                                                                print(selectedID =
                                                                    data['id']
                                                                        .toString());
                                                                selectedID =
                                                                    data['id'];
                                                                selectedName =
                                                                    data[
                                                                        "name"];
                                                                meritUpdatedData =
                                                                    null;
                                                                meritUpdatedDataNOK =
                                                                    null;
                                                                getUpdatedMeritData();
                                                              });

                                                              Estu.navigateBack(
                                                                  context);
                                                            },
                                                            tileColor:
                                                                selectedID ==
                                                                        data[
                                                                            'id']
                                                                    ? Color
                                                                        .fromRGBO(
                                                                            36,
                                                                            132,
                                                                            58,
                                                                            0.1)
                                                                    : tWhite,
                                                            title: Text(
                                                              data["name"]
                                                                  .toString(),
                                                              style: GoogleFonts
                                                                  .nunito(
                                                                color: tGray,
                                                                fontSize: 14.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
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
                                },
                      child: Container(
                        // height: 45,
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                selectedID == null
                                    ? "Select Exam Type"
                                    : selectedName.toString(),
                                style: GoogleFonts.nunito(
                                  color: tGray,
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Icon(Icons.arrow_drop_down)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: Text(
                    "Child Assessment Marks",
                    style: GoogleFonts.nunito(
                      color: tGray,
                      fontSize: isTab(context) ? 10.sp : 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                meritUpdatedDataNOK == "NOK"
                    ? Center(
                        child: Container(
                          width: 30.h,
                          child: Lottie.asset(
                            Images.NO_DATA_LOTTIE,
                          ),
                        ),
                      )
                    : meritUpdatedData == null
                        ? GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              childAspectRatio: 1.7,
                              crossAxisCount: 2,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 8,
                            ),
                            itemCount: 4,
                            itemBuilder: (BuildContext context, int index) {
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  height: 12.h,
                                  width: 50.w,
                                  decoration: BoxDecoration(
                                    boxShadow: [tBoxShadow],
                                    color: tWhite,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              );
                            },
                          )
                        : Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 10),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: isTab(context) ? 1.6 : 1.6,
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 8,
                              ),
                              itemCount: meritUpdatedData.length,
                              itemBuilder: (BuildContext context, int index) {
                                var listData = meritUpdatedData[index];
                                Color randomColor =
                                    Color(Random().nextInt(0xFFFFFFFF));

                                return Container(
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    gradient: LinearGradient(
                                      begin: Alignment(1.00, 0.00),
                                      end: Alignment(-1, 0),
                                      colors: [
                                        randomColor.withOpacity(1.0),
                                        Color(0xFFFFFCFC).withOpacity(0.5),
                                        Colors.white,
                                      ],
                                    ), // gradientColors[index],
                                    shadows: [
                                      BoxShadow(
                                        color: Color(0x19000000),
                                        blurRadius: 4,
                                        offset: Offset(0, 1),
                                        spreadRadius: 0,
                                      )
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.0, vertical: 10),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.35,
                                              child: Text(
                                                listData['merit_name'] == null
                                                    ? '0'
                                                    : listData['merit_name']
                                                        .toString(),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.nunito(
                                                  color: tGray,
                                                  fontSize: isTab(context)
                                                      ? 14.sp
                                                      : 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text.rich(
                                              TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: listData[
                                                                'marks_scored'] ==
                                                            null
                                                        ? '0'
                                                        : listData[
                                                                'marks_scored']
                                                            .toString(),
                                                    style: GoogleFonts.nunito(
                                                      color: tPrimaryColor,
                                                      fontSize: isTab(context)
                                                          ? 18.sp
                                                          : 17.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: 0,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        '/${listData['max_marks'] == null ? '0' : listData['max_marks'].toString()}',
                                                    style: GoogleFonts.nunito(
                                                      color: tBlackShade,
                                                      fontSize: isTab(context)
                                                          ? 18.sp
                                                          : 17.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: 0,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.35,
                                              child: Text(
                                                listData["remarks"],
                                                textAlign: TextAlign.end,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.nunito(
                                                  color: tBlack,
                                                  fontSize: isTab(context)
                                                      ? 11.sp
                                                      : 10.sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                meritUpdatedDataNOK == "NOK"
                    ? Center()
                    : meritUpdatedData == null
                        ? Center()
                        : SizedBox(
                            height: 2.h,
                          ),
                meritUpdatedDataNOK == "NOK"
                    ? Center()
                    : meritUpdatedData == null
                        ? Center(
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                margin: EdgeInsets.only(top: 2.h),
                                height: 5.h,
                                width: 50.w,
                                decoration: BoxDecoration(
                                  boxShadow: [tBoxShadow],
                                  color: tWhite,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          )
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
                                      width: isTab(context) ? 40.w : 52.w,
                                      decoration: ShapeDecoration(
                                        color: Color.fromRGBO(36, 132, 58, 0.1),
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              width: 1, color: tPrimaryColor),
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
                                        keyboardType: TextInputType.number,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
