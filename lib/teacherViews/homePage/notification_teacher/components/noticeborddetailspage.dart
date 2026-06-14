import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
// import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class PrincipalNoticeDetails extends StatefulWidget {
  const PrincipalNoticeDetails({
    Key? key,
    this.NoticeImage,
    this.Description,
    this.Tital,
  }) : super(key: key);

  final String? NoticeImage;
  final String? Description;
  final String? Tital;

  @override
  State<PrincipalNoticeDetails> createState() => _PrincipalNoticeDetailsState();
}

class _PrincipalNoticeDetailsState extends State<PrincipalNoticeDetails> {
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  bool hasValidImage(String? url) {
    return url != null &&
        url.toLowerCase() != 'null' && // Prevent string "null"
        url.trim().isNotEmpty &&
        url != 'Default_Image_Path_or_Message';
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.NoticeImage;
    return Scaffold(
      appBar: globalAppBar(context, "Notice Details".tr),
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 1.h),
        padding: EdgeInsets.symmetric(
          horizontal: isTab(context) ? 3.w : 3.w,
          vertical: isTab(context) ? 3.h : 3.h,
        ),
        decoration: BoxDecoration(
          color: tWhite,
          boxShadow: [tBoxShadow],
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: tWhite),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (widget.Tital != null)
                Text(
                  widget.Tital!,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[800],
                  ),
                )
              else
                Text('', style: TextStyle(fontSize: 20, color: Colors.red)),

              if (widget.Description != null)
                // Text('', style: TextStyle(fontSize: 20, color: Colors.red))
                HtmlWidget(
                  widget.Description.toString(),
                )
              else
                Text('', style: TextStyle(fontSize: 14, color: Colors.grey)),

// Use a helper check

              if (hasValidImage(imageUrl)) ...[
                Center(
                  child: GestureDetector(
                    onTap: () {
                      if (hasValidImage(imageUrl)) {
                        _launchURL(imageUrl!);
                        print("Image URL: $imageUrl");
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: tPrimaryColor,
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(color: Colors.white),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'download'.tr,
                          style: TextStyle(
                            color: tWhite,
                            fontWeight: FontWeight.w700,
                            fontSize: isTab(context) ? 10.sp : 13.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ] else ...[
                const SizedBox.shrink(), // Hide completely
              ]

              // ✅ Replaces empty Text
            ],
          ),
        ),
      ),
    );
  }
}
