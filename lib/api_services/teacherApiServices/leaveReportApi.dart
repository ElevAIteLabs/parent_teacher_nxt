import 'dart:async';
import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/apiConstants.dart';
import 'package:flutter/material.dart';


class LeaveReportApi {
  // all leave requests
  Future<dynamic> getAllLeaveRequests(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = ALL_LEAVE_REQUESTS + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  // accept leave request
  Future<dynamic> acceptLeaveRequest(BuildContext context, Map<String, String> params) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = ACCEPT_LEAVE_REQUEST + headers['auth_code'];
    // Map<String, String> params = {'json_data': json.encode(json_data)};
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    return jsonMap;
  }

  // reject leave request
  Future<dynamic> rejectLeaveRequest(BuildContext context, Map<String, String> params) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = REJECT_LEAVE_REQUEST + headers['auth_code'];
    // Map<String, String> params = {'json_data': json.encode(json_data)};
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    return jsonMap;
  }
}
