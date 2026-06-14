// To parse this JSON data, do
//
//     final TeacherNotificationsModel = TeacherNotificationsModelFromJson(jsonString);

// import 'package:meta/meta.dart';
import 'dart:convert';

TeacherNotificationsModel TeacherNotificationsModelFromJson(String str) =>
    TeacherNotificationsModel.fromJson(json.decode(str));

String TeacherNotificationsModelToJson(TeacherNotificationsModel data) =>
    json.encode(data.toJson());

class TeacherNotificationsModel {
  TeacherNotificationsModel({
    required this.status,
    required this.url,
    required this.details,
  });

  String status;
  String url;
  List<Detail> details;

  factory TeacherNotificationsModel.fromJson(Map<String, dynamic> json) =>
      TeacherNotificationsModel(
        status: json["status"],
        url: json["url"],
        details:
            List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "url": url,
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
      };
}

class Detail {
  Detail({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.url,
    required this.imageUrl,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
    required this.notificationtype,
    required this.notificationtypeId,
  });

  int id;
  int userId;
  dynamic title;
  dynamic description;
  dynamic url;
  dynamic imageUrl;
  int status;
  DateTime createdOn;
  DateTime updatedOn;
  int createUserId;
  int updateUserId;
  dynamic notificationtype;
  dynamic notificationtypeId;

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        id: json["id"],
        userId: json["user_id"],
        title: json["title"],
        description: json["description"],
        url: json["url"],
        imageUrl: json["image_url"],
        status: json["status"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
        notificationtype: json["notification_type"],
        notificationtypeId: json["notification_type_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "title": title,
        "description": description,
        "url": url,
        "image_url": imageUrl,
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "notification_type": notificationtype,
        "notification_type_id": notificationtypeId,
      };
}
