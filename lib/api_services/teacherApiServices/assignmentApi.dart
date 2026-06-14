import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/apiConstants.dart';
import 'package:flutter/material.dart';



class AssignmentApi {
  getAssignmentList(BuildContext context, String date) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = ASSIGNMENT_LIST + headers['auth_code'];
    Map<String, String> params = {'date': date};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    log('dairy list response >> $jsonMap');
     print('dairy listww response ,,,getAssignmentList,,,,,,getAssignmentList,,,,,,,,,<<<<<<<<getAssignmentList<<<<<<<<<<<<<<<<<>> $jsonMap');
    // var response = DairyListModel.fromJson(jsonMap);
    return jsonMap;
  }

  getClassWiseAssignmentList(BuildContext context, String date) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = CLASS_WISE_ASSIGNMENT_LIST + headers['auth_code'];
    Map<String, String> params = {'date': date};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    log('dairy list response >> $jsonMap');
    print('dairy list response ,,,,,,,,,,,,getClassWiseAssignmentList,,,,,,,,,,,,,,,getClassWiseAssignmentList<<<<<<<<<<<<<getClassWiseAssignmentList<<<<<<>> $jsonMap');
    // var response = DairyListModel.fromJson(jsonMap);
    return jsonMap;
  }

  submitAssignment(BuildContext context, Map<String, String> params) async {
    var headers = await ApiHelper().getHeader(context);
    var url = WRITE_ASSIGNMENT + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  checkAssignment(BuildContext context, String dairyId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = CHECK_ASSIGNMENT + headers['auth_code'];
    Map<String, String> params = {'id': dairyId};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    // var response = StudentListModel.fromJson(jsonMap);
    log('check dairy response >> $jsonMap');
    return jsonMap;
  }
}
