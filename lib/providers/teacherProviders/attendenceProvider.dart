import 'package:NXT_School_managment_teacher_parent/models/teacherModels/ClassAttendencelistModel.dart';
import 'package:flutter/cupertino.dart';

// import 'package:base_project_flutter/models/teacherModels/ClassAttendencelistModel.dart';
// import 'package:flutter/cupertino.dart';

class AttendenceProvider extends ChangeNotifier {
  List<Detail> studentsList = [];

  getSortDetails(String value) {
    if (value == 'Alphabet') {
      studentsList.sort(
        (a, b) => a.studentDetails.studentName.toString().compareTo(b.studentDetails.studentName.toString()),
      );
    } else {
      studentsList.sort(
        (a, b) => a.studentDetails.roolNumber.toString().compareTo(b.studentDetails.roolNumber.toString()),
      );
    }
    notifyListeners();
  }

  String timeFrom = '';
  String timeTo = '';
  bool isGettingTime = false;
  getClassFromAndToTime(fromTime, toTime, isGetting) {
    timeFrom = fromTime;
    timeTo = toTime;
    isGettingTime = isGetting;
    notifyListeners();
  }

  int totalStudentsCount = 0;
  storeTotalValue() {
    totalStudentsCount = studentsList.length;
    notifyListeners();
  }

  int absentStudentsCount = 0;
  storeAbsentCount() {
    totalStudentsCount = studentsList.length;
    notifyListeners();
  }

  int presentStudentsCount = 0;
  storePresentCount() {
    presentStudentsCount = studentsList.length;
    notifyListeners();
  }

  // List<Detail> studenbtsDetails = [];
  int totalCount = 0;
  int absentCount = 0;
  int presentCount = 0;
  storeStudentsLength(studentLength, absentLength, present) {
    totalCount = studentLength == null ? 0 : studentLength;
    absentCount = absentLength == null ? 0 : absentLength;
    presentCount = present == null ? 0 : present;
    notifyListeners();
  }
}