import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/get_attendance.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/view_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';

// ignore: must_be_immutable
class hostelStudent extends StatefulWidget {
  var studentId;
  hostelStudent({this.studentId});

  @override
  State<hostelStudent> createState() => _hostelStudentState();
}

class _hostelStudentState extends State<hostelStudent> {
  var data;
  var dataNOK;

  @override
  void initState() {
    super.initState();
    getData();
    getHostelMessData();
  }

  _showImageDialog(BuildContext context, img) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: tWhite,
          content: Container(
            width: double.maxFinite,
            child: Image.network(
              img,
              fit: BoxFit.cover,
            ),
          ),
          // actions: [
          //   TextButton(
          //     onPressed: () {
          //       Navigator.of(context).pop(); // Close the dialog
          //     },
          //     child: Text('Close'),
          //   ),
          // ],
        );
      },
    );
  }

  getData() async {
    var response =
        await UserAPI().getHostelData(context, widget.studentId.toString());
    if (response['status'] != null && response['status'] == 'OK') {
      setState(() {
        data = response['details'];
        print('studentDetails.......>>>>>>>>>');
        print(response);
        // getHostelMessData();
      });
    } else {
      setState(() {
        dataNOK = response['status'];
        print(response);
      });
    }
  }

  var messOK;
  var messNOK;

  getHostelMessData() async {
    var response =
        await UserAPI().getMessData(context, widget.studentId.toString());
    if (response['status'] != null && response['status'] == 'OK') {
      setState(() {
        messOK = response['details'];
        print('studentDetails.......>>>>>>>>>');
        print(messOK);
      });
    } else {
      setState(() {
        messNOK = response['status'];
        print(messNOK);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        elevation: 0,
        backgroundColor: tWhite,
        leading: GestureDetector(
          onTap: () {
            Estu.navigateBack(context);
          },
          child: Container(
              // margin: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: Image.asset(
                Images.ARROWLEFT,
                scale: 4,
                color: tPrimaryColor,
              )),
        ),
        title: Text(
          'Hostels'.tr,
          style: TextStyle(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 15.sp,
              fontWeight: FontWeight.w600),
        ),
        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.all(8.0),
        //     child: Container(
        //       decoration: BoxDecoration(
        //         borderRadius: BorderRadius.circular(10),
        //         border: Border.all(
        //           color: tBlack,
        //         ),
        //       ),
        //       child: Center(
        //         child: Padding(
        //           padding: const EdgeInsets.all(8.0),
        //           child: Text(
        //             'Date Filter'.tr,
        //             style: TextStyle(color: tBlack, fontSize: isTab(context) ? 10.sp : 12.sp, fontWeight: FontWeight.w600),
        //           ),
        //         ),
        //       ),
        //     ),
        //   ),
        // ],
      ),
      body: data == null
          ? dataNOK != 'NOK'
              ? Column(
                  children: [
                    ProfilePageShimmer(),
                  ],
                )
              : Align(
                  alignment: Alignment.center,
                  child: Container(
                      height: 40.h,
                      child: Center(
                        child: Lottie.asset(
                          Images.NO_DATA_LOTTIE,
                        ),
                      )),
                )
          : Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: tlightGreen2.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        data['profile_photo'] == null ||
                                data['profile_photo'] == ''
                            ? CircleAvatar(
                                radius: 40,
                                backgroundImage: AssetImage(
                                  Images.PROFILE,
                                ),
                              )
                            : CircleAvatar(
                                radius: 40,
                                backgroundImage: NetworkImage(
                                    data['profile_photo'].toString()),
                              ),
                        SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.9,
                                child: Text(
                                  data['student_name'].toString(),
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.clip,
                                  style: TextStyle(
                                      color: tBlack,
                                      fontSize: isTab(context) ? 10.sp : 16.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              studentDetailCompanentWidget(
                                  "Contact No.", data['phone_number'], context),
                              studentDetailCompanentWidget("Hostel Name",
                                  data['hostel']['name'], context),
                              studentDetailCompanentWidget(
                                  "Floor", data['hostel']['floor'], context),
                              studentDetailCompanentWidget(
                                  "Room", data['hostel']['room'], context),
                              studentDetailCompanentWidget("Warden Id",
                                  data['hostel']['warden_id'], context),
                              studentDetailCompanentWidget("Warden Name",
                                  data['hostel']['warden_name'], context),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.35,
                                      child: Text(
                                        'Menu',
                                        textAlign: TextAlign.left,
                                        overflow: TextOverflow.clip,
                                        style: GoogleFonts.nunito(
                                          fontSize:
                                              isTab(context) ? 8.sp : 14.0,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff757575),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(":"),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.4,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: GestureDetector(
                                            onTap: () {
                                              Estu.navigateTo(context,
                                                  ViewMenu(img: messOK));
                                              // messOK == null ? SizedBox() : InteractiveViewer(child: _showImageDialog(context, messOK));
                                            },
                                            child: messOK == null
                                                ? Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child:
                                                        Text('No menu found'))
                                                : Container(
                                                    height: isTab(context)
                                                        ? 40
                                                        : 30,
                                                    width: isTab(context)
                                                        ? MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.2
                                                        : MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.3,
                                                    decoration: BoxDecoration(
                                                      color: tPrimaryColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black12,
                                                          spreadRadius: 2,
                                                          blurRadius: 2,
                                                        ),
                                                      ],
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        'View',
                                                        style:
                                                            GoogleFonts.nunito(
                                                          color: tWhite,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 8.sp
                                                                  : 10.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                          ),
                                        )),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              // data['hostel']['is_hosteller'] == false
                              //     ? SizedBox()
                              //     : Align(
                              //         alignment: Alignment.bottomCenter,
                              //         child: GestureDetector(
                              //           onTap: () {
                              //             // Estu.navigateTo(
                              //             //     context,
                              //             //     GetAttendance(
                              //             //       id: data['user_id'].toString(),
                              //             //     ));
                              //           },
                              //           child: Container(
                              //             height: isTab(context) ? 55 : 45,
                              //             width: MediaQuery.of(context)
                              //                     .size
                              //                     .width *
                              //                 0.5,
                              //             decoration: BoxDecoration(
                              //               color: tPrimaryColor,
                              //               borderRadius:
                              //                   BorderRadius.circular(14),
                              //               boxShadow: [
                              //                 BoxShadow(
                              //                   color: Colors.black12,
                              //                   spreadRadius: 2,
                              //                   blurRadius: 2,
                              //                 ),
                              //               ],
                              //             ),
                              //             child: Center(
                              //               child: Text(
                              //                 'View Attendance',
                              //                 style: GoogleFonts.nunito(
                              //                   color: tWhite,
                              //                   fontSize: isTab(context)
                              //                       ? 10.sp
                              //                       : 14.sp,
                              //                   fontWeight: FontWeight.w700,
                              //                 ),
                              //               ),
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              // SizedBox(
                              //   height: 20,
                              // ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

Widget studentDetailCompanentWidget(String key, value, context) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.35,
          child: Text(
            key,
            textAlign: TextAlign.left,
            overflow: TextOverflow.clip,
            style: GoogleFonts.wixMadeforDisplay(
              fontSize: isTab(context) ? 8.sp : 14.0,
              fontWeight: FontWeight.w500,
              color: Color(0xff757575),
            ),
          ),
        ),
        SizedBox(
          width: 5,
        ),
        Text(":"),
        SizedBox(
          width: 5,
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.4,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              value == null ? '' : value.toString(),
              textAlign: TextAlign.left,
              overflow: TextOverflow.clip,
              style: GoogleFonts.wixMadeforDisplay(
                  fontSize: isTab(context) ? 8.sp : 14.0,
                  fontWeight: FontWeight.w600,
                  color: tBlack),
            ),
          ),
        ),
      ],
    ),
  );
}
