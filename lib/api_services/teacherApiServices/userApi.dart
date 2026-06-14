// ignore_for_file: prefer_typing_uninitialized_variables

import 'dart:developer';
import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/apiConstants.dart';
import 'package:NXT_School_managment_teacher_parent/models/teacherModels/teacherNotificationsModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../totorixApiServices/totorixConstants.dart';

class UserAPI {
  //Send OTP
  sendOtp(BuildContext context, Map<String, String> param) async {
    Map<String, String> params = param;
    var url = SEND_OTP;
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

//Verify OTP
  verifyOtp(
    BuildContext context,
    String contactNo,
    // String sessionCode,
    String otpCode,
    String deviceToken,
    String deviceType,
  ) async {
    var url = VERIFY_OTP;
    Map<String, String> params = {
      'contact_no': contactNo,
      // 'session_code': sessionCode,
      'otp_code': otpCode,
      'device_token': deviceToken,
      'device_type': deviceType
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

//Check API
  checkApi(String authCode) async {
    log('authCode >> $authCode');
    var client = http.Client();
    var url = apiBaseUrl + CHECK_API + authCode;
    log(url);
    var jsonMap;
    try {
      var response = await client.get(Uri.parse(url));
      print(response);
      if (response.statusCode == 200) {
        var jsonString = response.body;
        jsonMap = json.decode(jsonString);
        return jsonMap;
      } else {
        print(response.statusCode);
        print(url);
      }
    } on SocketException {
      print("error");
    } catch (exception) {
      return jsonMap;
    }
  }

  //update profile
  updateProfile(
    BuildContext context,
    Map<String, String> param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = UPDATE_PROFILE + headers['auth_code'];
    Map<String, String> params = param;
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //Timetable Apis
  getTimeTable(BuildContext context, Map<String, String> params) async {
    var headers = await ApiHelper().getHeader(context);
    var url = TIMETABLE + headers['auth_code'];
    print('url>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$url');
    var response = await ApiHelper().getTypePost(context, url, params);
    print('Time TABLERESSSSSSSSSSSSSSSSSSSSS>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getClassWiseTimeTable(
      BuildContext context, Map<String, String> params) async {
    var headers = await ApiHelper().getHeader(context);
    var url = CLASS_WISE_TIMETABLE + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getChildAssessmentStudentList(
      BuildContext context, Map<String, String> params) async {
    var headers = await ApiHelper().getHeader(context);
    var url = CHILD_A_STUDENT_LIST + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getExams(
    BuildContext context,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = EXAMS + headers['auth_code'];
    var response = await ApiHelper().getTypeGet(context, url);
    print(response);
    return response;
  }

  getTeacherClass(
    BuildContext context,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = MARKSHEET + headers['auth_code'];
    var response = await ApiHelper().getTypeGet(context, url);
    print(response);
    return response;
  }

  getClassSection(BuildContext context, id) async {
    var headers = await ApiHelper().getHeader(context);
    var url = SECTION + headers['auth_code'];
    var param = {"class_id": id.toString()};
    var response = await ApiHelper().getTypePost(context, url, param);
    print(response);
    return response;
  }

  getExamSubject(BuildContext context, classId, sectionId, examId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = EXAM_SUBJECT + headers['auth_code'];
    var param = {
      "class_id": classId.toString(),
      "section_id": sectionId.toString(),
      "exam_id": examId.toString(),
    };
    var response = await ApiHelper().getTypePost(context, url, param);
    print(response);
    return response;
  }

  getExamTypes(BuildContext context, classId, sectionId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = EXAM_TYPE + headers['auth_code'];
    var param = {
      "class_id": classId.toString(),
      "section_id": sectionId.toString(),
    };
    var response = await ApiHelper().getTypePost(context, url, param);
    print(response);
    return response;
  }

  getExamStudents(BuildContext context, params) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_LIST + headers['auth_code'];
    print(uri);

    var response = await ApiHelper().getTypePost(context, uri, params);
    print(response);
    return response;
  }

  markAbsentData(BuildContext context, params) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = MARK_ABSENT + headers['auth_code'];
    print(uri);

    var response = await ApiHelper().getTypePost(context, uri, params);
    return response;
  }

  markPercentFun(BuildContext context, params) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = MARK_PERCENT + headers['auth_code'];
    print(uri);

    var response = await ApiHelper().getTypePost(context, uri, params);
    return response;
  }

  submitMarksheetData(BuildContext context, params) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = SUBMIT_MARKSHEET + headers['auth_code'];
    print(uri);

    var response = await ApiHelper().getTypePost(context, uri, params);
    return response;
  }

  updateMarksheetData(BuildContext context, params) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = UPDATE_MARK + headers['auth_code'];
    print(uri);

    var response = await ApiHelper().getTypePost(context, uri, params);
    print(response);
    return response;
  }

  getLeaveTypes(
    BuildContext context,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = TYPES_OF_LEAVES + headers['auth_code'];
    var response = await ApiHelper().getTypeGet(context, url);
    print(response);
    return response;
  }

  leaveHistory(
    BuildContext context,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = LEAVE_HISTORY + headers['auth_code'];
    var response = await ApiHelper().getTypeGet(context, url);
    print(response);
    return response;
  }

  applyLeaves(
    BuildContext context,
    param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = APPLY_LEAVE + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, param);
    print(response);
    return response;
  }

  reApplyLeave(
    BuildContext context,
    param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = REAPPLY_LEAVE + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, param);
    print(response);
    return response;
  }

