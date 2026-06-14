import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/total_student_screens.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../bottomNavigation.dart/bottomNavigation.dart';

class ExaminationsScreen extends StatefulWidget {
  ExaminationsScreen({
    Key? key,
    this.teacherDDate,
    this.className,
  }) : super(key: key);
  final teacherDDate;
  final List<String> Exams = <String>[
    'Annual',
    'Quarterly',
    'Class test',
  ];
  final className;

  // ExaminationsScreen({Key? key}) : super(key: key);
  // fetchExams() async {
  //   var responce = await ProfileApi().(context);
  //   if (responce != null && responce['status'] == 'OK') {
  //     setState(() {
  //       var teacherDetails = responce['details'];
  //       print(teacherDetails);
  //       // debugPrint('print(teacherDetails);: $print(teacherDetails);');
  //     });
  //   } else {
  //     setState(() {
  //       var resNOK = responce['status'];
  //       print(resNOK);
  //     });
  //   }
  // }

  @override
  State<ExaminationsScreen> createState() => _ExaminationsScreenState();
}

class _ExaminationsScreenState extends State<ExaminationsScreen> {
  var examDetails;
  var resNOK;
  fetchExams() async {
    var res = await UserAPI().getExams(context);
    if (res != null && res['status'] == 'OK') {
      setState(() {
        examDetails = res['details'];
        print(examDetails);
      });
    } else {
      setState(() {
        resNOK = res['status'];
        print(resNOK);
      });
    }
  }

  @override
  @override
  void initState() {
    super.initState();
    fetchExams();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Estu.forceNavigateTo(
            context,
            BottomNavigation(
              tabIndexId: 0,
            ));
      },
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          backgroundColor: tWhite,
          leading: GestureDetector(
            onTap: () {
              Estu.forceNavigateTo(
                  context,
                  BottomNavigation(
                    tabIndexId: 0,
                  ));
            },
            child: Container(
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  scale: 4,
                )
                //  Icon(
                //   Icons.keyboard_arrow_left,
                //   color: tPrimaryColor,
                //   size: isTab(context) ? 20 : 30,
                // ),
                ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.className.toString(),
                style: GoogleFonts.nunito(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 15.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              // Text(
              //   '2023',
              //   style: GoogleFonts.nunito(
              //     color: tGray,
              //     fontSize: isTab(context) ? 10.sp : 10.sp,
              //     fontWeight: FontWeight.w400,
              //   ),
              // ),
            ],
          ),
        ),
        body: examDetails == null
            ? resNOK == 'NOK'
                ? Center(
                    child: Lottie.asset(
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
                : Center(
                    child: CircularProgressIndicator(),
                  )
            : Padding(
                padding: EdgeInsets.all(16.0),
                child: GridView.builder(
                  itemCount: examDetails.length,
                  itemBuilder: (BuildContext context, int index) {
                    var examDetail = examDetails[index];
                    return GestureDetector(
                      onTap: () async {
                        SharedPreferences sharedPreferences =
                            await SharedPreferences.getInstance();
                        sharedPreferences.setString(
                            'EXAM_ID', examDetail['id'].toString());
                        // Estu.navigateTo(
                        //     context,
                        //     AnnualScreen(
                        //       className: widget.className,
                        //       examName: examDetail['name_of_exam'].toString(),
                        //     ));
                        Estu.forceNavigateTo(
                            context,
                            TotalStudents(
                                className: widget.className,
                                examName: examDetail['name_of_exam'].toString(),
                                markType: examDetail['marks_type']));
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        height: 15.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: tWhite,
                          boxShadow: [tBoxShadow],
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(color: Colors.white),
                        ),
                        child: Center(
                          child: Text(
                            examDetail['name_of_exam'].toString(),
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: tBlack,
                                fontSize: 14.sp),
                          ),
                        ),
                      ),
                    );
                  },
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.5,
                  ),
                ),
              ),
      ),
    );
  }
}
