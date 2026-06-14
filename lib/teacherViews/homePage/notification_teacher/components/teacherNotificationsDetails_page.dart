import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationsDetailsPage extends StatefulWidget {
  const NotificationsDetailsPage({Key? key, this.notificationDetailsId})
      : super(key: key);
  final notificationDetailsId;
  @override
  State<NotificationsDetailsPage> createState() =>
      _NotificationsDetailsPageState();
}

class _NotificationsDetailsPageState extends State<NotificationsDetailsPage> {
  var data;
  var dataNOK;
  bool isRejected = false;
  getnotificatindetailsData() async {
    // Define the parameters
    var param = {"id": widget.notificationDetailsId.toString()};

    // Send the request and wait for the response
    var res = await UserAPI().getTeacherNotificationsDetails(context, param);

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
      //  setState(() {
      //   dataNOK = res['status'];
      //   print("NEXT CLASS _ ${res.toString()}");
      // });
      setState(() {
        dataNOK = res.containsKey('status') ? res['status'] : 'Unknown error';
        print("NOK _> ${dataNOK.toString()}");
      });
    }
  }

  Widget _buildInfoRow(String? value) {
    return Text(value ?? "N/A",
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: isTab(context) ? 8.sp : 10.sp,
        ));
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
    getnotificatindetailsData();
  }

  Future<void> _launchURL(String url, BuildContext context) async {
    try {
      if (await canLaunch(url)) {
        await launch(url);
      } else {
        // Show a warning at the bottom of the screen if the URL cannot be opened
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                "Could not open this image. The URL might be broken or unavailable."),
            backgroundColor: Colors.black,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      // Handle any exceptions and show the warning message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Could not open this image. The URL might be broken or unavailable."),
          backgroundColor: Colors.black,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Center(
                            child: Text(
                              data['leave_type_name']!.toString(),
                              style: TextStyle(
                                fontSize: isTab(context) ? 10.sp : 12.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal[800],
                              ),
                            ),
                            // _buildInfoRow(data['leave_type_name']?.toString()),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 3.w, vertical: 0.4.h),
                                decoration: BoxDecoration(
                                  // boxShadow: isRejected ? [tBoxShadow] : null,
                                  color: tWhite,
                                  border: Border.all(
                                      color: isRejected
                                          ? tredcolor
                                          : tPrimaryColor),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  getLeaveStatus(data['status']),

                                  // isRejected ? "rejected".tr : "approved".tr ,
                                  style: TextStyle(
                                      color: isRejected
                                          ? tredcolor
                                          : tPrimaryColor,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isTab(context) ? 11.sp : 13.sp),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      SizedBox(height: 2.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "From",
                                style: TextStyle(
                                  fontSize: isTab(context) ? 9.sp : 10.sp,
                                ),
                              ),
                              _buildInfoRow(formatDate(
                                data['from_date']?.toString() ?? "",
                              )),
                            ],
                          ),
                          // Center(
                          //   child: _buildInfoRow(
                          //       data['description']?.toString() ?? ''),
                          // ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text("To",
                                  style: TextStyle(
                                    fontSize: isTab(context) ? 9.sp : 10.sp,
                                  )),
                              _buildInfoRow(formatDate(
                                  data['to_date']?.toString() ?? "")),
                            ],
                          ),
                        ],
                      ),
                      // SizedBox(height: 8.0),
                      // _buildInfoRow("Title:", data['leave_type_name']?.toString()),
                      SizedBox(height: 8.0),

                      Container(
                        width: double.infinity,
                        child: Center(
                            child: _buildInfoRow(
                                data['leave_reason']?.toString())),
                      ),

                      SizedBox(height: 1.h),
                      // Center(
                      //     child:
                      //         _buildInfoRow(data['status']?.toString())),
                      data['document_uploaded'] != null &&
                              data['document_uploaded'].toString().isNotEmpty
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Image Container with Border
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.grey,
                                        width: 2), // Border around image
                                    borderRadius: BorderRadius.circular(
                                        8), // Rounded corners
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                        6), // Rounded image corners
                                    child: Image.network(
                                      data['document_uploaded'].toString(),
                                      fit: BoxFit.cover,
                                      loadingBuilder: (BuildContext context,
                                          Widget child,
                                          ImageChunkEvent? loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child; // The image is loaded, so display it.
                                        } else {
                                          return Center(
                                            child: CircularProgressIndicator(
                                              value: loadingProgress
                                                          .expectedTotalBytes !=
                                                      null
                                                  ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      (loadingProgress
                                                          .expectedTotalBytes!)
                                                  : null, // Progress of the loading
                                            ),
                                          );
                                        }
                                      },
                                      errorBuilder: (BuildContext context,
                                          Object exception,
                                          StackTrace? stackTrace) {
                                        return Center(
                                          child: Icon(
                                            Icons.broken_image,
                                            color: Colors
                                                .grey, // Show an error icon if the image fails to load
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    height:
                                        10), // Some space between the image and download button

                                // Download Button
                                GestureDetector(
                                  onTap: () => _launchURL(
                                      data['document_uploaded'].toString(),
                                      context),
                                  child: Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 30),
                                    padding: EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 20),
                                    decoration: BoxDecoration(
                                      color:
                                          tPrimaryColor, // Button background color
                                      borderRadius: BorderRadius.circular(
                                          8), // Rounded corners
                                      border: Border.all(
                                          color: tPrimaryColor), // Border color
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.download,
                                            color:
                                                Colors.white), // Download icon
                                        SizedBox(width: 5),
                                        Text(
                                          "Download",
                                          style: TextStyle(
                                            color: Colors
                                                .white, // Button text color
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Center(
                              child: Text("No document uploaded"),
                            )
                    ],
                  ),
                ),
              ],
            )
          : buildShimmerEffect(), // Show shimmer when data is loading
    );
  }

// Shimmer loading effect
  Widget buildShimmerEffect() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Shimmer container for the title
              Container(
                width: double.infinity,
                height: 20.0,
                color: Colors.white,
              ),
              SizedBox(height: 16.0),
              // Shimmer container for leave type and status
              Container(
                width: double.infinity,
                height: 20.0,
                color: Colors.white,
              ),
              SizedBox(height: 16.0),
              // Shimmer container for from date and to date
              Container(
                width: double.infinity,
                height: 20.0,
                color: Colors.white,
              ),
              SizedBox(height: 16.0),
              // Shimmer container for leave reason
              Container(
                width: double.infinity,
                height: 20.0,
                color: Colors.white,
              ),
              SizedBox(height: 16.0),
              // Shimmer container for image
              Container(
                width: 100,
                height: 100,
                color: Colors.white,
              ),
              SizedBox(height: 16.0),
              // Shimmer container for download button
              Container(
                width: double.infinity,
                height: 40.0,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

getLeaveStatus(int status) {
  switch (status) {
    case STATUS_ACCEPTED:
      return 'Approved';
    case STATUS_REJECT:
      return 'Rejected';
    case STATUS_PENDING:
      return 'Pending';

    default:
      return 'Pending';
  }
}
