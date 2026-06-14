import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/attachmentDocument.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/classTimeTable.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/submissionDateText.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/global_textformfield_widegt.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

class ViewAssignment extends StatefulWidget {
  const ViewAssignment({Key? key, this.assignmentDetailsId}) : super(key: key);
  final assignmentDetailsId;
  @override
  State<ViewAssignment> createState() => _ViewAssignmentState();
}

class _ViewAssignmentState extends State<ViewAssignment> {
  final TextEditingController _dairyController = TextEditingController();
  var viewAssignmentDetails;
  var viewDairyDetailsNOK;
  fetchDairyView() async {
    var res = await UserAPI()
        .getViewAssignment(context, widget.assignmentDetailsId.toString());
    if (res != null && res['status'] == 'OK') {
      setState(() {
        viewAssignmentDetails = res['details'];

        print('qwert$viewAssignmentDetails');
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
      appBar: globalAppBar(context, "Assignment".tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: viewAssignmentDetails == null
              ? Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height,
                    decoration: BoxDecoration(
                      boxShadow: [tBoxShadow],
                      color: tWhite,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                )

              // Container(
              //     alignment: Alignment.center,
              //     child: CircularProgressIndicator(
              //       color: tPrimaryColor,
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
                          AssignmentTimeTable(
                            viewAssignmentDetails: viewAssignmentDetails,
                          ),
                          Divider(
                            color: tGray,
                            height: 2.h,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            'Assignment',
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
                            hinttext:
                                viewAssignmentDetails['assignment_details']
                                    ['assessment'],
                          ),
                          SizedBox(height: 2.h),

                          // Text(
                          //   'remarks'.tr,
                          //   style: TextStyle(
                          //       color: tBlack,
                          //       fontSize: isTab(context) ? 9.sp : 13.sp,
                          //       fontWeight: FontWeight.w600),
                          // ),
                          // SizedBox(height: 1.h),

                          // GlobalTextFieldWidget(
                          //   readOnly: false,
                          //   maxLines: 1,
                          //   hinttext: 'vgjnvnjv',
                          //   controller: _remarksController,
                          // ),
                          // SizedBox(height: 2.h),

                          Text(
                            'submission_date'.tr,
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 1.h),

                          AssignmentSubmissionDate(
                              submissionDate:
                                  viewAssignmentDetails['assignment_details']
                                      ['submission_date']),
                          SizedBox(height: 2.h),

                          Text(
                            'attached_document'.tr,
                            style: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 13.sp,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 2.h),

                          AssignmentDocument(
                            viewAssignmentDetails: viewAssignmentDetails,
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
                    viewAssignmentDetails['student_assignment_status'] ==
                            STATUS_PENDING_MARK
                        ? GestureDetector(
                            onTap: () async {
                              Map<String, String> params = {
                                'student_has_assessment_id':
                                    viewAssignmentDetails['id'].toString()
                              };
                              print('vijaya${params}');
                              var res = await UserAPI()
                                  .markAsReadAssessment(context, params);
                              print(res);
                              if (res != null && res['status'] == 'OK') {
                                Estu.forceNavigateTo(
                                    context,
                                    ViewAssignment(
                                      assignmentDetailsId:
                                          widget.assignmentDetailsId,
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
                                borderRadius: BorderRadius.circular(6),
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
