import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/apiConstants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

class ProfileApi {
  //teacher profile
  teacherProfile(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = PROFILE + headers['auth_code'];
    log("PROFILE ${url.toString()}");

    jsonMap = await ApiHelper().getTypeGet(context, url);
    return jsonMap;
  }

  studentProfile(BuildContext context, String studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = STUDENT_PROFILE + headers['auth_code'];
     log("STUDENT PROFILE ${url.toString()}");
    print(url);
    Map<String, String> params = {'student_id': studentId};
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    var response = jsonMap;
    return response;
  }
}
