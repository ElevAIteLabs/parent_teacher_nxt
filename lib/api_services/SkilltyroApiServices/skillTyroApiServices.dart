import 'package:NXT_School_managment_teacher_parent/api_services/SkilltyroApiServices/skilltyroConstants.dart';
// import 'package:NXT_School_managment_teacher_parent/api_services/totorixApiServices/totorixConstants.dart';

import 'package:flutter/material.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'dart:convert';

class SkillTyroApi {
  onlineassisment(
    BuildContext context,
    String studentId,
    String sectionId,
  ) async {
    var url = ONLINE_ASSESMENT_LIST;
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
      'section_id': sectionId,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  onlineassismentquetion(
    BuildContext context,
    String onlineassismentId,
    String lastquestionId,
  ) async {
    var url = ONLINE_ASSESMENT_QUESTION_LIST;
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'online_assessment_id': onlineassismentId,
      'last_question_id': lastquestionId,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  onlineassismentanswer(
    BuildContext context,
    String studentId,
    String questionId,
    String optionId,
    String answertext,
    String startTime,
  ) async {
    var url = ONLINE_ASSESMENT_ANSWER;
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
      'question_id': questionId,
      'option_id': optionId,
      'answer_text':  answertext,
      'start_time':  startTime,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }
   
  
  onlineassismentresult(
    BuildContext context,
    String studentId,
    String assessmentId,
  ) async {
    var url = ONLINE_ASSESMENT_RESULT;
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
      'assessment_id': assessmentId,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

   
}
