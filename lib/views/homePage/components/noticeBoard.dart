import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';
import '../../../teacherViews/homePage/notification_teacher/components/noticeborddetailspage.dart';

class NoticeBoardPage extends StatefulWidget {
  const NoticeBoardPage({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  _NoticeBoardPageState createState() => _NoticeBoardPageState();
}

class _NoticeBoardPageState extends State<NoticeBoardPage> {
  var noticeBoardDetails;
  var resNok;

  fetchNoticeBoardDetails() async {
    var response = await UserAPI().getNoticeBoardDetails(
        context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        noticeBoardDetails = response['details'];
      });
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    fetchNoticeBoardDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: globalAppBar(
        context,
        'notice_board'.tr,
      ),
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
            // color: tWhite,
            // boxShadow: [tBoxShadow],
            // borderRadius: BorderRadius.circular(10.0),
            // border: Border.all(color: Colors.white)
            ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.0.h),
          child: resNok == 'NOK'
              ? _buildNoNoticeFound()
              : noticeBoardDetails == null
                  ? _buildLoadingIndicator()
                  : _buildNoticeBoardDetails(),
        ),
      ),
    );
  }

  Widget _buildNoNoticeFound() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
      decoration: BoxDecoration(
          color: tWhite,
          boxShadow: [tBoxShadow],
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: Colors.white)),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'notice_board'.tr,
                style: TextStyle(
                  fontSize: isTab(context) ? 9.sp : 12.sp,
                  color: tGray,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Divider(
            color: tDivider,
            height: isTab(context) ? 3.h : 3.h,
          ),
          Text('no_notice_found'.tr),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: EdgeInsets.all(10),
      child: Center(
        child: CircularProgressIndicator(
          color: Colors.blue,
          // size: loaderWidth ,
        ),
      ),
    );
  }

  Widget _buildNoticeBoardDetails() {
    return ListView.builder(
      itemCount: noticeBoardDetails.length,
      itemBuilder: (context, index) {
        var noticeBoardDetail = noticeBoardDetails[index];
        return Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          decoration: BoxDecoration(
              color: tWhite, borderRadius: BorderRadius.circular(10)),
          child: GestureDetector(
            onTap: () {
              // if (noticeBoardDetail['notice_image'] != null &&
              //     noticeBoardDetail['notice_image'].toString().isNotEmpty) {
              Estu.navigateTo(
                context,
                PrincipalNoticeDetails(
                  NoticeImage:
                      (noticeBoardDetail['notice_image']?.toString() ?? '')
                              .isNotEmpty
                          ? noticeBoardDetail['notice_image'].toString()
                          : 'Default_Image_Path_or_Message',
                  Description: noticeBoardDetail['description'].toString(),
                  Tital: noticeBoardDetail['title'].toString(),
                ),
              );
              // }
            },
            child: _buildNoticeCard(noticeBoardDetail),
          ),
        );
      },
    );
  }

  Widget _buildNoticeCard(noticeBoardDetail) {
    return Column(
      children: [
        // Row(
        //   children: [
        //     Text(
        //       'notice_board'.tr,
        //       style: TextStyle(
        //         fontSize: isTab(context) ? 9.sp : 12.sp,
        //         color: tGray,
        //         fontWeight: FontWeight.w600,
        //       ),
        //     ),
        //   ],
        // ),

        // Divider(
        //   color: tDivider,
        //   thickness: 3,
        //   height: isTab(context) ? 3.h : 3.h,
        // ),

        // SizedBox(
        //   height: 2.h,
        // ),
        Text(
          noticeBoardDetail['title'].toString(),
          style: TextStyle(
            fontSize: isTab(context) ? 9.sp : 12.sp,
            color: tBlack,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(
          height: 2.h,
        ),
        // HtmlWidget(
        //   noticeBoardDetail['description'].toString(),
        // ),
        SizedBox(
          height: isTab(context) ? 2.h : 2.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              children: [
                Icon(
                  Icons.account_circle,
                  color: Colors.grey, // Subtle icon color
                  size: isTab(context) ? 12.sp : 16.sp,
                ),
                SizedBox(width: 6.0), // Space between icon and text
                Text(
                  '${noticeBoardDetail['designation'] ?? 'N/A'}', // Default text if designation is null
                  style: TextStyle(
                    fontSize: isTab(context) ? 10.sp : 14.sp,
                    color: tBlack,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5, // Adds a slight spacing for readability
                  ),
                ),
              ],
            )
          ],
        ),

        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: tPrimaryColor, // Set a nice background color
            padding: EdgeInsets.symmetric(
                horizontal: 16.0, vertical: 0.0), // Add padding
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                  8.0), // Rounded corners for a softer look
            ),
          ),
          onPressed: () {
            Estu.navigateTo(
              context,
              PrincipalNoticeDetails(
                NoticeImage:
                    (noticeBoardDetail['notice_image']?.toString() ?? '')
                            .isNotEmpty
                        ? noticeBoardDetail['notice_image'].toString()
                        : 'Default_Image_Path_or_Message',
                Description: noticeBoardDetail['description'].toString(),
                Tital: noticeBoardDetail['title'].toString(),
              ),
            );
          },
          child: Text(
            "View Details",
            style: TextStyle(
              color:
                  tWhite, // Text color to contrast with the button background
              fontSize: isTab(context)
                  ? 6.sp
                  : isDesktop(context)
                      ? 3.5.sp
                      : 12.sp, // Font size for better readability
              fontWeight: FontWeight.bold, // Bold font for emphasis
            ),
          ),
        ),
        SizedBox(
          height: 2.h,
        ),
      ],
    );
  }
}
