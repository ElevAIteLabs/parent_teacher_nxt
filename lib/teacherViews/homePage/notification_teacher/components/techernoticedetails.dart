// ignore_for_file: prefer_const_declarations

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationNoticesDetailsPage extends StatefulWidget {
  const NotificationNoticesDetailsPage({Key? key, this.notificationDetailsId})
      : super(key: key);
  final notificationDetailsId;
  @override
  State<NotificationNoticesDetailsPage> createState() =>
      _NotificationNoticesDetailsPageState();
}

class _NotificationNoticesDetailsPageState
    extends State<NotificationNoticesDetailsPage> {
  var data;
  var dataNOK;

  getnotificatindetailsDatanotice() async {
    // Define the parameters
    var param = {"id": widget.notificationDetailsId.toString()};
    // var param = {"id": "11098"};

    // Send the request and wait for the response
    var res =
        await UserAPI().getTeacherNoticeNotificationsDetails(context, param);

    // Print the full response to debug
    print("Full response: ${res.toString()}");

    // Check if the response contains the expected 'status' key
    if (res.containsKey('status') && res['status'] == 'OK') {
      setState(() {
        // Check if the response contains the expected 'message' key
        if (res.containsKey('message')) {
          data = res['message'];
          print("OK _> ${data.toString()}");
        } else {
          print("Response does not contain 'message' key");
        }
      });
    } else {
      setState(() {
        dataNOK = res.containsKey('status') ? res['status'] : 'Unknown error';
        print("NOK _> ${dataNOK.toString()}");
      });
    }
  }

  Widget _buildInfoRow(String? value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Text(value ?? "N/A"),
        // Container(
        //   // color: tGray,
        //   width: MediaQuery.of(context).size.width * 0.7,
        //   child: HtmlWidget(
        //     value!,
        //     textStyle: TextStyle(overflow: TextOverflow.ellipsis),
        //   ),
        // )
      ],
    );
  }

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty && dateStr.length >= 10) {
      return dateStr.substring(0, 10);
    }
    return dateStr;
  }

  @override
  void initState() {
    super.initState();
    getnotificatindetailsDatanotice();
  }

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    // final ;
    return Scaffold(
      appBar: globalAppBar(context, "Notification Details".tr),
      body: data != null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  width: double.infinity,
                  padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        offset: Offset(0, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Center(
                      //   child: Text(
                      //     data['leave_type_name']?.toString() ??
                      //         'No Data Found ?',
                      //     style: TextStyle(
                      //       fontSize: 20,
                      //       fontWeight: FontWeight.bold,
                      //       color: Colors.teal[800],
                      //     ),
                      //   ),
                      // ),
                      Center(
                        child: Text(
                          data['title']?.toString() ?? 'No Data Found ?',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal[800],
                          ),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildInfoRow(
                              formatDate(data['from_date']?.toString() ?? "")),
                          _buildInfoRow(
                              formatDate(data['to_date']?.toString() ?? "")),
                        ],
                      ),
                      SizedBox(height: 8.0),
                      // Center(
                      //   child: _buildInfoRow(
                      //       data['description']?.toString() ?? ''),
                      // ),
                      // Image(image: NetworkImage(data['notice_image'].toString())),
                      Container(
                        child: Column(
                          children: [
                            Center(
                              child: _buildInfoRow(
                                  // html_parser
                                  //         .parse(
                                  //             data['description']?.toString() ??
                                  //                 '')
                                  //         .body
                                  //         ?.text ??
                                  //     '',
                                  data['description']?.toString()),
                            ),
                          ],
                        ),
                      ),
                      Container(
                          child: data['notice_image'].isNotEmpty
                              ? Center(
                                  child: GestureDetector(
                                      onTap: () {
                                        final fileUrl =
                                            data['notice_image']?.toString() ??
                                                '';

                                        if (fileUrl.isNotEmpty) {
                                          _launchURL(fileUrl);
                                        } else {
                                          // Handle the case where the URL is empty or invalid
                                          showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              title: Text('Data not found'),
                                              // content: Text('No valid URL provided.'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.of(context)
                                                          .pop(),
                                                  child: Text('OK'),
                                                ),
                                              ],
                                            ),
                                          );
                                        }
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: tPrimaryColor,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          border:
                                              Border.all(color: Colors.white),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text('download'.tr,
                                              style: TextStyle(
                                                  // color: tBlack,
                                                  color: tWhite,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: isTab(context)
                                                      ? 15.sp
                                                      : 13.sp)),
                                        ),
                                      )),
                                )
                              : Text("")),
                    ],
                  ),
                ),
              ],
            )
          : Center(
              child: CircularProgressIndicator(),
            ),
    );
  }
}
