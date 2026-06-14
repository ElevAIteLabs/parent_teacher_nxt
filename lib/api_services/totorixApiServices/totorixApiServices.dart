import 'package:NXT_School_managment_teacher_parent/api_services/totorixApiServices/totorixConstants.dart';

import 'package:flutter/material.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/ApiHelper.dart';
import 'dart:convert';

class TotorixApi {
  getOtherClassApiDetails(BuildContext context, String studentId) async {
    var url = TOTORIX_OTHER_CLASS + studentId;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getOtherClassYearDetails(
    BuildContext context,
  ) async {
    var url = TUTORIX_SELECT_SPECIAL_CLASSES_YEARS;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getSelectClassDetails(BuildContext context, String studentId) async {
    var url = TUTORIX_CLASS + studentId;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getSubscriptionSummaryDetails(BuildContext context, SUTENTID) async {
    var url = TUTORIX_SUBSCRIPTION_SUMMARY + SUTENTID;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    // if(response.statusCode == 404)
    // {
    //   var obb = {
    //       "status": "NOK",
    //       "error": "Not Found"
    //   };
    //   return obb;
    // }
    // else if(response.statusCode == 403)
    // {
    //   var obb = {
    //       "status": "NOK",
    //       "error": "Not authorized"
    //   };
    //   return obb;
    // }
    // else if(response.statusCode == 200)
    // {
    //   return response;
    // }
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getlecturebysectionsDetails(
      BuildContext context, SectionId, SubjectIdkk, ClassIdFromsub) async {
    var url = TOTORIX_LECTURE_BY_SECTIONS +
        SectionId +
        '/' +
        SubjectIdkk +
        '/' +
        ClassIdFromsub;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    // if(response.statusCode == 404)
    // {
    //   var obb = {
    //       "status": "NOK",
    //       "error": "Not Found"
    //   };
    //   return obb;
    // }
    // else if(response.statusCode == 403)
    // {
    //   var obb = {
    //       "status": "NOK",
    //       "error": "Not authorized"
    //   };
    //   return obb;
    // }
    // else if(response.statusCode == 200)
    // {
    //   return response;
    // }
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getSubscriptionDetails(
    BuildContext context,
  ) async {
    var url = TUTORIX_SUBSCRIPTION;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getSelectClasses(
    BuildContext context,
    String studentId,
    String selectionType,
    List<int> selectedClasses,
  ) async {
    var url = TUTORIX_SELECT_CLASSES;
    var headers = await ApiHelper().getnewHeader(context);
    List<int> selectedClassIntegers = selectedClasses;

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
      'selectionType': selectionType,
      'selectedClass': selectedClassIntegers,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  getSelectSpecialClasses(
    BuildContext context,
    String studentId,
    String selectionType,
    List<dynamic> selectedClasses,
  ) async {
    var url = TUTORIX_SELECT_SPECIAL_CLASSES;
    var headers = await ApiHelper().getnewHeader(context);
    List<dynamic> selectedClassIntegers = selectedClasses;

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
      'selectionType': selectionType,
      'selectedClass': selectedClassIntegers,
    };
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print(params);
    print("eeeeeeeeeeeeeeeeeeeeeeeeeeeee");
    return response;
  }
  // getsubscribedclasses(
  //   BuildContext context,
  //   String studentId,
  //   String selectionType,
  //   List<dynamic> selectedClasses,
  // ) async {
  //   var url = SUBSCRIBED_CLASSES_TOTORIX;
  //   var headers = await ApiHelper().getnewHeader(context);
  //   List<dynamic> selectedClassIntegers = selectedClasses;

  //   // Convert params to `Map<String, String>`
  //   Map<String, dynamic> params = {
  //     'student_id': studentId,
  //     'selectionType': selectionType,
  //     'selectedClass': selectedClassIntegers,
  //   };
  //   print("eeeeeeeeeeeeeeeeeeeeeeeeeeeee");
  //   print(params);
  //   var response =
  //       await ApiHelper().getNewTypePost(context, url, params, headers);
  //   print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
  //   return response;
  // }
  getCartDetails(
    BuildContext context,
    String studentId,
  ) async {
    var url = TUTORIX_CART_INFO + studentId;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }
  getDeleteCartDetails(
    BuildContext context,
  
  ) async {
    var url = TUTORIX_DELETE_CART ;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url,  headers);
    print('Delete response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getsubjectByClassDetails(
    BuildContext context,
    String Subcriptionstatus,
  ) async {
    var url = TOTORIX_SUBJECT_BY_CLASS + Subcriptionstatus;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getsubjectBySectonDetails(
    BuildContext context,
    String Subjectid,
    String class_id,
  ) async {
    var url = TOTORIX_SUBJECT_BY_CLASS_SECTION + Subjectid + '/' + class_id;
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getFreeTrialApi(BuildContext context, String studentId) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = FREE_TRIAL_TOTORIX;
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {
      'student_id': studentId,
    };
    print('captureparams------------------$params');
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('captureresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getsubscribes(
    BuildContext context,
    String studentId,
  ) async {
    var url = SUBSCRIBED_CLASSES_TOTORIX;
    print(url);
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  gettotoricVideoDetails(
    BuildContext context,
    String lecture_id,
    String subscription_item_id,
    String subjectId,
    String SectionId,
  ) async {
    var url = TOTORIX_LECTURE_BY_SECTIONS_VIDEO_DETAILS;
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'lecture_id': lecture_id,
      'subscription_item_id': subscription_item_id,
      'subject_id': subjectId,
      'section_id': SectionId,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  checkSubscriptionDetails(
    BuildContext context,
    String studentId,
  ) async {
    var url = TOTORIX_CHECK_SUBSCRIPTION + studentId;
    print('sub url>>>>>>>>>$url');
    var headers = await ApiHelper().getnewHeader(context);
    var response = await ApiHelper().getNewTypeGet(context, url, headers);
    print('subresponse hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  proceedPaymentApi(
      BuildContext context, String studentId, String cartId) async {
    var url = TOTORIX_PROCEED_PAYMENT;
    print(url);
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'cart_id': cartId,
      'student_id': studentId,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  capturePaymentApi(
      BuildContext context,
      String studentId,
      String razorpayOrderId,
      String razorpayPaymentId,
      String subscriptionId,
      String amount) async {
    var url = TOTORIX_CAPTURE_PAYMENT;
    print(url);
    var headers = await ApiHelper().getnewHeader(context);

    // Convert params to `Map<String, String>`
    Map<String, dynamic> params = {
      'student_id': studentId,
      'razorpay_order_id': razorpayOrderId,
      'razorpay_payment_id': razorpayPaymentId,
      'subscription_id': subscriptionId,
      'amount': amount,
    };

    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }

  getApplyCouponApi(
      BuildContext context, String cartId, String couponCode) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = TOTORIX_APPLY_COUPON;
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {'cart_id': cartId, 'code': couponCode};
    print('params------------------$params');
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getRemoveCouponApi(
    BuildContext context,
    String cartId,
  ) async {
    var headers = await ApiHelper().getnewHeader(context);
    var url = TOTORIX_REMOVE_COUPON;
    print('url>>>>>>>>>>>>>>>>>>>$url');
    Map<String, String> params = {'cart_id': cartId};
    print('params------------------$params');
    var response =
        await ApiHelper().getNewTypePost(context, url, params, headers);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');
    return response;
  }

  getInvoiceApi(
    BuildContext context,
    String subscriptionId,
  ) async {
    var url = TOTORIX_DOWNLOAD_INVOICE+subscriptionId;
    print(url);
    var response = await ApiHelper().getNewTypeGet(context, url);
    print('response hereee>>>>>>>>>>>>>>>>>>>>>>>>>>>$response');

    return response;
  }
}
