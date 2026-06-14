import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/submissionDateText.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/diary/components/checkedBox.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalWidgets/button.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../../globalWidgets/teacherGlobalWidgets/testFormField.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';
import '../homePage/homePage.dart';

class WriteAssignment extends StatefulWidget {
  const WriteAssignment({Key? key}) : super(key: key);

  @override
  State<WriteAssignment> createState() => _WriteAssignmentState();
}

class _WriteAssignmentState extends State<WriteAssignment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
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
        centerTitle: true,
        title: Text(
          'Write Assessment',
          style: GoogleFonts.nunito(
            color: tBlack,
            fontSize: isTab(context) ? 10.sp : 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: tWhite,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: isTab(context) ? 4 : 4,
            vertical: isTab(context) ? 3 : 3),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: isTab(context) ? 3.w : 3.w,
                    vertical: isTab(context) ? 2.h : 2.h),
                child: ListView(children: [
                  CardWidget(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: isTab(context) ? 1.w : 1.w,
                          vertical: isTab(context) ? 1.h : 1.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ClassTimeTable(dairyListDetails: ),
                          Divider(
                            color: Colors.black38,
                          ),
                          SizedBox(
                            height: isTab(context) ? 2.h : 2.h,
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Write Assignment',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          TestForm(
                            maxLines: 8,
                            hinttext: 'Write Here',
                          ),

                          SizedBox(
                            height: isTab(context) ? 2.h : 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Submission date',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          SubmissionDateText(
                            submissionDate: DateTime.now(),
                            getDubmissionDate: () {},
                          ),
                          // SizedBox(
                          //   height: 7.h,
                          //   child: TextField(
                          //       controller: textarea,
                          //       keyboardType: TextInputType.multiline,
                          //       // maxLines: 6,

                          //       decoration: InputDecoration(
                          //         border: OutlineInputBorder(
                          //             borderRadius: BorderRadius.circular(8)),
                          //         hintText: 'enter date',
                          //         suffix: Icon(
                          //           Icons.calendar_month,
                          //           // color: tPrimaryColor,
                          //         ),
                          //         //       color: tPrimaryColor,
                          //         //       textcolor: tWhite,
                          //         //       bottonText: 'submit',
                          //         //       onTap: () {}),
                          //         //   // ElevatedButton(
                          //         //   //     onPressed: () {},
                          //         //   //     style: ElevatedButton.styleFrom(
                          //         //   //       backgroundColor: Colors.green, // Background color
                          //         //   //     ),
                          //         //   //     child: Text('Upload')),
                          //         filled: true,
                          //         fillColor: tSecondaryGary,
                          //       )),
                          // ),
                          // datePickerwidget(
                          //   title: '',
                          // ),

                          SizedBox(
                            height: isTab(context) ? 2.h : 2.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Attach document',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: isTab(context) ? 1.h : 1.h,
                          ),
                          // AttachDocument(),
                          SizedBox(
                            height: isTab(context) ? 2.h : 2.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      checkedBox(),
                      Text(
                        'Send to all students',
                        style: GoogleFonts.nunito(
                            fontSize: isTab(context) ? 10.sp : 12.sp,
                            fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
                ]),
              ),
            ),
            Container(
              height: isTab(context) ? 70 : 50,
              width: isTab(context) ? 45.w : 45.w,
              child: Button(
                  borderSide: BorderSide(
                    color: tPrimaryColor,
                  ),
                  color: tPrimaryColor,
                  textcolor: tWhite,
                  bottonText: 'Send',
                  onTap: (startLoading, stopLoading, btnState) async {
                    // startLoading();

                    Estu.navigateTo(
                        context,
                        BottomNavigation(
                          tabIndexId: 0,
                        ));
                  }),
            ),
            SizedBox(
              height: isTab(context) ? 2.h : 2.h,
            ),
          ],
        ),
      ),
    );
  }
}
