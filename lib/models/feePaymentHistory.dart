// To parse this JSON data, do
//
//     final feePaymentHistoryModel = feePaymentHistoryModelFromJson(jsonString);

// import 'package:meta/meta.dart';
import 'dart:convert';

FeePaymentHistoryModel feePaymentHistoryModelFromJson(String str) =>
    FeePaymentHistoryModel.fromJson(json.decode(str));

String feePaymentHistoryModelToJson(FeePaymentHistoryModel data) =>
    json.encode(data.toJson());

class FeePaymentHistoryModel {
  String status;
  String url;
  List<Detail> details;

  FeePaymentHistoryModel({
    required this.status,
    required this.url,
    required this.details,
  });

  factory FeePaymentHistoryModel.fromJson(Map<String, dynamic> json) =>
      FeePaymentHistoryModel(
        status: json["status"] ?? '', // Default to an empty string if null
        url: json["url"] ?? '', // Default to an empty string if null
        details: json["details"] == null
            ? [] // Default to an empty list if null
            : List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "url": url,
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
      };
}

class Detail {
  int id;
  int campusId;
  int studentId;
  int payFeesId;
  String feeType;
  String paidReferenceNumber;
  int paymentMode;
  int feeCollectedBy;
  int paidAmount;
  int balanceAmount;
  String? remarks; // Nullable
  int status;
  DateTime createdOn;
  DateTime? updatedOn; // Nullable
  int? createUserId; // Nullable
  int? updateUserId; // Nullable

  Detail({
    required this.id,
    required this.campusId,
    required this.studentId,
    required this.payFeesId,
    required this.feeType,
    required this.paidReferenceNumber,
    required this.paymentMode,
    required this.feeCollectedBy,
    required this.paidAmount,
    required this.balanceAmount,
    this.remarks,
    required this.status,
    required this.createdOn,
    this.updatedOn,
    this.createUserId,
    this.updateUserId,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        id: json["id"],
        campusId: json["campus_id"],
        studentId: json["student_id"],
        payFeesId: json["pay_fees_id"],
        feeType: json["fee_type"] ?? '', // Default to an empty string if null
        paidReferenceNumber: json["paid_reference_number"] ??
            '', // Default to an empty string if null
        paymentMode: json["payment_mode"],
        feeCollectedBy: json["fee_collected_by"],
        paidAmount: json["paid_amount"],
        balanceAmount: json["balance_amount"],
        remarks: json["remarks"], // Nullable
        status: json["status"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: json["updated_on"] != null
            ? DateTime.parse(json["updated_on"])
            : null, // Nullable
        createUserId: json["create_user_id"], // Nullable
        updateUserId: json["update_user_id"], // Nullable
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "student_id": studentId,
        "pay_fees_id": payFeesId,
        "fee_type": feeType,
        "paid_reference_number": paidReferenceNumber,
        "payment_mode": paymentMode,
        "fee_collected_by": feeCollectedBy,
        "paid_amount": paidAmount,
        "balance_amount": balanceAmount,
        "remarks": remarks,
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn?.toIso8601String(), // Nullable
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
      };
}
