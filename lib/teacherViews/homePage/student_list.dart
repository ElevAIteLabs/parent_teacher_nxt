import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../providers/teacherProviders/dairyProvider.dart';

class StudentListReg extends StatefulWidget {
  const StudentListReg({super.key});

  @override
  State<StudentListReg> createState() => _StudentListRegState();
}



class _StudentListRegState extends State<StudentListReg> {
  
  @override
  void initState() {
    super.initState();
    dairyProvider = Provider.of<DairyProvider>(context, listen: false);
    fetchStudentListByclassWise('');
    print('dfewfwewwdqwwewevwwecweve');
  }

  DairyProvider dairyProvider = DairyProvider();
  bool isGettingStudents = false;
  var studentDetails;
  var pendingStudentList;
  List studentList = [];
  fetchStudentListByclassWise(searchValue) async {
    setState(() {
      isGettingStudents = true;
    });
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var studentListRes = await HomeScreenAPI().studentListByClass(context,
        sharedPreferences.getString('EXAM_ID').toString(), searchValue);
    if (studentListRes['status'] == "OK") {
      setState(() {
        studentDetails = studentListRes['details'];
        pendingStudentList = studentListRes['exams_result_pending'];
      });

      // log(studentListRes.toString());
      // dairyProvider.studentsList = studentListRes['details'];
      // studentList = studentListRes['details'];
      // dairyProvider.selectedStudentList.clear();
      // for (int i = 0; i < dairyProvider.studentsList.length; i++) {
      //   Map<String, dynamic> map = {
      //     'student_id': '${dairyProvider.studentsList[i]['student_id']}',
      //     'status': false,
      //   };
      //   dairyProvider.selectedStudentList.add(map);
      // }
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
  Widget build(BuildContext context) {
    return Scaffold(
      body: studentDetails == null
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: studentDetails.length,
                      itemBuilder: (BuildContext context, int index) {
                        var student = studentDetails[index];
                        return Column(
                          children: [
                            // StudentCard(
                            //   showButton: index >= 0,
                            //   studentDetail: student,
                            //   examName: 'widget.examName',
                            //   className: 'widget.className',
                            //   markType: 'widget.markType',
                            // ),
                            SizedBox(
                              height: 2.h,
                            )
                          ],
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
