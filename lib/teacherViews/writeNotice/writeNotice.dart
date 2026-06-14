import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/profileApi.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/checkDiary/components/submissionDateText.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/writeNotice/selectStudentForNotice.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/teacherGlobalWidgets/cardWidget.dart';
import '../../globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import '../../globalWidgets/teacherGlobalWidgets/testFormField.dart';
import '../../responsive.dart';

class WriteNotice extends StatefulWidget {
  const WriteNotice({Key? key}) : super(key: key);

  @override
  State<WriteNotice> createState() => _WriteNoticeState();
}

class _WriteNoticeState extends State<WriteNotice> {
  TextEditingController descriptionTextController = TextEditingController();
  TextEditingController titleTextController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  DateTime expiryDate = DateTime.now();
  getSubMissionDate(DateTime date) {
    setState(() {
      expiryDate = date;
    });
  }

  bool isSubmitting = false;
  var teacherDetails;
  var responce;
  var resNOK;
  fetchTeacherDetails() async {
    var responce = await ProfileApi().teacherProfile(context);
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        teacherDetails = responce['details'];

        print(teacherDetails);
      });
    } else {
      setState(() {
        resNOK = responce['status'];
        print(resNOK);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchTeacherDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
   
 scrolledUnderElevation: 0.0,
         
        leading: LeadingIcon(),
        centerTitle: true,
        title: Text(
          'Write Notice',
          style: GoogleFonts.nunito(
            color: tBlack,
            fontSize: isTab(context) ? 10.sp : 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: isTab(context) ? 4.w : 4.w,
                      vertical: isTab(context) ? 2.h : 2.h),
                  child: CardWidget(
                    padding: EdgeInsets.symmetric(
                        vertical: isTab(context) ? 10 : 10),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Title',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          TestForm(
                            validators: (String? v) {
                              if (v!.isEmpty) {
                                return "Remarks field can't be empty";
                              } else {
                                return null;
                              }
                            },
                            controllers: titleTextController,
                            maxLines: 1,
                            hinttext: 'Write Here',
                            hintStyle: TextStyle(
                                fontSize: isTab(context) ? 8.sp : 10.sp),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Write Notice',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          TestForm(
                            controllers: descriptionTextController,
                            validators: (String? v) {
                              if (v!.isEmpty) {
                                return "Description field can't be empty";
                              } else {
                                return null;
                              }
                            },
                            maxLines: 8,
                            hinttext: 'Write Here',
                            hintStyle: TextStyle(
                                fontSize: isTab(context) ? 8.sp : 10.sp),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: isTab(context) ? 3.w : 3.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Expiry date',
                                style: GoogleFonts.nunito(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          SubmissionDateText(
                            getDubmissionDate: getSubMissionDate,
                            submissionDate: expiryDate,
                          ),
                          SizedBox(height: isTab(context) ? 2.h : 2.h),
                          // Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.h),
                          //   child: Align(
                          //     alignment: Alignment.topLeft,
                          //     child: Text(
                          //       'Attached document',
                          //       style: GoogleFonts.nunito(color: tBlack, fontSize: isTab(context) ? 9.sp : 12.sp, fontWeight: FontWeight.w700),
                          //     ),
                          //   ),
                          // ),
                          // AttachDocument(),
                          SizedBox(
                            height: isTab(context) ? 1.h : 1.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: isTab(context) ? 50 : 50),
              ],
            ),
          ),
          Container(
            height: isTab(context) ? 70 : 50,
            width: 50.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: tPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  if (teacherDetails != null) {
                    Estu.navigateTo(
                      context,
                      SelectStudentFromNotice(
                        sectionId: teacherDetails['section_id'].toString(),
                        classId: teacherDetails['class_id'].toString(),
                        title: titleTextController.text,
                        description: descriptionTextController.text,
                        expiryDate: '$expiryDate',
                      ),
                    );
                  }
                }
              },
              child: Text(
                'Submit',
                style: GoogleFonts.nunito(
                  color: tWhite,
                  fontSize: isTab(context) ? 12.sp : 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(
            height: isTab(context) ? 2.h : 2.h,
          ),
        ],
      ),
    );
  }
}
