import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:flutter/material.dart';

class ParentProvider with ChangeNotifier {
  String _feeAmount = '0';
  String _payFeeId = '0';
  String selectedDateTime = '0';
  String get feeAmount => _feeAmount;
  String get payFeeId => _payFeeId;
  String get selectedDateTimes => selectedDateTime;
  var selectedDate;
  String get _selectedDate => selectedDate;

  busStudentCalender(context, String busId, String studentId) async {
    var res = await UserAPI().getBusStudentCalender(context, busId, studentId);
    if (res != null && res['status'] == 'OK') {}
    notifyListeners();
    return res;
  }

  feePaymentMode(context, String studentId, feeStructureId) async {
    var res =
        await UserAPI().getPayFeeDetails(context, studentId, feeStructureId);
    if (res != null && res['status'] == 'OK') {
      _feeAmount = res['details']['pay_fee'].toString();
      _payFeeId = res['details']['pay_fees_id'].toString();
    }
    notifyListeners();
    return res;
  }

  clearPayMentValues() {
    _feeAmount = '0';
    notifyListeners();
    return _feeAmount;
  }

  clearPayMentId() {
    _payFeeId = '0';
    notifyListeners();
    return _payFeeId;
  }

  storeDateTimeValues() {
    selectedDate = DateTime.now().toString();
    notifyListeners();
    return _feeAmount;
  }

  var storeURL;
  storeImage(value) {
    storeURL = value;
    notifyListeners();
  }

  var storeMarksheetUrl;
  storeMarsheetImage(value) {
    storeMarksheetUrl = value;
    notifyListeners();
  }

  var leaveTypes;
  storeLeaveTypes(value) {
    leaveTypes = value;
    notifyListeners();
  }

  String marksGrade = '';
  String get getMarksGrade => marksGrade;
  storemarksGrade(String value) {
    marksGrade = value;
    print(value);
    notifyListeners();
  }

  var leaveTypeId;
  storeLeaveTypeID(value) {
    leaveTypeId = value;
    notifyListeners();
  }

  bool isHostel = false;
  showHostel(value) {
    isHostel = value;
    print(isHostel);
    notifyListeners();
  }
}
