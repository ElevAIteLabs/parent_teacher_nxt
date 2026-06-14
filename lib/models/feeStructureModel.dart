// To parse this JSON data, do
//
//     final feeStructureModel = feeStructureModelFromJson(jsonString);

// import 'package:meta/meta.dart';
import 'dart:convert';

FeeStructureModel feeStructureModelFromJson(String str) =>
    FeeStructureModel.fromJson(json.decode(str));

String feeStructureModelToJson(FeeStructureModel data) =>
    json.encode(data.toJson());

class FeeStructureModel {
  String status;
  String url;
  List<Detail> details;

  FeeStructureModel({
    required this.status,
    required this.url,
    required this.details,
  });

  factory FeeStructureModel.fromJson(Map<String, dynamic> json) =>
      FeeStructureModel(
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
  int feeTypeId;
  String title;
  int studentClassId;
  int classSectionId;
  int fee;
  int maximumDetuction;
  PayFees payFees;
  bool paid;
  DateTime createdOn;
  DateTime? updatedOn; // Nullable
  int? createUserId; // Nullable
  int? updateUserId; // Nullable

  Detail({
    required this.id,
    required this.campusId,
    required this.feeTypeId,
    required this.title,
    required this.studentClassId,
    required this.classSectionId,
    required this.fee,
    required this.maximumDetuction,
    required this.payFees,
    required this.paid,
    required this.createdOn,
    this.updatedOn,
    this.createUserId,
    this.updateUserId,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        id: json["id"] ?? 0,
        campusId: json["campus_id"] ?? 0,
        feeTypeId: json["fee_type_id"] ?? 0,
        title: json["title"] ?? '',
        studentClassId: json["student_class_id"] ?? 0,
        classSectionId: json["class_section_id"] ?? 0,
        fee: json["fee"] ?? 0,
        maximumDetuction: json["maximum_detuction"] ?? 0,
        payFees: PayFees.fromJson(json["pay_fees"] ?? {}),
        paid: json["paid"] ?? false,
        createdOn: json["created_on"] != null
            ? DateTime.parse(json["created_on"])
            : DateTime.now(),
        updatedOn: json["updated_on"] != null
            ? DateTime.parse(json["updated_on"])
            : null,
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "fee_type_id": feeTypeId,
        "title": title,
        "student_class_id": studentClassId,
        "class_section_id": classSectionId,
        "fee": fee,
        "maximum_detuction": maximumDetuction,
        "pay_fees": payFees.toJson(),
        "paid": paid,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn?.toIso8601String(), // Nullable
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
      };
}

class PayFees {
  int id;
  int studentId;
  String referenceNumber;
  int feesCut;
  int status;
  DateTime createdOn;
  DateTime updatedOn;
  int createUserId;
  int updateUserId;
  int balance;
  dynamic dueDate; // Assuming dueDate can be null or any type

  PayFees({
    required this.id,
    required this.studentId,
    required this.referenceNumber,
    required this.feesCut,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
    required this.balance,
    this.dueDate,
  });

  factory PayFees.fromJson(Map<String, dynamic> json) => PayFees(
        id: json["id"] ?? 0,
        studentId: json["student_id"] ?? 0,
        referenceNumber: json["reference_number"] ?? '',
        feesCut: json["fees_cut"] ?? 0,
        status: json["status"] ?? 0,
        createdOn: json["created_on"] != null
            ? DateTime.parse(json["created_on"])
            : DateTime.now(),
        updatedOn: json["updated_on"] != null
            ? DateTime.parse(json["updated_on"])
            : DateTime.now(),
        createUserId: json["create_user_id"] ?? 0,
        updateUserId: json["update_user_id"] ?? 0,
        balance: json["balance"] ?? 0,
        dueDate: json["due_date"], // Assuming it can be null
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "student_id": studentId,
        "reference_number": referenceNumber,
        "fees_cut": feesCut,
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "balance": balance,
        "due_date": dueDate,
      };
}
