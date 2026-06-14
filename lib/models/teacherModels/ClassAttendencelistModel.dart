// To parse this JSON data, do
//
//     final classAttendenceListModel = classAttendenceListModelFromJson(jsonString);

import 'dart:convert';

ClassAttendenceListModel classAttendenceListModelFromJson(String str) => ClassAttendenceListModel.fromJson(json.decode(str));

String classAttendenceListModelToJson(ClassAttendenceListModel data) => json.encode(data.toJson());

class ClassAttendenceListModel {
  dynamic status;
  dynamic url;
  List<Detail> details;
  dynamic total;
  dynamic totalPresent;
  dynamic totalAbsent;
  dynamic date;
  dynamic welcomeClass;
  dynamic section;
  dynamic timeFrom;
  dynamic timeTo;

  ClassAttendenceListModel({
    required this.status,
    required this.url,
    required this.details,
    required this.total,
    required this.totalPresent,
    required this.totalAbsent,
    required this.date,
    required this.welcomeClass,
    required this.section,
    required this.timeFrom,
    required this.timeTo,
  });

  factory ClassAttendenceListModel.fromJson(Map<String, dynamic> json) => ClassAttendenceListModel(
        status: json["status"],
        url: json["url"],
        details: List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
        total: json["total"],
        totalPresent: json["total_present"],
        totalAbsent: json["total_absent"],
        date: DateTime.parse(json["date"]),
        welcomeClass: json["class"],
        section: json["section"],
        timeFrom: json["time_from"],
        timeTo: json["time_to"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "url": url,
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
        "total": total,
        "total_present": totalPresent,
        "total_absent": totalAbsent,
        "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "class": welcomeClass,
        "section": section,
        "time_from": timeFrom,
        "time_to": timeTo,
      };
}

class Detail {
  dynamic studentClassAttendanceId;
  StudentDetails studentDetails;
  dynamic teacherId;
  dynamic subjectTimetableId;
  dynamic academicYearId;
  dynamic subjectGroupId;
  dynamic subjectId;
  dynamic date;
  dynamic period;
  dynamic status;
  dynamic createUserId;
  dynamic updateUserId;
  dynamic createdOn;
  dynamic updatedOn;

  Detail({
    required this.studentClassAttendanceId,
    required this.studentDetails,
    required this.teacherId,
    required this.subjectTimetableId,
    required this.academicYearId,
    required this.subjectGroupId,
    required this.subjectId,
    required this.date,
    required this.period,
    required this.status,
    required this.createUserId,
    required this.updateUserId,
    required this.createdOn,
    required this.updatedOn,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        studentClassAttendanceId: json["student_class_attendance_id"],
        studentDetails: StudentDetails.fromJson(json["student_details"]),
        teacherId: json["teacher_id"],
        subjectTimetableId: json["subject_timetable_id"],
        academicYearId: json["academic_year_id"],
        subjectGroupId: json["subject_group_id"],
        subjectId: json["subject_id"],
        date: DateTime.parse(json["date"]),
        period: json["period"],
        status: json["status"],
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
      );

  Map<String, dynamic> toJson() => {
        "student_class_attendance_id": studentClassAttendanceId,
        "student_details": studentDetails.toJson(),
        "teacher_id": teacherId,
        "subject_timetable_id": subjectTimetableId,
        "academic_year_id": academicYearId,
        "subject_group_id": subjectGroupId,
        "subject_id": subjectId,
        "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "period": period,
        "status": status,
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
      };
}

class StudentDetails {
  dynamic studentId;
  dynamic admissionNumber;
  dynamic roolNumber;
  dynamic profilePhoto;
  dynamic studentName;
  dynamic gender;
  dynamic dateOfBirth;
  dynamic status;

  StudentDetails({
    required this.studentId,
    required this.admissionNumber,
    required this.roolNumber,
    required this.profilePhoto,
    required this.studentName,
    required this.gender,
    required this.dateOfBirth,
    required this.status,
  });

  factory StudentDetails.fromJson(Map<dynamic, dynamic> json) => StudentDetails(
        studentId: json["student_id"],
        admissionNumber: json["admission_number"],
        roolNumber: json["rool_number"],
        profilePhoto: json["profile_photo"],
        studentName: json["student_name"],
        gender: json["gender"],
        dateOfBirth: DateTime.parse(json["date_of_birth"] ?? DateTime.now().toString()),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "student_id": studentId,
        "admission_number": admissionNumber,
        "rool_number": roolNumber,
        "profile_photo": profilePhoto,
        "student_name": studentName,
        "gender": gender,
        "date_of_birth":
            "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
        "status": status,
      };
}