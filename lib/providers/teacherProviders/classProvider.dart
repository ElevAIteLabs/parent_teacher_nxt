// import 'dart:developer';

import 'package:flutter/foundation.dart';

class ClassDetailsProvider extends ChangeNotifier {
  String className = '';
  String sectionName = '';
  String classId = '';
  String sectionId = '';

  getClassDetaila(teacherDetails) {
    className = '${teacherDetails['class_details']['title']}';
    classId = '${teacherDetails['class_details']['id']}';
    sectionId = '${teacherDetails['section_details']['id']}';
    sectionName = '${teacherDetails['section_details']['section_name']}';

    notifyListeners();
  }

  bool isClassTeacher = false;
  checkTeacherIsClassTeacher(bool value) {
    isClassTeacher = value;
    notifyListeners();
  }
}