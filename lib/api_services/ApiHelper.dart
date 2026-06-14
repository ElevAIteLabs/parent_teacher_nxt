import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/constants/apiConstants.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'totorixApiServices/totorixConstants.dart';

// import '../views/logiPage/loginPage.dart';

class ApiHelper {
  //All Post type request will handle here
  getTypePost(
      BuildContext context, String uri, Map<String, String> params, [headers]) async {
    String jsonResponse;
    var url = apiBaseUrl + uri;
    print(url);
    print("params>>>>>" + params.toString());

    var request = http.MultipartRequest('POST', Uri.parse(url));
    request.fields.addAll(params);
    try {
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var value = await response.stream.bytesToString();

        jsonResponse = value.toString();

        var jsonMap = json.decode(jsonResponse);
        // print(jsonMap);

        return jsonMap;
      } else {
        Estu.errorHandler(context, response.statusCode);
        print(response.reasonPhrase);
      }
    } on SocketException {
      print("error");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Cannot connect to server. Check your network.'),
      ));
      return null;
    }
  }

  //All Get type request will handle here
  getTypeGet(BuildContext context, String uri) async {
    var client = http.Client();
    var jsonMap;
    try {
      var response = await client.get(Uri.parse(apiBaseUrl + uri));
      print(apiBaseUrl + uri);
      if (response.statusCode == 200) {
        var jsonString = response.body;
        jsonMap = json.decode(jsonString);

        return jsonMap;
      } else {
        Estu.errorHandler(context, response.statusCode);
      }
    } on SocketException {
      print("error");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Cannot connect to server. Check your network.'),
      ));
      return null;
    } catch (Exception) {
      return jsonMap;
    }
  }

  getHeader(BuildContext context) async {
    late String authCode;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    authCode = sharedPreferences.getString('authCode')!;
    // ignore: unnecessary_null_comparison
    if (authCode != null) {
      authCode = authCode;
    } else {
      authCode = '1';
    }
    final String userRole = sharedPreferences.getString('user_role') ?? 'parent';
    try {
      final String checkEndpoint = userRole == 'teacher'
          ? 'teacher/check?auth_code='
          : 'parent/check?auth_code=';
      var client = http.Client();
      var checkResponse = await client.get(Uri.parse(apiBaseUrl + checkEndpoint + authCode));
      var res = checkResponse.statusCode == 200 ? json.decode(checkResponse.body) : null;
      print('API Authcode');
      print(authCode);
      print(res);
      if (res != null || res['status'] == "OK") {
        // print(res);
        return {
          'Content-Type': 'application/json; charset=UTF-8',
          'Connection': 'keep-alive',
          'Accept': ' application/json',
          'Accept-Encoding': 'gzip, deflate, br',
          'auth_code': authCode,
        };
      } else {
        return {
          'Content-Type': 'application/json; charset=UTF-8',
          'Connection': 'keep-alive',
          'Accept': ' application/json',
          'Accept-Encoding': 'gzip, deflate, br',
          'auth_code': '1',
        };
      }
    } on SocketException {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Cannot connect to server. Check your network.'),
      ));
      return null;
    }
  }

  getnewHeader(BuildContext context) async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  String? authCode = sharedPreferences.getString('authCode');
  final String userRole = sharedPreferences.getString('user_role') ?? 'parent';

  if (authCode == null || authCode.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Authorization token not found. Please login again.')),
    );
    return null;
  }

  try {
    final String checkEndpoint = userRole == 'teacher'
        ? 'teacher/check?auth_code='
        : 'parent/check?auth_code=';
    var client = http.Client();
    var checkResponse = await client.get(Uri.parse(apiBaseUrl + checkEndpoint + authCode));
    var res = checkResponse.statusCode == 200 ? json.decode(checkResponse.body) : null;
    print('API Authcode: $authCode');
    print(res);

    if (res != null && res['status'] == "OK") {
      return {
        'Content-Type': 'application/json; charset=UTF-8',
        'Connection': 'keep-alive',
        'Accept': 'application/json',
        'Accept-Encoding': 'gzip, deflate, br',
        'Authorization': 'bearer $authCode',
      };
    } else {
      // Token is invalid or expired
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Session expired. Please login again.')),
      );
      return null;
    }
  } on SocketException {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Check Internet Connection')),
    );
    return null;
  }
}
getNewTypePost(BuildContext context, String uri, Map<String, dynamic> params,
    Map<String, String>? headers) async {
  // Check if headers are null (e.g., token expired or missing)
  if (headers == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Authentication failed. Please login again.')),
    );
    return null;
  }

  String jsonResponse;
  // Extract auth_code from Authorization header and pass as query param
  final authCode = headers['Authorization']?.replaceFirst('bearer ', '') ?? '';
  var url = Uri.parse(newApiBaseUrl + uri + (authCode.isNotEmpty ? '?auth_code=$authCode' : ''));
  print(url);
  print("params>>>>> $params");
  print("headers>>>>> $headers");

  try {
    var response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(params),
    );

    print('here REsss');
    print(response);
    print(response.statusCode);
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      jsonResponse = response.body;
      var jsonMap = json.decode(jsonResponse);
      print('jsonMap>>>>>>>>>>>>>>>>>>$jsonMap');
      return jsonMap;
    } else {
      Estu.errorHandler(context, response.statusCode);
      print('errooooorrrr');
      print(response.reasonPhrase);
    }
  } on SocketException {
    print("error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Check Internet')),
    );
  }
}


  getNewTypeGet(BuildContext context, String uri,
      [Map<String, String>? headers]) async {
    var client = http.Client();
    var url = newApiBaseUrl + uri;
    print('get urll>>>>>>>>$url');
    var jsonMap;
    try {
      var response = await client.get(Uri.parse(url), headers: headers);
      print(url);
      if (response.statusCode == 200) {
        var jsonString = response.body;
        jsonMap = json.decode(jsonString);
        print('json>>>>>>>>>>>>>>>>$jsonMap');
        return jsonMap;
      } else {
        Estu.errorHandler(context, response.statusCode);
        print('errorrr hereee>>>>>>');
        print(response.statusCode);
      }
    } on SocketException {
      print("error");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Cannot connect to server. Check your network.'),
      ));
      return null;
    } catch (Exception) {
      print('Exception>>>>>$Exception');
      return jsonMap;
    }
  }

  static createAlert(BuildContext context, error, errormsg) async {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: tWhite,
            title: Text(error),
            content: Text(errormsg),
          );
        });
  }

  static checkLogin(BuildContext context, authCode) async {
    late String authCode;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    authCode = sharedPreferences.getString('authCode')!;
    // ignore: unnecessary_null_comparison
    if (authCode != null) {
      authCode = authCode;
    } else {
      authCode = '1';
    }
    var res = await UserAPI().checkApi(authCode);

    print(authCode);
    print(res);
    if (res != null && res['status'] == "OK") {
      return 1;
    } else {
      // Estu.navigateTo(context, LoginPage());
      createAlert(context, 'message', 'session not found please login');
    }
  }
}
