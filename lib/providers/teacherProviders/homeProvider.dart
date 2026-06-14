import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:flutter/material.dart';


class HomeProvider extends ChangeNotifier {
  bool enabledClassDetails = false;

  changeClassDetailsMode(BuildContext context) {
    enabledClassDetails = !enabledClassDetails;
    print(enabledClassDetails);
    getBirthdayData(context);
    notifyListeners();
  }

  List studentBirthDays = [];
  bool isGettingData = false;
  getBirthdayData(BuildContext context) async {
    // setState(() {
    isGettingData = true;
    // });
    var res;
    if (enabledClassDetails) {
      res = await HomeScreenAPI().getClassWiseBirthdays(context);
    } else {
      res = await HomeScreenAPI().getTodayBirthDays(context);
    }
    if (res['status'] == 'OK') {
      // setState(() {
      isGettingData = false;
      // });
      studentBirthDays = res['details'];
    } else {
      // setState(() {
      isGettingData = false;
      // });
    }
    notifyListeners();
    log('student birthdays $res');
  }
}