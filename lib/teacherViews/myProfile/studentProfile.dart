import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/components/basicInformationStudent.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/profileApi.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../responsive.dart';
import 'components/contactInformatin.dart';

class StudentProfile extends StatefulWidget {
  const StudentProfile({Key? key, this.studentDetails}) : super(key: key);
  final studentDetails;
  @override
  State<StudentProfile> createState() => _StudentProfileState();
}

class _StudentProfileState extends State<StudentProfile> {
  var studentDetails;
  var responce;
  var resNOK;
  fetchstudentDetails() async {
    var responce = await ProfileApi().studentProfile(
        context, widget.studentDetails['student_id'].toString());
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        studentDetails = responce['message'];
        print(studentDetails);
        // debugPrint('print(studentDetails);: $print(studentDetails);');
      });
    } else {
      setState(() {
        resNOK = responce['status'];
        print(resNOK);
      });
    }
  }

  void initState() {
    fetchstudentDetails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackground,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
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
        backgroundColor: tWhite,
        title: Text(
          // widget.studentDetails['student_id'].toString(),
          'Student Profile',
          style: TextStyle(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 13.sp,
              fontWeight: FontWeight.w600),
        ),
      ),
      body: studentDetails == null
          ? resNOK == "NOK"
              ? Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [Text('No details found')],
                  ),
                )
              : Container(
                  color: tWhite,
                  height: 130,
                  child: SpinKitThreeBounce(
                    color: tPrimaryColor,
                    size: 30.0,
                  ),
                )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Column(
                children: [
                  Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: tWhite,
                        boxShadow: [tBoxShadow]),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 1.5.h, horizontal: 3.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: tPrimaryColor.withOpacity(0.1),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                backgroundImage: NetworkImage(
                                    studentDetails['profile_photo']),
                                radius: 35,
                              ),
                              SizedBox(
                                width: 3.w,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    studentDetails['student_name'],
                                    style: GoogleFonts.nunito(
                                        color: tBlack,
                                        fontSize:
                                            isTab(context) ? 11.sp : 14.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(
                                    height: 0.8.h,
                                  ),
                                  Text(
                                    "Roll no : ${studentDetails['rool_number'] ?? '-'}",
                                    style: TextStyle(
                                        color: tGray,
                                        fontSize: isTab(context) ? 8.sp : 9.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: 0.8.h,
                                  ),
                                  Text(
                                    '${studentDetails['student_class'] is Map ? studentDetails['student_class']['title'] : '-'} - ${studentDetails['student_section'] is Map ? studentDetails['student_section']['section_name'] : '-'}',
                                    style: TextStyle(
                                        color: tPrimaryColor,
                                        fontSize: isTab(context) ? 8.sp : 10.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  // Text(
                                  //   "7th (B) Class",
                                  //   style: TextStyle(
                                  //       color: tGray,
                                  //       fontSize: isTab(context) ? 8.sp : 9.sp,
                                  //       fontWeight: FontWeight.w500),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        BasicInformationStudent(
                          basicInformationStudentDetails: studentDetails,
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        ContactInformation(
                          ContactInformationdetails: studentDetails,
                          isFromTeacher: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
