import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/teacherConstants/imageConstant.dart';

class MarkSheetExpansionTile extends StatefulWidget {
  const MarkSheetExpansionTile({Key? key, this.studentId}) : super(key: key);
  final studentId;

  @override
  State<MarkSheetExpansionTile> createState() => _MarkSheetExpansionTileState();
}

class _MarkSheetExpansionTileState extends State<MarkSheetExpansionTile> {
  var fileName;
  var marksheetPDF;

  var studentDetails;
  var resNOK;
  fetchexamResultByStudent() async {
    var res = await HomeScreenAPI()
        .examResultByStudentIdApi(context, widget.studentId.toString());
    if (res['status'] != null && res['status'] == 'OK') {
      setState(() {
        studentDetails = res['details'];
      });
    } else {
      setState(() {
        resNOK = 'NOK';
      });
    }
  }

  void _openInAppBrowser(urld) async {
    await FlutterWebBrowser.openWebPage(
      url: urld,
    );
  }

  @override
  void initState() {
    fetchexamResultByStudent();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return studentDetails == null
        ? resNOK == 'NOK'
            ? Center(
                child: Lottie.asset(
                  Images.NO_DATA_LOTTIE,
                ),
              )
            : Center(
                child: CircularProgressIndicator(),
              )
        : ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: studentDetails.length,
            itemBuilder: (BuildContext context, int index) {
              var studentDetail = studentDetails[index];
              return Card(
                margin: EdgeInsets.all(16),
                child: ExpansionTile(
                  title: Text(
                    studentDetail['student_class'].toString() +
                        ' ' +
                        studentDetail['section_name'].toString(),
                    style: TextStyle(
                      color: tBlack,
                      fontSize: 16.sp,
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                      height: 0,
                    ),
                  ),
                  children: [
                    ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: studentDetail['exams_result'].length,
                        itemBuilder: (BuildContext context, int index) {
                          var examResult = studentDetail['exams_result'][index];
                          return ListTile(
                            title: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      width: MediaQuery.of(context).size.width *
                                          0.3,
                                      child: Text(
                                        examResult['exam'].toString(),
                                        maxLines: 2,
                                        style: TextStyle(
                                            color: Color(0xFF757575),
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w500,
                                            height: 0,
                                            overflow: TextOverflow.ellipsis),
                                      ),
                                    ),
                                    Text(
                                      'Total : ' +
                                          examResult['percentage_or_gpa']
                                              .toString() +
                                          '%',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: tBlack,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w700,
                                        height: 0,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 1.h,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/PDF.png',
                                      scale: 4,
                                    ),
                                    SizedBox(
                                      width: 1.h,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Report card',
                                          style: TextStyle(
                                            color: tBlack,
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                            height: 0,
                                          ),
                                        ),
                                        // Text(
                                        //   '867 Kb',
                                        //   style: TextStyle(
                                        //     color: Color(0xFF8982A2),
                                        //     fontSize: 12,
                                        //     fontWeight: FontWeight.w400,
                                        //     height: 0,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    Spacer(),
                                    GestureDetector(
                                      onTap: () async {
                                        _openInAppBrowser(
                                            examResult['marks_sheet']
                                                .toString());
                                      },
                                      child: Image.asset(
                                        'assets/images/tabler_download.png',
                                        scale: 3,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 1.h,
                                ),
                              ],
                            ),
                          );
                        })
                  ],
                ),
              );
            },
          );
  }
}
