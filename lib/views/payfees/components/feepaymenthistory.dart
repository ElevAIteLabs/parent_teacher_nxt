// ignore_for_file: unused_field

import 'package:NXT_School_managment_teacher_parent/constants/apiConstants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:lottie/lottie.dart';
import 'package:screenshot/screenshot.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../api_services/ApiHelper.dart';
import '../../../api_services/userApi.dart';
import '../../../constants/imageConstant.dart';
import '../../../globalWidgets/button.dart';
import '../../../models/feePaymentHistory.dart';
import '../../../responsive.dart';

class FeePaymentHistory extends StatefulWidget {
  const FeePaymentHistory({Key? key, this.studntDetails, this.tabindex});
  final studntDetails;
  final tabindex;
  @override
  State<FeePaymentHistory> createState() => _FeePaymentHistoryState();
}

class _FeePaymentHistoryState extends State<FeePaymentHistory> {
  ScreenshotController screenshotController = ScreenshotController();

  String _message = "";
  String _path = "";
  // Future<void> _downloadImage(String url,
  //     {AndroidDestinationType? destination,
  //     bool whenError = false,
  //     String? outputMimeType,
  //     name}) async {
  //   String? imageId;
  //   print("imageurl>>>>>>>>>>>>>");
  //   print(url);

  //   if (whenError) {
  //     print('hello------->>>>>>>>');
  //     imageId = await ImageDownloader.downloadImage(url,
  //             outputMimeType: outputMimeType)
  //         .catchError((error) {
  //       if (error is PlatformException) {
  //         String? path = "";
  //         if (error.code == "404") {
  //           print("Not Found Error.");
  //         } else if (error.code == "unsupported_file") {
  //           print("UnSupported FIle Error.");
  //           path = error.details["unsupported_file_path"];
  //         }
  //         setState(() {
  //           _message = error.toString();
  //           _path = path ?? '';
  //         });
  //       }

  //       print(error);
  //     }).timeout(Duration(seconds: 10), onTimeout: () {
  //       print("timeout");
  //       return;
  //     });
  //   } else {
  //     print('hello1------->>>>>>>>');
  //     if (destination == null) {
  //       print('hello3------->>>>>>>>');
  //       imageId = await ImageDownloader.downloadImage(url,
  //           outputMimeType: outputMimeType,
  //           destination: AndroidDestinationType.directoryPictures
  //             ..subDirectory("FeePayment" + ".jpg"));
  //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //         content: Text('Download Successful'),
  //       ));

