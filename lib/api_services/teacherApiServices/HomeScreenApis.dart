import 'dart:convert';
import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/apiConstants.dart';
// import 'package:NXT_School_managment_teacher_parent/models/teacherModels/ClassAttendencelistModel.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/upload_marksheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreenAPI {
  //mark attendene
  markAttendenceAPi(BuildContext context, String lat, String lng) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = MARK_ATTENDANCE + headers['auth_code'];
    Map<String, String> params = {'lat': lat, 'lng': lng};
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    log('start class >>> $jsonMap');
    return jsonMap;
  }

  //mark attendene
  clockOutAttendenceAPi(BuildContext context, String lat, String lng) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = CLOCK_OUT + headers['auth_code'];
    Map<String, String> params = {'checkout_lat': lat, 'checkout_lng': lng};
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    log('start class >>> $jsonMap');
    return jsonMap;
  }

  //StartClass Api
  getStartClass(BuildContext context, param, subjecttimetableId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = START_CLASS + headers['auth_code'];
    Map<String, String> params = subjecttimetableId == null
        ? param
        : {'subject_timetable_id': subjecttimetableId.toString()};
    print('printParamssss>>>>>>>>>>>>>>>>$params');
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    log('start class >>> $jsonMap');
    return jsonMap;
  }

//Student class attendence list
  Future<dynamic> getStudentClassAttendenceList(BuildContext context,
      String subTimeTable, search, status, classId, sectionId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_CLASS_ATTENDENCE_LIST + headers['auth_code'];
    Map<String, String> params = {
      'subject_timetable_id': subTimeTable,
      'search': search,
      'status': status,
      'class_id': classId,
      'section_id': sectionId
    };
    print('params>>>>>>>$params');
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    print('jsonMap>>>>>>>>>>>>$jsonMap');
    return jsonMap;
  }

  //Future<ClassAttendenceListModel>
  getStudentClassAttendenceListModel(BuildContext context, String subTimeTable,
      search, status, classId, sectionId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_CLASS_ATTENDENCE_LIST + headers['auth_code'];
    print('urllllll>>>>>>>>>>$uri');
    Map<String, String> params = {
      'subject_timetable_id': subTimeTable,
      'search': search.toString(),
      'status': status.toString(),
      'class_id': classId.toString(),
      'section_id': sectionId.toString()
    };
    print('listparams>>>>>>>>>>>>>$params');
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    print('printListRESSSS>>>>>>>>>>>>>>>>>>>>>>>>$jsonMap');
    // var response = ClassAttendenceListModel.fromJson(jsonMap);
    // log('attendence list response >> $jsonMap');
    return jsonMap;
  }

  //Future<ClassAttendenceListModel>
  getClassWiseAttendance(BuildContext context, String date, search, status,
      classId, sectionId, subjectId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = CLASS_WISE_ATTENDANCE + headers['auth_code'];
    Map<String, String> params = {
      'search': search.toString(),
      'status': status.toString(),
      'class_id': classId.toString(),
      'section_id': sectionId.toString(),
      'date': date.toString(),
      'subject_id': subjectId.toString()
    };
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    // var response = ClassAttendenceListModel.fromJson(jsonMap);

    // jsonMap = await ApiHelper().getTypePost(context, uri, params);
    // var response = ClassAttendenceListModel.fromJson(jsonMap);
    log('classwise list response >> $jsonMap');
    return jsonMap;
  }

//Teacher Class and section

  Future<dynamic> getTeacherClassSection(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = TEACHER_CLASS_SECTION + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  submitStudentAttendence(BuildContext context, List json_data) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = TEACHER_SUBMIT_ATTENDENCE + headers['auth_code'];
    Map<String, String> params = {'json_data': json.encode(json_data)};
    log("DATAAA ${params.toString()}");
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    print('params>>>>>>>>>>>>>>>>>>>>>>>$params');
    print("attendance>>>>>>>>>>>>>>>>>>>>>$jsonMap");
    return jsonMap;
  }

  Future<dynamic> getNoticeBoardData(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = NOTICE_BOARD + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    print('notices resposonse>>>>>>>>>>>>>>>>>>>>>>$jsonMap');
    return jsonMap;
  }

  Future<dynamic> getTodayBirthDays(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = TODAY_BIRTHDAYS + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  Future<dynamic> getClassWiseBirthdays(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = CLASS_WISE_BITHDAYS + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  Future<dynamic> getSpecialDays(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = SPECIAL_DAYS + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  studentSearch(BuildContext context, String value) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = STUDENT_SEARCH + headers['auth_code'];
    Map<String, String> params = {'search_key': value};
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    return jsonMap;
  }

  studentListByClass(
      BuildContext context, String examId, String searchValue) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = STUDENT_LIST_BY_CLASS + headers['auth_code'];
    Map<String, String> params = {
      'exam_id': examId,
      'search': searchValue,
    };
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    print('jsonMap>>>>>>>>>>>>>>>>>$jsonMap');
    return jsonMap;
  }

  uploadMarksheetApi(BuildContext context, String examId, studentId,
      percentageOrGpa, marksSheet) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = UPLOAD_MARK_SHEET + headers['auth_code'];
    Map<String, String> params = {
      'exam_id': examId,
      'student_id': studentId,
      'percentage_or_gpa': percentageOrGpa,
      'marks_sheet': marksSheet
    };
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    print(jsonMap);
    return jsonMap;
  }

  examResultByStudentIdApi(BuildContext context, String studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = EXAM_RESULT_BY_STUDENT_ID + headers['auth_code'];
    Map<String, String> params = {
      'student_id': studentId,
    };
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    print(jsonMap);
    return jsonMap;
  }

  getPayroll(
    BuildContext context,
  ) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = PAYROLL + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, url);
    print(url);
    print(jsonMap);
    return jsonMap;
  }

  // Notification
clearNotificationApi(BuildContext context) async {
  var jsonMap;
  var headers = await ApiHelper().getHeader(context);
  var url = CLEAR_NOTIFICATION + headers['auth_code'];
  
  jsonMap = await ApiHelper().getTypeGet(context, url);
  print(jsonMap);
  return jsonMap;
}

}
