import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/utils.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sizer/sizer.dart';

import '../../../../api_services/teacherApiServices/userApi.dart';
import '../../../../constants/teacherConstants/imageConstant.dart';
import '../../../../globalWidgets/button.dart';
import '../../../../responsive.dart';
import '../../selectsubject/selectsubject.dart';

// ignore: must_be_immutable
class Selectclassbottomsheet extends StatefulWidget {
  var id;
  Selectclassbottomsheet({this.id});

  @override
  State<Selectclassbottomsheet> createState() => _SelectclassbottomsheetState();
}

class _SelectclassbottomsheetState extends State<Selectclassbottomsheet> {
  // final List<String> boxItems = [
  //   "Section - A",
  //   "Section - B",
  //   "Section - C",
  //   "Section - D",
  // ]; // You can replace this with your dynamic data.
  late int selectedIdx;
  @override
  @override
  void initState() {
    super.initState();
    selectedIdx = -1; // Initialize to no selection
    getClassSection();
    setState(() {
      selectedSection = "null";
    });
  }

  var sectionData;
  var sectionNOK;
  getClassSection() async {
    var response = await UserAPI().getClassSection(context, widget.id);
    if (response['status'] == 'OK') {
      setState(() {
        sectionData = response["details"];
      });
      log("SECTION DATA ${response["details"].toString()}");
    } else {
      setState(() {
        sectionNOK = response["status"];
        log("SECTION NOK ${response.toString()}");
      });
    }
  }

  var selectedSection;
  var error;
  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Select section",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: isTab(context) ? 10.sp : 15.sp,
                          fontWeight: FontWeight.w700),
                    ),
                    GestureDetector(
                      onTap: () {
                        Estu.navigateBack(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration:
                            BoxDecoration(color: tred, shape: BoxShape.circle),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 20.0,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                decoration: BoxDecoration(
                    color: tgreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8)),
                height: 0.4.h,
                width: double.infinity,
              ),
              sectionData == null
                  ? sectionNOK == 'NOK'
                      ? Center(
                          child: Lottie.asset(
                            Images.NO_DATA_LOTTIE,
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              // childAspectRatio: 1.7,
                              // crossAxisCount: 2,
                              // mainAxisSpacing: 10,
                              // crossAxisSpacing: 8,
                              childAspectRatio: 01 / 0.7,
                                   crossAxisCount:isTab(context)?3: 2,  // Number of boxes in each row
                              crossAxisSpacing: 15.0,
                              mainAxisSpacing: 15,
                            ),
                            itemCount: 4,
                            itemBuilder: (BuildContext context, int index) {
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  // height: 12.h,
                                  // width: 50.w,
                                  decoration: BoxDecoration(
                                    color: tWhite,
                                    borderRadius: BorderRadius.circular(6.0),
                                  ),
                                ),
                              );
                            },
                          ),
                        )

                  // Center(
                  //     child: Container(
                  //       height: isTab(context) ? 15.h : 15.h,
                  //       child: SpinKitThreeBounce(color: tPrimaryColor),
                  //     ),
                  //   )
                  : Container(
                      height:isTab(context)?20.h: 30.h,
                      child: Padding(
                        padding:   EdgeInsets.symmetric(
                            vertical: 10, horizontal: 20),
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 01 / 0.7,
                                crossAxisCount:isTab(context)?3: 2,  // Number of boxes in each row
                            crossAxisSpacing:
                                20.0, // Horizontal spacing between boxes
                            // mainAxisSpacing: 8.0, // Vertical spacing between boxes
                          ),
                          itemCount: sectionData.length,
                          itemBuilder: (BuildContext context, int index) {
                            var data = sectionData[index];
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIdx = index;
                                  print(index);
                                  selectedSection =
                                      data['section']['id'].toString();
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: 0, vertical: 10),
                                decoration: BoxDecoration(
                                  boxShadow: [tCardShadow],
                                  color: selectedIdx == index
                                      ? tgreen
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: Center(
                                  child: Text(
                                      "Section ${data['section']['name'].toString()}",
                                      style: TextStyle(
                                          color: selectedIdx == index
                                              ? Colors.white
                                              : Colors.black,
                                          fontWeight: FontWeight.w600,
                                          fontSize:isTab(context)?8.sp: 14.sp)),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
              SizedBox(
                height: 1.h,
              ),
              selectedIdx == -1
                  ? error == null
                      ? SizedBox()
                      : Text(error.toString(),
                          style: TextStyle(
                              color: tred,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp))
                  : SizedBox(),
              SizedBox(
                height: 10,
              ),
              Button(
                  borderSide: BorderSide(color: tgreen),
                  color: tgreen,
                  width: 50.w,
                  height: 6.5.h,
                  textcolor: Colors.white,
                  bottonText: 'Submit',
                  onTap: selectedIdx == -1
                      ? (startLoading, stopLoading, btnState) async {
                          setState(() {
                            error = "Select one section";
                          });
                          log(error.toString());
                        }
                      : (startLoading, stopLoading, btnState) async {
                          log(selectedIdx.toString());

                          startLoading();
                          Estu.navigateBack(context);
                          log("CLASS ID - ${widget.id.toString()}");
                          log("SECTION ID - ${selectedSection.toString()}");

                          Estu.navigateTo(
                              context,
                              SelectSubjectPage(
                                classId: widget.id.toString(),
                                sectionID: selectedSection.toString(),
                              ));
                          stopLoading();
                        }),
              SizedBox(
                height: 1.h,
              ),
            ],
          ),
        ));
  }
}