  cancelLeave(
    BuildContext context,
    param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = CANCEL_LEAVE + headers['auth_code'];
    var response = await ApiHelper().getTypePost(context, url, param);
    print(response);
    return response;
  }

  //NextClass Api
  getNextClass(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = NEXT_CLASS + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, url);
    return jsonMap;
  }

  //subjectsList Api
  getSubjectsListBySecId(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = SUBJECTS_LIST_BY_SECTION_ID + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, url);
    return jsonMap;
  }

// teacher library books details
  getLibrarybooksDetails(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = TEACHER_LIBRARY_BOOKS + headers['auth_code'];
    log(url);
    jsonMap = await ApiHelper().getTypeGet(context, url);
    return jsonMap;
  }

  //logout api
  logOut(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = LOG_OUT + headers['auth_code'];
    log(url);
    jsonMap = await ApiHelper().getTypeGet(context, url);
    return jsonMap;
  }

  Future<TeacherNotificationsModel> getTeacherNotifications(
      BuildContext context, String page) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = NOTIFICATIONS + headers['auth_code'];
    print(uri);
    Map<String, String> params = {'page': page};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    var response = TeacherNotificationsModel.fromJson(jsonMap);
    print(jsonMap);
    return response;
  }

  getTeacherNotificationsDetails(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = NOTIFICATIONSDETAILS + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  getTeacherNoticeNotificationsDetails(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = NOTIFICATIONSDETAILSNOTICE + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  Future<Map<String, dynamic>> getAllNotices(BuildContext context) async {
    var headers = await ApiHelper().getHeader(context);
    var url = ALL_NOTICES + headers['auth_code'];
    var jsonMap = await ApiHelper().getTypePost(context, url, {});
    return jsonMap;
  }

  //NextClass Api
  getMeritStu(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = CHECK_ASSIGNMENT_MERIT + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  //NextClass Api
  getUpdatedMeritData(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = CHECK_ASSESSMENT_UPDATED_DATA + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  getMeritUserData(BuildContext context, params) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = CHECK_ASSESMENT_STUUDENT_DATA + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, params);
    return jsonMap;
  }

  getMerisExams(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = CHECK_ASSESSMENT_SUBJECT_DATA + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  updateMerit(BuildContext context, params) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = UPDATE_MARIT + headers['auth_code'];
    print(uri);

    var response = await ApiHelper().getTypePost(context, uri, params);
    return response;
  }

  getUserData(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = CHECK_ASSIGNMENT_MERIT + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, url);
    return jsonMap;
  }

  static Future<Map<String, dynamic>> getRegisterStudent(
    BuildContext context,
    String studentId,
    List<String> imagePaths, // Accept a list of image paths
  ) async {
    var url = tutorixBaseUrl + REGISTER_STUDENT;
    print('url>>>>>>>>>>>>>$url');
    var headers = await ApiHelper().getnewHeader(context);
    print('headers>>>>>>>$headers');

    try {
      // Create a multipart request
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll(headers);

      // Add student_id field
      request.fields['student_id'] = studentId;

      // Attach multiple image files
      for (String imagePath in imagePaths) {
        if (imagePath.isNotEmpty) {
          var file = File(imagePath);
          request.files.add(
            await http.MultipartFile.fromPath(
              'image', // This is the 'image' parameter required by your API
              file.path,
            ),
          );
        }
      }

      // Send the request
      var streamedResponse = await request.send();

      // Convert streamed response to normal response
      var response = await http.Response.fromStream(streamedResponse);

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        // If successful, return the response body as a Map
        return Future.value(Map<String, dynamic>.from(
          jsonDecode(response.body),
        ));
      } else {
        // Handle error response
        return Future.value({'status': 'ERROR', 'message': response.body});
      }
    } catch (e) {
      print("Error: $e");
      return Future.value({'status': 'ERROR', 'message': e.toString()});
    }
  }

  static Future<Map<String, dynamic>> getVerifyStudent(
    BuildContext context,
    String selectionTimetableId,
    String sectionId,
    String date,
    String imagePath, // Accept a list of image paths
  ) async {
    var url = tutorixBaseUrl + VERIFY_STUDENT;
    print('url>>>>>>>>>>>>>$url');
    var headers = await ApiHelper().getnewHeader(context);
    print('headers>>>>>>>$headers');

    try {
      // Create a multipart request
      var request = http.MultipartRequest('POST', Uri.parse(url));
      // request.headers.addAll(headers);
      request.fields.addAll({
        'subject_time_table_id': selectionTimetableId,
        // 'section_id': sectionId,
        'date': date
      });
      // Add student_id field

      if (imagePath.isNotEmpty) {
        var file = File(imagePath);
        request.files.add(
          await http.MultipartFile.fromPath(
            'image', // Key as required by your API
            file.path,
          ),
        );
      }

      // Send the request
      var streamedResponse = await request.send();

      // Convert streamed response to normal response
      var response = await http.Response.fromStream(streamedResponse);

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        // If successful, return the response body as a Map
        print('verifyresponse>>>>>>>>>>>>>>>$response');
        return Future.value(Map<String, dynamic>.from(
          jsonDecode(response.body),
        ));

      } else {
        // Handle error response
        return Future.value({'status': 'ERROR', 'message': response.body});
      }
    } catch (e) {
      print("Error: $e");
      return Future.value({'status': 'ERROR', 'message': e.toString()});
    }
  }
}