  //       print(imageId);
  //     } else {
  //       print('hello2------->>>>>>>>');
  //       imageId = await ImageDownloader.downloadImage(
  //         url,
  //         destination: destination,
  //         outputMimeType: outputMimeType,
  //       );
  //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //         backgroundColor: tWhite,
  //         content: Text('Download Successful'),
  //       ));
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Screenshot(
      controller: screenshotController,
      child: Container(
        child: Column(
          children: [
            FutureBuilder<FeePaymentHistoryModel>(
                future: UserAPI().getFeePaymentHistory(
                    context, widget.studntDetails['student_id'].toString()),
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return Column(
                      children: [
                        Container(
                          height: 130,
                          child: SpinKitThreeBounce(
                            color: tPrimaryColor,
                            size: 30.0,
                          ),
                        )
                      ],
                    );
                  }
                  if (snapshot.hasError) {
                    // return Text(snapshot.error.toString());
                    print(snapshot.error.toString());
                  }
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: snapshot.data!.details.length,
                        shrinkWrap: true,
                        physics: ScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          var payhistoryList = snapshot.data!.details[index];
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Card(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: tWhite,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [tBoxShadow]),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 3.w, vertical: 2.h),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Fee payment history',
                                            style: TextStyle(
                                                color: tBlack,
                                                fontSize: isTab(context)
                                                    ? 11.sp
                                                    : 14.sp,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          SizedBox(width: 1.w),
                                          Container(
                                            width: 42.w,
                                            //height: 4.h,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 25),
                                              child: Button(
                                                  borderSide: BorderSide(
                                                    color: tWhite,
                                                  ),
                                                  color: tWhite,
                                                  textcolor: tTextBlue,
                                                  bottonText: 'Download',
                                                  onTap: (startLoading,
                                                      stopLoading,
                                                      btnState) async {
                                                    startLoading();
                                                    // screenshotController
                                                    //     .capture()
                                                    //     .then(
                                                    //         (capturedImage) async {
                                                    //   startLoading();
                                                    //   print('capturedImage');
                                                    //   print(capturedImage);
                                                    //   print('capturedImage');
                                                    //   FirebaseStorage storage =
                                                    //       FirebaseStorage
                                                    //           .instance;
                                                    //   final directory =
                                                    //       (await getApplicationDocumentsDirectory())
                                                    //           .path;
                                                    //   String fileName = DateTime
                                                    //           .now()
                                                    //       .toIso8601String();
                                                    //   var path =
                                                    //       '$directory/$fileName.png';
                                                    //   print('path');
                                                    //   print(path);
                                                    //   File image = await File(
                                                    //           path)
                                                    //       .writeAsBytes(
                                                    //           capturedImage!);
                                                    //   print(image);
                                                    //   Reference ref = storage
                                                    //       .ref()
                                                    //       .child(image
                                                    //               .toString() +
                                                    //           DateTime.now()
                                                    //               .toString());

                                                    //   UploadTask uploadTask =
                                                    //       ref.putFile(image);
                                                    //   print(uploadTask);
                                                    //   setState(() {
                                                    //     stopLoading();
                                                    //   });

                                                    //   uploadTask
                                                    //       .then((res) async {
                                                    //     var url = await res.ref
                                                    //         .getDownloadURL();

                                                    //     print('URL' + url);
                                                    //     print('loading ended');
                                                    //     _downloadImage(url);
                                                    //     _downloadImage(
                                                    //       url,
                                                    //       destination:
                                                    //           AndroidDestinationType
                                                    //               .directoryPictures
                                                    //             ..inExternalFilesDir()
                                                    //             ..subDirectory(
                                                    //                 'Fee Payment' +
                                                    //                     ".png"),
                                                    //     );

                                                    //     ScaffoldMessenger.of(
                                                    //             context)
                                                    //         .showSnackBar(
                                                    //             SnackBar(
                                                    //       content: Text(
                                                    //         'Feepayment Downloaded',
                                                    //       ),
                                                    //     ));
                                                    //   });
                                                    //   stopLoading();
                                                    // });
                                                    var headers =
                                                        await ApiHelper()
                                                            .getHeader(context);
                                                    print(apiBaseUrl +
                                                        FEE_DOWNLOAD +
                                                        headers['auth_code'] +
                                                        '&id=' +
                                                        payhistoryList.id
                                                            .toString());
                                                    //     Estu.launchURL(apiBaseUrl +
                                                    // FEE_DOWNLOAD +
                                                    // headers['auth_code'] +
                                                    // '&id=' +
                                                    // payhistoryList.id
                                                    //     .toString());
                                                    launch(
                                                      apiBaseUrl +
                                                          FEE_DOWNLOAD +
                                                          headers['auth_code'] +
                                                          '&id=' +
                                                          payhistoryList.id
                                                              .toString(),
                                                    );

                                                    stopLoading();
                                                  }),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Table(
                                      border: TableBorder.symmetric(
                                        outside:
                                            BorderSide(color: tGray, width: 1),
                                        inside:
                                            BorderSide(color: tGray, width: 1),
                                      ),
                                      children: [
                                        TableRow(children: [
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    'Payment Id',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    payhistoryList.payFeesId
                                                        .toString(),
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                        ]),
                                        TableRow(children: [
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    index == 1
                                                        ? 'Approal status'
                                                        : 'Collected by',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    index == 1
                                                        ? 'Pending'
                                                        : 'Ram prasad',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : index == 1
                                                                ? 13.sp
                                                                : 11.sp,
                                                        color: index == 1
                                                            ? tPrimaryColor
                                                            : tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                        ]),
                                        TableRow(children: [
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    'Paid on',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    payhistoryList.createdOn
                                                        .toString(),
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                        ]),
                                        TableRow(children: [
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    'Fee type',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    payhistoryList.feeType,
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                        ]),
                                        TableRow(children: [
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    'Payment mode',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    payhistoryList
                                                                .paymentMode ==
                                                            payment_mode_online
                                                        ? 'Online'
                                                        : payhistoryList
                                                                    .paymentMode ==
                                                                payment_mode_offline
                                                            ? 'Offline'
                                                            : 'Internet Banking',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                        ]),
                                        TableRow(children: [
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    'Amount',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                          TableCell(
                                              child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 16,
                                                      horizontal: 10),
                                                  child: Text(
                                                    currencySymbol +
                                                        payhistoryList
                                                            .paidAmount
                                                            .toString(),
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: isTab(context)
                                                            ? 9.sp
                                                            : 11.sp,
                                                        color: tGray,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ))),
                                        ])
                                      ],
                                    ),
                                    SizedBox(
                                      height: 4.5.h,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        });
                  } else {
                    return Center(
                      child: Lottie.asset(
                        Images.NO_DATA_LOTTIE,
                      ),
                    );
                  }
                })
          ],
        ),
      ),
    );
  }
}


//Download functionality done

