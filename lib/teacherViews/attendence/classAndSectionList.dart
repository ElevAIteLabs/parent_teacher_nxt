import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../constants/teacherConstants/imageConstant.dart';
import '../../responsive.dart';

class ClassAndSectionList extends StatefulWidget {
  ClassAndSectionList({Key? key, required this.getAttendence})
      : super(key: key);
  final Function getAttendence;

  @override
  State<ClassAndSectionList> createState() => _ClassAndSectionListState();
}

class _ClassAndSectionListState extends State<ClassAndSectionList> {
  @override
  void initState() {
    super.initState();
    getClassAndSectionDetails();
  }

  List classAndSectionDetailsList = [];
  bool isGettingDetails = false;
  getClassAndSectionDetails() async {
    setState(() {
      isGettingDetails = true;
    });
    var response = await HomeScreenAPI().getTeacherClassSection(context);
    if (response['status'] == 'OK') {
      classAndSectionDetailsList = response['details'];
      setState(() {
        isGettingDetails = false;
      });
    } else {
      setState(() {
        isGettingDetails = false;
      });
      log('Error fetching class and section data');
    }
    log(response.toString());
  }

  @override
  Widget build(BuildContext context) {
    return isGettingDetails
        ? Center(
            child: SpinKitThreeBounce(
              color: tPrimaryColor,
              size: 30,
            ),
          )
        : classAndSectionDetailsList.isEmpty
            ? Center(
                child: Lottie.asset(
                  Images.NO_DATA_LOTTIE,
                ),
              )
            : Column(
                children: [
                  SizedBox(height: isTab(context) ? 20 : 20),
                  Text(
                    'Class list',
                    style: TextStyle(
                        fontSize: isTab(context) ? 18.sp : 20.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: classAndSectionDetailsList.length,
                      scrollDirection: Axis.vertical,
                      // shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var details = classAndSectionDetailsList[index];
                        return ListTile(
                          onTap: () {
                            widget.getAttendence(
                              details['class'],
                              details['section'],
                              details['section_id'].toString(),
                              details['class_id'].toString(),
                              details['time_from'].toString(),
                              details['time_to'].toString(),
                            );
                          },
                          title: Text(details['class'].toString()),
                        );
                      },
                    ),
                  ),
                ],
              );
  }
}
