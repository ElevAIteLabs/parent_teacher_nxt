import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/buttonstext.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:NXT_School_managment_teacher_parent/views/dairy/components/viewViewr.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher_string.dart';

class AttachedDocument extends StatefulWidget {
  const AttachedDocument({required this.details});
  final details;
  @override
  State<AttachedDocument> createState() => _AttachedDocumentState();
}

class _AttachedDocumentState extends State<AttachedDocument> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isTab(context) ? 3.w : 3.w, vertical: isTab(context) ? 0.h : 0.h),
      padding: EdgeInsets.symmetric(vertical: isTab(context) ? 2.h : 2.h),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), color: tBackground),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: isTab(context) ? 3.w : 3.w, vertical: isTab(context) ? 0.h : 0.h),
        padding: EdgeInsets.symmetric(
          vertical: isTab(context) ? 3.w : 3.w,
        ),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            image: DecorationImage(
              image: AssetImage(Images.DOCUMENT),
              fit: BoxFit.cover,
            )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Container(
            //   height: isTab(context) ? 70 : 40,
            //   width: isTab(context) ? 30.w : 30.w,
            //   child: ButtonText(
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //       children: [
            //         Image.asset(
            //           Images.EYE,
            //           scale: 3,
            //         ),
            //         Text(
            //           'View',
            //           style: GoogleFonts.nunito(
            //               color: tPrimaryColor,
            //               fontWeight: FontWeight.w600,
            //               fontSize: isTab(context) ? 10.sp : 13.sp),
            //         ),
            //       ],
            //     ),
            //     borderSide: BorderSide(
            //       color: tWhite,
            //     ),
            //     color: tWhite,
            //     // textcolor: tPrimaryColor,
            //     // bottonText: 'View',
            //     onTap: (startLoading, stopLoading, btnState) async {
            //       // startLoading();
            //       print(widget.details['document']);
            //       Estu.navigateTo(context,
            //           PDFWebView(pdfUrl: '${widget.details['document']}'));
            //       stopLoading();
            //     },
            //   ),
            // ),
            Container(
              height: isTab(context) ? 70 : 40,
              width: isTab(context) ? 35.w : 35.w,
              child: ButtonText(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        Images.DOWNLOAD,
                        scale: isTab(context) ? 2 : 3,
                      ),
                      Text(
                        'Download',
                        style: GoogleFonts.nunito(color: tPrimaryColor, fontWeight: FontWeight.w600, fontSize: isTab(context) ? 10.sp : 13.sp),
                      ),
                    ],
                  ),
                  borderSide: BorderSide(
                    color: tWhite,
                  ),
                  color: tWhite,
                  // textcolor: tPrimaryColor,
                  // bottonText: 'View',
                  onTap: (startLoading, stopLoading, btnState) async {
                    launchUrlString(
                      widget.details['document'],
                      mode: LaunchMode.externalApplication,
                      webViewConfiguration: WebViewConfiguration(
                        enableDomStorage: false,
                        enableJavaScript: false,
                      ),
                    );
                    stopLoading();
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
