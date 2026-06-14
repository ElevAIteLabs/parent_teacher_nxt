// import 'package:Estudent_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
// import 'package:Estudent_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

class NotificationsDetailsparentleavePage extends StatefulWidget {
  const NotificationsDetailsparentleavePage(
      {Key? key, this.notificationDetailsId})
      : super(key: key);
  final notificationDetailsId;
  @override
  State<NotificationsDetailsparentleavePage> createState() =>
      _NotificationsDetailsparentleavePageState();
}

class _NotificationsDetailsparentleavePageState
    extends State<NotificationsDetailsparentleavePage> {
  var data;
  var dataNOK;
  bool isRejected = false;
  getnotificatindetailsleaveparentData() async {
    // Define the parameters
    var param = {"id": widget.notificationDetailsId.toString()};

    // Send the request and wait for the response
    var res = await UserAPI().getparentNotificationsleave(context, param);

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(value ?? "N/A"),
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
    getnotificatindetailsleaveparentData();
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
                      Center(
                        child: Text(
                          data['leave_type_name']!.toString(),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal[800],
                          ),
                        ),
                        // _buildInfoRow(data['leave_type_name']?.toString()),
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
                              Text("From"),
                              _buildInfoRow(formatDate(
                                  data['from_date']?.toString() ?? "")),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text("To"),
                              _buildInfoRow(formatDate(
                                  data['to_date']?.toString() ?? "")),
                            ],
                          ),
                        ],
                      ),
                      // SizedBox(height: 8.0),
                      // _buildInfoRow("Title:", data['leave_type_name']?.toString()),
                      SizedBox(height: 8.0),

                      Center(
                          child:
                              _buildInfoRow(data['leave_reason']?.toString())),

                      SizedBox(height: 1.h),
                      // Center(
                      //     child:
                      //         _buildInfoRow(data['status']?.toString())),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 3.w, vertical: 0.6.h),
                            decoration: BoxDecoration(
                              // boxShadow: isRejected ? [tBoxShadow] : null,
                              color: tWhite,
                              border: Border.all(
                                  color:
                                      isRejected ? tredcolor : tPrimaryColor),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              getLeaveStatus(data['status']),

                              // isRejected ? "rejected".tr : "approved".tr ,
                              style: TextStyle(
                                  color: isRejected ? tredcolor : tPrimaryColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: isTab(context) ? 10.sp : 13.sp),
                            ),
                          ),
                        ],
                      ),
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
