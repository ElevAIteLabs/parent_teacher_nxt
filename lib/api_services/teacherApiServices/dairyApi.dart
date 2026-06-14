import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/models/dairyListModel.dart';
import 'package:flutter/material.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/apiConstants.dart';

class DairyApi {
  submitDairy(BuildContext context, Map<String, String> params) async {
    var headers = await ApiHelper().getHeader(context);
    var url = WRITE_DAIRY + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  // dairy list
  getDairyList(BuildContext context, String date) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = LIST_DAIRY + headers['auth_code'];
    Map<String, String> params = {'date': date};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    log('dairy list response >> $jsonMap');
    // var response = DairyListModel.fromJson(jsonMap);
    return jsonMap;
  }

  getClassWiseDairyList(BuildContext context, String date) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = CLASS_WISE_DAIRY_LIST + headers['auth_code'];
    Map<String, String> params = {'date': date};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    log('dairy list response >> $jsonMap');
    // var response = DairyListModel.fromJson(jsonMap);
    return jsonMap;
  }

  Future<StudentDetails> getStudentList(BuildContext context, String classId, String sectionId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_CLASS_ATTENDENCE_LIST + headers['auth_code'];
    Map<String, String> params = {'student_class_id': classId, 'section_id': sectionId};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    log('dairy list response >> $jsonMap');
    var response = StudentDetails.fromJson(jsonMap);
    return response;
  }

  getStudentDetailsBySectionAndClass(BuildContext context, String classId, String sectionId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_LIST_CLASS_BY_SECTION + headers['auth_code'];
    Map<String, String> params = {'student_class_id': classId, 'section_id': sectionId};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    // var response = StudentListModel.fromJson(jsonMap);
    log('studentlist class list response >> $jsonMap');
    return jsonMap;
  }

  getCheckDairy(BuildContext context, String dairyId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = CHECK_DAIRY + headers['auth_code'];
    Map<String, String> params = {'id': dairyId};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    // var response = StudentListModel.fromJson(jsonMap);
    log('check dairy response >> $jsonMap');
    return jsonMap;
  }

  // write notice
  writeNotice(BuildContext context, Map<String, String> params) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = WRITE_NOTICE + headers['auth_code'];
    // Map<String, String> params = {'student_class_id': classId, 'section_id': sectionId};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    // var response = StudentListModel.fromJson(jsonMap);
    log('write notice >> $jsonMap');
    return jsonMap;
  }
}
