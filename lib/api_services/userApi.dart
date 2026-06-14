import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/totorixApiServices/totorixConstants.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/models/assignmentListModel.dart';
import 'package:NXT_School_managment_teacher_parent/models/dairyListModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// import 'package:intl/intl.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../constants/apiConstants.dart';
import '../models/busRouteModel.dart';
import '../models/feePaymentHistory.dart';
import '../models/feeStructureModel.dart';
import '../models/notificationModel.dart';

class UserAPI {
  //Send OTP
  //Send OTP

  getAppTypeBanners(BuildContext context) async {
    var jsonMap;
    var uri = APPTYPE_BANNERS; // Directly use the API URL
    print(uri);

    jsonMap = await ApiHelper().getNewTypeGet(
      context,
      uri,
    ); // Make the GET request
    print('jsonMap>>>>>>>>>$jsonMap');

    return jsonMap;
  }
  

  getActiveBanners(BuildContext context) async {
    var jsonMap;
    var uri = ACTIVE_BANNERS; // Directly use the API URL
    print(uri);

    jsonMap =
        await ApiHelper().getTypeGet(context, uri); // Make the GET request
    print('jsonMap>>>>>>>>>$jsonMap');

    return jsonMap;
  }

  sendOtp(BuildContext context, String username) async {
    var url = SEND_OTP;
    Map<String, String> params = {
      'contact_no': username,
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

  //Verify OTP
  verifyOtp(
    BuildContext context,
    String contactNo,
    //String sessionCode,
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
    print('otpParams>>>>>>>>>$params');
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

//Check API
  checkApi(String authCode) async {
    var client = http.Client();
    var url = apiBaseUrl + CHECK_API + authCode;
    print('url>>>>>>>$url');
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
      }
    } on SocketException {
      print("error");
    } catch (exception) {
      return jsonMap;
    }
  }

  getProfileDetails(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = UPDATE_PROFILE + headers['auth_code'];
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  //LogOut
  getlogout(BuildContext context) async {
    var response;
    var jsonMap;
    var url;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var authCode = sharedPreferences.getString('authCode');
    var headers = await ApiHelper().getHeader(context);
    url = LOGOUT + headers['auth_code'];
    print(url);
    jsonMap = await ApiHelper().getTypeGet(context, url);
    response = jsonMap;
    await sharedPreferences.clear();
    sharedPreferences.remove(authCode!);
    print("User Signed Out");
    return response;
  }

//student_details
  Future<dynamic> getStudentDetails(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_DETAILS + headers['auth_code'];
    print(uri);
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

//student_details
  Future<dynamic> getHostelData(BuildContext context, studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = PARENT_STUDENT_DETAILS + headers['auth_code'];
    print(uri);
    Map<String, String> params = {"student_id": studentId.toString()};

    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    return jsonMap;
  }

  Future<dynamic> getMessData(BuildContext context, studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = GET_MESS + headers['auth_code'];
    print(uri);
    Map<String, String> params = {"student_id": studentId.toString()};

    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    return jsonMap;
  }

  Future<dynamic> getAttendancess(
    BuildContext context,
    studentId,
  ) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = STUDENT_ATTENDANCE + headers['auth_code'];
    print(uri);
    Map<String, String> params = {
      "student_id": studentId.toString(),
    };

    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    return jsonMap;
  }

// student hostel details
  getStudentHostelDetails(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = STUDENT_HOSTEL_DETAILS + headers['auth_code'];
    print("khgfdss>>>>>>>>>>>>>$url");
    Map<String, String> params = {"student_id": studentId.toString()};
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

// parent-student generated certificates
  getStudentGeneratedCetificates(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = STUDENT_CERTIFICATES + headers['auth_code'];
    print("CERTIFICATES URL>>>>>>>>>>>>>$url");
    Map<String, String> params = {"student_id": studentId.toString()};
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

//parent-student issued library books details api
  Future<Map<String, dynamic>> getStudentLibraryBooksDetails(
      BuildContext context, String studentId,
      {int page = 1, int perPage = 10}) async {
    try {
      print('student ID');
      print(studentId);
      var headers = await ApiHelper().getHeader(context);
      var url = STUDENT_LIBRARY_BOOKS_DETAILS + headers['auth_code'];
      print("URL: $url");

      Map<String, String> params = {
        "student_id": studentId.toString(),
        // "page": page.toString(),
        // "per_page": perPage.toString(),
      };

      var response = await ApiHelper().getTypePost(context, url, params);

      if (response != null) {
        return response; // Assuming the response is a Map<String, dynamic>
      } else {
        throw Exception('Failed to fetch data');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  //parent profile
  getParentDetails(BuildContext context) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = PARENT_PROFILE + headers['auth_code'];
    print(uri);
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  //bus details by id
  getBusDetailsbyId(BuildContext context, String busId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = BUS_DETAILS_BY_ID + headers['auth_code'] + '&bus_id=' + busId;
    print(uri);
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    print('jsonMap');
    print(jsonMap);
    return jsonMap;
  }

  getDownloadPayReceipt(BuildContext context, String id) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = DOWNLOAD_FEE_PAY_RECEIPT + headers['auth_code'] + '&id=' + id;
    print(uri);
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    print('jsonMap');
    print(jsonMap);
    return jsonMap;
  }

//update lat lng
  busDriverUpdateLatLong(
      BuildContext context, String latitude, String longitude) async {
    var headers = await ApiHelper().getHeader(context);
    var url = UPDATE_LAT_LONG + headers['auth_code'];
    Map<String, String> params = {'lat': latitude, 'lng': longitude};
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //student profile
  getStudentProfile(
    BuildContext context,
    String studentId,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = STUDENT_PROFILE + headers['auth_code'];
    Map<String, String> params = {'student_id': studentId};
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getBusStudentCalender(
    BuildContext context,
    String studentId,
    String busId,
  ) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var startDate;
    DateTime now = DateTime.now();

    DateTime currentDate = DateTime(now.year, now.month, now.day);
    startDate = sharedPreferences.getString('filterDate') != null
        ? sharedPreferences.getString('filterDate')?.split(' ')[0]
        : currentDate.toString().split(' ')[0];
    print(startDate);
    var headers = await ApiHelper().getHeader(context);
    var url = BUS_STUDENTS_ATTENDENCE +
        headers['auth_code'] +
        '&bus_id=' +
        busId +
        '&student_id=' +
        studentId +
        '&startDate=' +
        startDate;

    var response = await ApiHelper().getTypeGet(
      context,
      url,
    );
    print(response);
    return response;
  }

  Future<BusRouteModel> getBusRoutes(
      BuildContext context, String busId, String studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = BUS_ROUTE +
        headers['auth_code'] +
        '&bus_id=' +
        busId +
        '&student_id=' +
        studentId;
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    var response = BusRouteModel.fromJson(jsonMap);
    return response;
  }

  Future<dynamic> getBusRoutesWithoutModel(
      BuildContext context, String busId, String studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = BUS_ROUTE +
        headers['auth_code'] +
        '&bus_id=' +
        busId +
        '&student_id=' +
        studentId;
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  //Time Table API
  getTimeTable(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = TIME_TABLE + headers['auth_code'];
    // Obtain shared preferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    print(url);
    DateTime now = DateTime.now();

    DateTime currentDate = DateTime(now.year, now.month, now.day);
    var date = prefs.getString('filterDate') ?? currentDate.toString();
    Map<String, String> params = {'student_id': studentId, 'date': date};
    var response = await ApiHelper().getTypePost(context, url, params);
    print('Gettimetable' + response.toString());
    return response;
  }

  // ATTENDANCE APIS
  getAttendance(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = ATTENDANCE + headers['auth_code'];
    // Obtain shared preferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    print(url);
    DateTime now = DateTime.now();

    DateTime currentDate = DateTime(now.year, now.month, now.day);
    var date = prefs.getString('filterDate')?.split(' ')[0] ??
        currentDate.toString().split(' ')[0];
    Map<String, String> params = {'student_id': studentId, 'date': date};
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  // LEAVE REPORTS APIS

  //  LEAVE TYPES

  getLeaveTypes(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = LEAVE_TYPES + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getClassTeacher(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = CLASS_TEACHER + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getLeaveRequest(BuildContext context, dynamic studentId, leaveId, fromDate,
      toDate, leaveReason, document) async {
    var headers = await ApiHelper().getHeader(context);
    var url = LEAVE_REQUEST + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
      'leave_type_id': leaveId,
      'from_date': fromDate,
      'to_date': toDate,
      'leave_reason': leaveReason,
      'document': document,
    };
    print('ggggggggggg${params}');
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getLeaveReports(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = LEAVE_REPORT + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //Notice board
  getNoticeBoardDetails(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = NOTICE_BOARD + headers['auth_code'];
    print('Noticeurl>>>>>>>>>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print('Noticesresponse>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  //Upcoming assessment list
  getUpcomingAssessmentList(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = UP_COMING_ASSESSMENT_LIST + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //upcomign dairy
  getUpcomingDairy(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = UP_COMING_DAIRY + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //Special days
  getSpecialdays(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = SPECIAL_DAYS + headers['auth_code'];
    print(url);
    Map<String, String> params = {
      'student_id': studentId,
    };

    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //Fees Apis

  getFeeDetails(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = FEE_DETAILS + headers['auth_code'];
    Map<String, String> params = {'student_id': studentId};
    var response = await ApiHelper().getTypePost(context, url, params);
    print('Fee Details response>>>>>>>>$response');
    return response;
  }

  getFeeStructureDetails(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = FEE_STRUCTURE;
    Map<String, String> params = {'student_id': studentId};
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getFullPaymentApi(
      BuildContext context, String studentId, String paymentId) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = FULL_PAYMENT;
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      "student_id": studentId,
      "payment_id": paymentId,
    };
    print('params------------------$params');
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('FullPaymentresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getCapturePaymentApi(BuildContext context, String orderId, String paymentId,
      String amount) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = CAPTURE_PAYMENT;
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'razorpay_order_id': orderId,
      'razorpay_payment_id': paymentId,
      'amount': amount,
    };
    print('captureparams------------------$params');
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('captureresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getPartialPaymentApi(BuildContext context, String orderId, String paymentId,
      String amount) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = PARTIAL_PAYMENT;
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'student_id': orderId,
      'payment_id': paymentId,
      'amount': amount,
    };
    print('partialparams------------------$params');
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('Partialresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getMarksDivisionApi(BuildContext context, String examScheduledId,
      String studentId, String examResultId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = GET_MARKS_DIVISION + headers['auth_code'];
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'exam_scheduled_id': examScheduledId,
      'student_id': studentId,
      'exam_result_id': examResultId
    };
    print('marksparams------------------$params');
    var response = await ApiHelper().getTypePost(context, url, params);
    print('Marksresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getUpdateMarksApi(BuildContext context, String marksDivisionId,
      String examScheduledId, String studentId, String markScored) async {
    var headers = await ApiHelper().getHeader(context);
    var url = UPDATE_MARKS + headers['auth_code'];
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'id': marksDivisionId,
      'exam_schedule_id': examScheduledId,
      'student_id': studentId,
      'marks_scored': markScored,
    };
    print('marksparams------------------$params');
    var response = await ApiHelper().getTypePost(context, url, params);
    print('uPDATE Marksresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getUpdateTotalMarksApi(
      BuildContext context, String examResultId, String studentGrade) async {
    var headers = await ApiHelper().getHeader(context);
    var url = UPDATE_TOTAL_MARKS + headers['auth_code'];
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'exam_result_id': examResultId,
      'grade': studentGrade,
    };
    print('marksparams------------------$params');
    var response = await ApiHelper().getTypePost(context, url, params);
    print('uPDATE Marksresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

//ggggggg
  getFeeTypeDetails(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = FEE_TYPE + headers['auth_code'];
    Map<String, String> params = {'student_id': studentId};
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  markAsRead(
    BuildContext context,
    Map<String, String> param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = MARK_AS_READ + headers['auth_code'];
    Map<String, String> params = param;
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  markAsReadAssessment(
    BuildContext context,
    Map<String, String> param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = MARK_AS_COMPLETE + headers['auth_code'];
    Map<String, String> params = param;
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  payFeeNow(
    BuildContext context,
    Map<String, String> param,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = FEE_PAY_NOW + headers['auth_code'];
    Map<String, String> params = param;
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  Future<dynamic> getRazorpayKeys(
    BuildContext context,
    String studentId,
  ) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = RAZORPAY_KEYS + headers['auth_code'] + '&student_id=' + studentId;
    jsonMap = await ApiHelper().getTypeGet(context, uri);
    return jsonMap;
  }

  getPayFeeDetails(
      BuildContext context, String studentId, feeStructureId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = PAY_FEE + headers['auth_code'];
    Map<String, String> params = {
      'student_id': studentId,
      'fee_structures_id': feeStructureId
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //Razor Pay

  // getRazarpayOrder(
  //     BuildContext context, String amount, String studentId) async {
  //   var headers = await ApiHelper().getHeader(context);
  //   var url = RAZORPAY_ORDER +
  //       headers['auth_code'] +
  //       "&amount=" +
  //       amount +
  //       '&sid=' +
  //       studentId;
  //   var response = await ApiHelper().getTypeGet(context, url);
  //   return response;
  // }
  getRazarpayOrder(BuildContext context, String amount, payFeeId, studentId,
      paymentMode) async {
    var headers = await ApiHelper().getHeader(context);
    var url = RAZORPAY_ORDER + headers['auth_code'];
    Map<String, String> params = {
      'amount': amount,
      'pay_fees_id': payFeeId,
      'student_id': studentId,
      // 'remarks': remarks,
      'payment_mode': paymentMode,
      // 'fee_receipt': feeReceipt
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

  getParentPayNow(
      BuildContext context, String paymentId, String orderId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = PAY_NOW + headers['auth_code'];
    Map<String, String> params = {
      'razorpay_payment_id': paymentId,
      'razorpay_order_id': orderId,
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

  getViewDairy(
    BuildContext context,
    String studentDairyId,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = VIEW_DAIRY + headers['auth_code'];
    Map<String, String> params = {
      'student_has_dairy_id': studentDairyId.toString(),
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

  //view assignment
  getViewAssignment(
    BuildContext context,
    String assignmentDetailsId,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = VIEW_ASSIGNMENT + headers['auth_code'];
    Map<String, String> params = {
      'assignment_details_id': assignmentDetailsId.toString(),
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    return response;
  }

  Future<FeePaymentHistoryModel> getFeePaymentHistory(
      BuildContext context, String studentId) async {
    try {
      var headers = await ApiHelper().getHeader(context);
      var uri = FEE_PAYMENT_HISTORY + headers['auth_code'];
      print('Request URI: $uri');

      Map<String, String> params = {'student_id': studentId};
      var jsonMap = await ApiHelper().getTypePost(context, uri, params);

      print('Raw JSON response: $jsonMap');

      var response = FeePaymentHistoryModel.fromJson(jsonMap);
      print('Parsed response: $response');

      return response;
    } catch (e) {
      print('Error fetching or parsing fee payment history: $e');
      rethrow; // Rethrow or handle the exception as needed
    }
  }

  Future<FeeStructureModel> getFeeStructure(
    BuildContext context,
    String studentId,
  ) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = FEE_PAYMENT_STRUCTURE + headers['auth_code'];
    print(uri);
    Map<String, String> params = {'student_id': studentId};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    print('fee Structure' + jsonMap.toString());
    var response = FeeStructureModel.fromJson(jsonMap);
    return response;
  }

  getDownLoadFee(BuildContext context, String feeId) async {
    var headers = await ApiHelper().getHeader(context);
    var uri = apiBaseUrl + FEE_DOWNLOAD + headers['auth_code'] + '&id=' + feeId;
    print(uri);
    return uri;
  }

  Future<NotificationsModel> getNotifications(
      BuildContext context, String page) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = NOTIFICATIONS + headers['auth_code'];
    print(uri);
    Map<String, String> params = {'page': page};
    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    var response = NotificationsModel.fromJson(jsonMap);
    print('notiiiii response>>>>>>>$response');
    return response;
  }

  getparentNotificationsleave(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = NOTIFICATIONSLEAVE + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  getparentNoticeNotificationsnotice(BuildContext context, param) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var url = NOTIFICATIONSNOTICE + headers['auth_code'];
    jsonMap = await ApiHelper().getTypePost(context, url, param);
    return jsonMap;
  }

  Future<Map<String, dynamic>> getAllNotices(
      BuildContext context, String studentId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = ALL_NOTICES + headers['auth_code'];
    var jsonMap = await ApiHelper()
        .getTypePost(context, url, {'student_id': studentId});
    return jsonMap;
  }

  getDairyList(BuildContext context, String page, String studentId) async {
    // var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = DAIRY + headers['auth_code'];
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    DateTime now = DateTime.now();
    DateTime currentDate = DateTime(now.year, now.month, now.day);
    var date = prefs.getString('filterDate')?.split(' ')[0] ??
        currentDate.toString().split(' ')[0];
    //currentDate.toString();
    print(uri);
    Map<String, String> params = {
      'page': page,
      'student_id': studentId,
      'date':
          //date == ''
          //  ?
          date.toString(),
      //: Estu.dateFormate(DateTime.parse(date.toString())).toString()
    };
    var response = await ApiHelper().getTypePost(context, uri, params);
    print('dairyresponse>>>>>>>>>>$response');

    print('response>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  Future<AssignmentModel> getAssessmentList(
      BuildContext context, String page, String studentId) async {
    var jsonMap;
    var headers = await ApiHelper().getHeader(context);
    var uri = ASSIGNMENT_LIST + headers['auth_code'];
    print("uri>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$uri");
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    DateTime now = DateTime.now();
    DateTime currentDate = DateTime(now.year, now.month, now.day);
    var date = prefs.getString('filterDate')?.split(' ')[0] ??
        currentDate.toString().split(' ')[0];

    print(uri);
    Map<String, String> params = {
      'page': page,
      'student_id': studentId.toString(),
      'date':
          // date == ''
          //     ?
          date.toString(),
      // : Estu.dateFormate(DateTime.parse(date.toString())).toString()
    };

    jsonMap = await ApiHelper().getTypePost(context, uri, params);
    print('jsonMap>>>>>>>>>>>>>>>>>>>>>>$jsonMap');
    var response = AssignmentModel.fromJson(jsonMap);
    print('response>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getParentExams(
    BuildContext context,
    String studentId,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = EXAMS + headers['auth_code'];
    Map<String, String> params = {
      'student_id': studentId.toString(),
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  getExamMarksheet(
    BuildContext context,
    String studentId,
  ) async {
    var headers = await ApiHelper().getHeader(context);
    var url = EXAM_MARKSHEET + headers['auth_code'];
    Map<String, String> params = {
      'student_id': studentId.toString(),
    };
    var response = await ApiHelper().getTypePost(context, url, params);
    print(response);
    return response;
  }

  //

  geParentExamListParent(BuildContext context, String studentId, String classId,
      String sectionId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = PARENT_EXAM_LIST + headers['auth_code'];
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'student_id': studentId,
      'class_id': classId,
      'section_id': sectionId,
    };
    print('marksparams------------------$params');
    var response = await ApiHelper().getTypePost(context, url, params);
    print('uPDATE Marksresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  ///RESULT TABLE
  geParentExamTabel(
      BuildContext context, String studentId, String examId) async {
    var headers = await ApiHelper().getHeader(context);
    var url = PARENT_EXAM_RESULTTABLE + headers['auth_code'];
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'student_id': studentId,
      'exam_id': examId,
    };
    print('marksparams------------------$params');
    var response = await ApiHelper().getTypePost(context, url, params);
    print('uPDAT ETABLE hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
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
}
