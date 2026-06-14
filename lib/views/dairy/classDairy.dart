import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/components/attachedDocument.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/components/classTimeTable.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/components/submission_date.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/global_textformfield_widegt.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
class ClassDiary extends StatefulWidget {
  const ClassDiary({Key? key, this.studentDairyId}) : super(key: key);
  final studentDairyId;
  @override
  State<ClassDiary> createState() => _ClassDiaryState();
}

class _ClassDiaryState extends State<ClassDiary> {
  final TextEditingController _dairyController = TextEditingController();
  final TextEditingController _remarksController = TextEditingController();
  var viewDairyDetails;
  var viewDairyDetailsNOK;
  fetchDairyView() async {
    var res =
        await UserAPI().getViewDairy(context, widget.studentDairyId.toString());
    if (res != null && res['status'] == 'OK') {
      setState(() {
        viewDairyDetails = res['details'];

        print('qwert$viewDairyDetails');
      });
    } else {
      setState(() {
        print('objectttttttttttt');
        viewDairyDetailsNOK = res['status'];
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchDairyView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tWhite,
      appBar: globalAppBar(context, "diary".tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: viewDairyDetails == null
              ? Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                      boxShadow: [tBoxShadow],
                      color: tWhite,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                )
              // Container(
              //     alignment: Alignment.center,
              //     child: SpinKitThreeBounce(
              //       color: tPrimaryColor,
              //       size: 30.0,
              //     ),
              //   )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      decoration: BoxDecoration(
                          color: tWhite,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: [tBoxShadow]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClassTimeTable(
                            viewDairyDetails: viewDairyDetails,
                          ),
                          Divider(
                            color: tGray,
                            height: 2.h,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            'write_diary'.tr,
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 1.h),

                          GlobalTextFieldWidget(
                            readOnly: false,
                            maxLines: 8,
                            controller: _dairyController,
                            hinttext: viewDairyDetails['student_dairy_details']['dairy']
                          ),
                          SizedBox(height: 2.h),

                          Text(
                            'remarks'.tr,
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 1.h),

                          GlobalTextFieldWidget(
                            readOnly: false,
                            maxLines: 1,
                            hinttext: viewDairyDetails['student_dairy_details']
                                ['remarks'],
                            controller: _remarksController,
                          ),
                          SizedBox(height: 2.h),

                          Text(
                            'submission_date'.tr,
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 1.h),

                          SubmissionDateText(
                            submissionDate:
                                viewDairyDetails['student_dairy_details']
                                    ['submission_date'],
                          ),
                          SizedBox(height: 2.h),

                          Text(
                            'attached_document'.tr,
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 2.h),

                          AttachedDocument(
                            viewDairyDetails: viewDairyDetails,
                          ),
                          SizedBox(height: 2.h),
                          // Container(
                          //   padding: EdgeInsets.only(left: 20.w, right: 20.w),
                          //   child: Button(
                          //     borderSide: BorderSide(
                          //       color: tPrimaryColor,
                          //     ),
                          //     color: tPrimaryColor,
                          //     textcolor: tWhite,
                          //     bottonText: 'Mark as complete',
                          //     onTap: (startLoading, stopLoading, btnState) async {
                          //       startLoading();
                          //       stopLoading();
                          //     },
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    viewDairyDetails['student_dairy_status'] ==
                            STATUS_PENDING_MARK
                        ? GestureDetector(
                            onTap: () async {
                              Map<String, String> params = {
                                'student_has_dairy_id':
                                    widget.studentDairyId.toString()
                              };
                              print('vijaya${params}');
                              var res =
                                  await UserAPI().markAsRead(context, params);
                              print(res);
                              if (res != null && res['status'] == 'OK') {
                                Estu.forceNavigateTo(
                                    context,
                                    ClassDiary(
                                      studentDairyId: widget.studentDairyId,
                                    ));
                                print(res);
                              } else {
                                Estu.createAlert(
                                    context, 'Oops', res['error'].toString());
                              }
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: isTab(context) ? 10.w : 17.w),
                              padding: EdgeInsets.symmetric(vertical: 1.3.h),
                              // height: isTab(context) ? 4.5.h : 5.h,
                              decoration: BoxDecoration(
                                boxShadow: [tBoxShadow],
                                color: tPrimaryColor,
                                border: Border.all(color: tPrimaryColor),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "mark_as_complete".tr,
                                style: TextStyle(
                                    color: tWhite,
                                    fontWeight: FontWeight.w700,
                                    fontSize: isDesktop(context)
                                        ? 3.5.sp
                                        : isTab(context)
                                            ? 10.sp
                                            : 13.sp),
                              ),
                            ),
                          )
                        : Container(),
                    // GestureDetector(
                    //     onTap: () {
                    //       Estu.navigateBack(context);
                    //     },
                    //     child: Container(
                    //       margin: EdgeInsets.symmetric(
                    //           horizontal: isTab(context) ? 10.w : 17.w),
                    //       padding: EdgeInsets.symmetric(vertical: 1.3.h),
                    //       // height: isTab(context) ? 4.5.h : 5.h,
                    //       decoration: BoxDecoration(
                    //         boxShadow: [tBoxShadow],
                    //         color: tPrimaryColor,
                    //         border: Border.all(color: tPrimaryColor),
                    //         borderRadius: BorderRadius.circular(4),
                    //       ),
                    //       alignment: Alignment.center,
                    //       child: Text(
                    //         "Complete",
                    //         style: TextStyle(
                    //             color: tWhite,
                    //             fontWeight: FontWeight.w700,
                    //             fontSize: isDesktop(context)
                    //                 ? 3.5.sp
                    //                 : isTab(context)
                    //                     ? 10.sp
                    //                     : 13.sp),
                    //       ),
                    //     ),
                    //   ),

                    SizedBox(height: 1.h),
                  ],
                ),
        ),
      ),
    );
  }
}
