// ignore_for_file: prefer_const_declarations

// import 'package:Estudent_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/notification/componants/wedview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:html/parser.dart' show parse;
class StudentNoticesDetailsPage extends StatefulWidget {
  const StudentNoticesDetailsPage({Key? key, this.notificationDetailsId})
      : super(key: key);
  final notificationDetailsId;
  @override
  State<StudentNoticesDetailsPage> createState() =>
      _StudentNoticesDetailsPageState();
}

class _StudentNoticesDetailsPageState extends State<StudentNoticesDetailsPage> {
  var data;
  var dataNOK;

  getnotificatindetailsDatanotice() async {
    // Define the parameters
    var param = {"id": widget.notificationDetailsId.toString()};
    // var param = {"id": "11098"};

    // Send the request and wait for the response
    var res =
    await UserAPI().getparentNoticeNotificationsnotice(context, param);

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


  // Import your WebViewPage











  Widget _buildInfoRow1(String? value, BuildContext context) {
    // Function to clean HTML markup from URLs
    String _cleanUrl(String rawUrl) {
      final document = parse(rawUrl);
      final cleanUrl = document.body?.text.trim() ?? rawUrl;
      return cleanUrl.replaceAll(RegExp(r'</?[^>]+>'), '').trim();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: MediaQuery.of(context).size.width * 0.7,
          child: HtmlWidget(
            value ?? '',
            textStyle: const TextStyle(overflow: TextOverflow.ellipsis),
            onTapUrl: (url) async {
              print('Tapped URL: $url'); // Debug log
              // Clean the URL to remove any HTML markup
              final cleanedUrl = _cleanUrl(url);
              final uri = Uri.tryParse(cleanedUrl);
              if (uri == null) {
                print('Invalid URL: $cleanedUrl');
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Invalid URL'),
                    content: Text('The URL is malformed: $cleanedUrl'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
                return false;
              }
              try {
                // Navigate to an in-app WebView to display the URL
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => WebViewScreen(url: uri.toString()),
                  ),
                );
                print('Successfully navigated to WebView: $cleanedUrl');
                return true;
              } catch (e) {
                print('Error navigating to WebView: $e');
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Error'),
                    content: Text('Failed to open the link: $cleanedUrl\nError: $e'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
                return false;
              }
            },
          ),
        ),
      ],
    );
  }

// WebView screen to display the URL




  Widget _buildInfoRow(String? value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Text(value ?? "N/A"),
          // child: 
          
          // HtmlWidget(
          //    value!,
          // ),


        Container(
          // color: tGray,
          width: MediaQuery.of(context).size.width * 0.7,
          child: HtmlWidget(
            value!,
            textStyle: TextStyle(overflow: TextOverflow.ellipsis),
          ),
        )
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

// import 'package:url_launcher/url_launcher.dart';



  Future<void> _launchURL(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Show error or fallback
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Could not open the link'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        ),
      );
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
                        child: GestureDetector(
                          onTap: () {
                            print(data);
                          },
                          child: Text(
                            data['title']?.toString() ?? 'No Data Found ?',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal[800],
                            ),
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
                      Center(
                        child: _buildInfoRow1(
                            // html_parser
                            //         .parse(data['description']?.toString() ?? '')
                            //         .body
                            //         ?.text ??
                            //     '',
                            //  HtmlWidget('Hello World!')
                            data['description']?.toString(),context),
                      ),

                      Container(
                        width: double.infinity,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: (data['notice_image'] != null && data['notice_image'].toString().isNotEmpty)
                            ? GestureDetector(
                          onTap: () async {
                            final fileUrl = data['notice_image']?.toString() ?? '';
                            if (fileUrl.isNotEmpty) {
                              print('Attempting to launch image URL: $fileUrl'); // Debug log
                              await _launchURL( fileUrl);
                            } else {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: tWhite,
                                  title: const Text('Data not found'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(),
                                      child: const Text('OK'),
                                    ),
                                  ],
                                ),
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            decoration: BoxDecoration(
                              color: tPrimaryColor,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: Colors.white),
                            ),
                            child: Text(
                              'download'.tr,
                              style: TextStyle(
                                color: tWhite,
                                fontWeight: FontWeight.w700,
                                fontSize: isTab(context) ? 15.sp : 13.sp,
                              ),
                            ),
                          ),
                        )
                            : const SizedBox.shrink(),
                      )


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
