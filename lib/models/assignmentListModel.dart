// To parse this JSON data, do
//
//     final assignmentModel = assignmentModelFromJson(jsonString);

// import 'package:meta/meta.dart';
import 'dart:convert';

AssignmentModel assignmentModelFromJson(String str) =>
    AssignmentModel.fromJson(json.decode(str));

String assignmentModelToJson(AssignmentModel data) =>
    json.encode(data.toJson());

class AssignmentModel {
  String status;
  String url;
  List<Detail> details;

  AssignmentModel({
    required this.status,
    required this.url,
    required this.details,
  });

  factory AssignmentModel.fromJson(Map<String, dynamic> json) =>
      AssignmentModel(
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
  int id;
  int studentId;
  int studentAssessmentId;
  AssignmentDetails assignmentDetails;
  DateTime date;
  int isRead;
  int status;
  DateTime createdOn;
  DateTime updatedOn;
  int createUserId;
  int updateUserId;

  Detail({
    required this.id,
    required this.studentId,
    required this.studentAssessmentId,
    required this.assignmentDetails,
    required this.date,
    required this.isRead,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        id: json["id"] ?? 0, // Provide a default value if null
        studentId: json["student_id"] ?? 0, // Provide a default value if null
        studentAssessmentId: json["student_assessment_id"] ??
            0, // Provide a default value if null
        assignmentDetails: json["assignment_details"] != null
            ? AssignmentDetails.fromJson(json["assignment_details"])
            : AssignmentDetails(
                id: 0,
                campusId: 0,
                teacherDetailsId: 0,
                teacherName: '',
                subjectTimetableId: 0,
                academicYearId: 0,
                classId: 0,
                sectionId: 0,
                subjectId: 0,
                assessment: '',
                subjectName: '',
                submissionDate: DateTime.now(),
                document: '',
                status: 0,
                createUserId: 0,
                updateUserId: 0,
                createdOn: DateTime.now(),
                updatedOn: DateTime.now(),
              ),
        date: json["date"] != null
            ? DateTime.parse(json["date"])
            : DateTime.now(), // Provide a default value if null
        isRead: json["is_read"] ?? 0, // Provide a default value if null
        status: json["status"] ?? 0, // Provide a default value if null
        createdOn: json["created_on"] != null
            ? DateTime.parse(json["created_on"])
            : DateTime.now(), // Provide a default value if null
        updatedOn: json["updated_on"] != null
            ? DateTime.parse(json["updated_on"])
            : DateTime.now(), // Provide a default value if null
        createUserId:
            json["create_user_id"] ?? 0, // Provide a default value if null
        updateUserId:
            json["update_user_id"] ?? 0, // Provide a default value if null
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "student_id": studentId,
        "student_assessment_id": studentAssessmentId,
        "assignment_details": assignmentDetails.toJson(),
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "is_read": isRead,
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
      };
}

class AssignmentDetails {
  int id;
  int campusId;
  int teacherDetailsId;
  String teacherName;
  int subjectTimetableId;
  int academicYearId;
  int classId;
  int sectionId;
  int subjectId;
  String assessment;
  String subjectName;
  DateTime submissionDate;
  String document;
  int status;
  int createUserId;
  int updateUserId;
  DateTime createdOn;
  DateTime updatedOn;

  AssignmentDetails({
    required this.id,
    required this.campusId,
    required this.teacherDetailsId,
    required this.teacherName,
    required this.subjectTimetableId,
    required this.academicYearId,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
    required this.assessment,
    required this.subjectName,
    required this.submissionDate,
    required this.document,
    required this.status,
    required this.createUserId,
    required this.updateUserId,
    required this.createdOn,
    required this.updatedOn,
  });

  factory AssignmentDetails.fromJson(Map<String, dynamic> json) =>
      AssignmentDetails(
        id: json["id"],
        campusId: json["campus_id"],
        teacherDetailsId: json["teacher_details_id"],
        teacherName: json["teacher_name"],
        subjectTimetableId: json["subject_timetable_id"],
        academicYearId: json["academic_year_id"],
        classId: json["class_id"],
        sectionId: json["section_id"],
        subjectId: json["subject_id"],
        assessment: json["assessment"],
        subjectName: json['subject_name'],
        submissionDate: DateTime.parse(json["submission_date"]),
        document: json["document"],
        status: json["status"],
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "teacher_details_id": teacherDetailsId,
        "teacher_name": teacherName,
        "subject_timetable_id": subjectTimetableId,
        "academic_year_id": academicYearId,
        "class_id": classId,
        "section_id": sectionId,
        "subject_id": subjectId,
        "assessment": assessment,
        "submission_date":
            "${submissionDate.year.toString().padLeft(4, '0')}-${submissionDate.month.toString().padLeft(2, '0')}-${submissionDate.day.toString().padLeft(2, '0')}",
        "document": document,
        "status": status,
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "created_on":
            "${createdOn.year.toString().padLeft(4, '0')}-${createdOn.month.toString().padLeft(2, '0')}-${createdOn.day.toString().padLeft(2, '0')}",
        "updated_on": updatedOn.toIso8601String(),
      };
}
