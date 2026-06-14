// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

DairyListModel welcomeFromJson(String str) => DairyListModel.fromJson(json.decode(str));

String welcomeToJson(DairyListModel data) => json.encode(data.toJson());

class DairyListModel {
  String status;
  String url;
  List<DairyListDetails> details;

  DairyListModel({
    required this.status,
    required this.url,
    required this.details,
  });

  factory DairyListModel.fromJson(Map<String, dynamic> json) => DairyListModel(
        status: json["status"],
        url: json["url"],
        details: List<DairyListDetails>.from(json["details"].map((x) => DairyListDetails.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "url": url,
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
      };
}

class DairyListDetails {
  dynamic id;
  dynamic classId;
  dynamic detailClass;
  dynamic sectionId;
  dynamic section;
  dynamic dayId;
  dynamic teacherDetailsId;
  dynamic timeFrom;
  dynamic timeTo;
  dynamic subjectTimetableId;
  dynamic academicYearId;
  dynamic status;
  dynamic createUserId;
  dynamic updateUserId;
  dynamic createdOn;
  dynamic updatedOn;
  dynamic subject;
  dynamic edit;

  DairyListDetails({
    required this.id,
    required this.classId,
    required this.detailClass,
    required this.sectionId,
    required this.section,
    required this.dayId,
    required this.teacherDetailsId,
    required this.timeFrom,
    required this.timeTo,
    required this.subjectTimetableId,
    required this.academicYearId,
    required this.status,
    required this.createUserId,
    required this.updateUserId,
    required this.createdOn,
    required this.updatedOn,
    required this.subject,
    required this.edit,
  });

  factory DairyListDetails.fromJson(Map<String, dynamic> json) => DairyListDetails(
        id: json["id"],
        classId: json["class_id"],
        detailClass: json["class"],
        sectionId: json["section_id"],
        section: json["section"],
        dayId: json["day_id"],
        teacherDetailsId: json["teacher_details_id"],
        timeFrom: json["time_from"],
        timeTo: json["time_to"],
        subjectTimetableId: json["subject_timetable_id"],
        academicYearId: json["academic_year_id"],
        status: json["status"],
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
        subject: json["subject"],
        edit: json["subject"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "class_id": classId,
        "class": detailClass,
        "section_id": sectionId,
        "section": section,
        "day_id": dayId,
        "teacher_details_id": teacherDetailsId,
        "time_from": timeFrom,
        "time_to": timeTo,
        "subject_timetable_id": subjectTimetableId,
        "academic_year_id": academicYearId,
        "status": status,
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "subject": subject,
        'edit': edit,
      };
}