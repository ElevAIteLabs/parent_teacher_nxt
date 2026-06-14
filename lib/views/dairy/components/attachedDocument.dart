import 'package:NXT_School_managment_teacher_parent/views/dairy/components/buttonText.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:get/get.dart';
// import 'package:image_gallery_saver/image_gallery_saver.dart';

import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../../../constants/constants.dart';
import '../../../constants/imageConstant.dart';
import '../../../responsive.dart';
import 'package:http/http.dart' as http;

class AttachedDocument extends StatefulWidget {
  const AttachedDocument({Key? key, this.viewDairyDetails}) : super(key: key);
  final viewDairyDetails;

  @override
  State<AttachedDocument> createState() => _AttachedDocumentState();
}

class _AttachedDocumentState extends State<AttachedDocument> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void _showFullImageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            width: 80.w, // Adjust the width as needed
            height: 40.h, // Adjust the height as needed
            child: Image.network(
              widget.viewDairyDetails['student_dairy_details']['document'],
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }

  Future<Uint8List?> _getNetworkImageData(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return response.bodyBytes;
      }
    } catch (e) {
      print('Error downloading image: $e');
    }
    return null;
  }

  Future<void> _saveImageToGallery(String url) async {
    final imageData = await _getNetworkImageData(url);
    if (imageData != null) {
      // final result = await ImageGallerySaver.saveImage(imageData);
      // if (result['isSuccess']) {
      //   print('Image saved to gallery successfully.');
      //   // Show a confirmation message here if needed.
      // } else {
      //   print('Failed to save image to gallery.');
      //   // Show an error message here if needed.
      // }
    } else {
      print('Image data is null. Failed to download image.');
      // Show an error message here if needed.
    }
  }

  // final ChromeSafariBrowser browser = new ChromeSafariBrowser();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6), color: tBackground),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.h),
        padding: EdgeInsets.symmetric(vertical: 3.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            image: DecorationImage(
              image: NetworkImage(
                  widget.viewDairyDetails['student_dairy_details']['document']),
              fit: BoxFit.cover,
            )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Container(
            //   // height: isTab(context) ? 70 : 40,
            //   width: 30.w,
            //   child: ButtonText(
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //         children: [
            //           Image.asset(
            //             Images.VIEW,
            //             scale: 3,
            //           ),
            //           Text(
            //             'view'.tr,
            //             style: TextStyle(color: tPrimaryColor, fontWeight: FontWeight.w600, fontSize: isTab(context) ? 10.sp : 13.sp),
            //           ),
            //         ],
            //       ),
            //       borderSide: BorderSide(
            //         color: tWhite,
            //       ),
            //       color: tWhite,
            //       // textcolor: tPrimaryColor,
            //       // bottonText: 'View',
            //       onTap: (startLoading, stopLoading, btnState) async {
            //         startLoading();
            //         Estu.navigateTo(
            //             context,
            //             PDFWebView(
            //               pdfUrl: widget.viewDairyDetails['student_dairy_details']['document'],
            //             ));
            //         // await browser.open(
            //         //     url: Uri.parse(
            //         //         widget.viewDairyDetails['student_dairy_details']
            //         //             ['document']),
            //         //     options: ChromeSafariBrowserClassOptions(
            //         //         android: AndroidChromeCustomTabsOptions(
            //         //             shareState:
            //         //                 CustomTabsShareState.SHARE_STATE_OFF),
            //         //         ios: IOSSafariOptions(barCollapsingEnabled: true)));

            //         stopLoading();
            //       }),
            // ),
            Container(
              // height: isTab(context) ? 70 : 40,
              width: 35.w,
              child: ButtonText(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        Images.DOWNLOAD,
                        scale: 3,
                      ),
                      Text(
                        'download'.tr,
                        style: TextStyle(
                            color: tPrimaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: isTab(context) ? 10.sp : 13.sp),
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
                    startLoading();
                    widget.viewDairyDetails['student_dairy_details']
                                ['document'] ==
                            ""
                        ? showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(255, 255, 255, 1),
                                ),
                                child: Text('No data found',
                                    style: TextStyle(color: Colors.black)),
                              );
                            },
                          )
                        : launchUrlString(
                            widget.viewDairyDetails['student_dairy_details']
                                ['document'],
                            mode: LaunchMode.externalApplication,
                            webViewConfiguration: WebViewConfiguration(
                              enableDomStorage: false,
                              enableJavaScript: false,
                            ),
                          );
                    // print('object');
                    // await _saveImageToGallery(widget
                    //     .viewDairyDetails['student_dairy_details']['document']);
                    stopLoading();
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
