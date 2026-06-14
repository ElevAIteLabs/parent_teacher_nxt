// import 'dart:developer';

import 'package:flutter/foundation.dart';

class DairyProvider extends ChangeNotifier {
  List studentsList = [];
  getSortDetails(String value) {
    if (value == 'Alphabet') {
      studentsList.sort(
        (a, b) => a['student_name'].compareTo(b['student_name']),
      );
    } else {
      studentsList.sort(
        (a, b) => a['rool_number'].compareTo(b['rool_number']),
      );
    }
    notifyListeners();
  }

  List selectedStudentList = [];

  changeStudentStatus(String studentId, bool status, bool value) {
    if (value == false) {
      int index = selectedStudentList.indexWhere((element) => element['student_id'].toString() == studentId);
      selectedStudentList.removeAt(index);
      Map<String, dynamic> map = {
        'student_id': '$studentId',
        'status': status,
      };
      selectedStudentList.insert(index, map);
      notifyListeners();
    } else {
      int index = selectedStudentList.indexWhere((element) => element['student_id'].toString() == studentId);
      selectedStudentList.removeAt(index);
      Map<String, dynamic> map = {
        'student_id': '$studentId',
        'status': true,
      };
      selectedStudentList.insert(index, map);
      notifyListeners();
    }
  }

  getStudentSelectedStatus(String studentId, bool value) {
    if (value == false) {
      var result = selectedStudentList.firstWhere((element) => element['student_id'].toString() == studentId);
      // log('selected status $result');
      return result['status'];
    } else {
      return true;
    }
  }

  String searchKey = '';
  searchDairyStudentsList(List students, String query) {
    print(query);
    searchKey = query.toLowerCase();
    studentsList = students.where((element) {
      return element['student_name'].toString().toLowerCase().contains(searchKey);
    }).toList();
    notifyListeners();
  }
}
