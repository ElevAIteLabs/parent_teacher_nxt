import 'dart:convert';

DairylistModel dairylistModelFromJson(String str) =>
    DairylistModel.fromJson(json.decode(str));

String dairylistModelToJson(DairylistModel data) => json.encode(data.toJson());

class DairylistModel {
  String status;
  String url;
  List<Detail> details;

  DairylistModel({
    required this.status,
    required this.url,
    required this.details,
  });

  factory DairylistModel.fromJson(Map<String, dynamic> json) => DairylistModel(
        status: json["status"]?.toString() ?? '',
        url: json["url"]?.toString() ?? '',
        details: json["details"] == null
            ? []
            : List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "url": url,
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
      };
}

class Detail {
  dynamic studentHasDairyId;
  StudentDetails studentDetails;
  StudentDairyDetails studentDairyDetails;
  dynamic studentDairyId;
  dynamic isRead;
  DateTime date;
  dynamic status;
  DateTime createdOn;
  DateTime? updatedOn;
  int? createUserId;
  int? updateUserId;

  Detail({
    required this.studentHasDairyId,
    required this.studentDetails,
    required this.studentDairyDetails,
    required this.studentDairyId,
    required this.isRead,
    required this.date,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        studentHasDairyId: json["student_has_dairy_id"] ?? 0,
        studentDetails: StudentDetails.fromJson(
            json["student_details"] ?? <String, dynamic>{}),
        studentDairyDetails: StudentDairyDetails.fromJson(
            json["student_dairy_details"] ?? <String, dynamic>{}),
        studentDairyId: json["student_dairy_id"] ?? 0,
        isRead: json["is_read"] ?? 0,
        date: DateTime.tryParse(json["date"] ?? '') ?? DateTime.now(),
        status: json["status"] ?? '',
        createdOn:
            DateTime.tryParse(json["created_on"] ?? '') ?? DateTime.now(),
        updatedOn: json["updated_on"] != null
            ? DateTime.parse(json["updated_on"])
            : null,
        createUserId: json["create_user_id"] ?? 0,
        updateUserId: json["update_user_id"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "student_has_dairy_id": studentHasDairyId,
        "student_details": studentDetails.toJson(),
        "student_dairy_details": studentDairyDetails.toJson(),
        "student_dairy_id": studentDairyId,
        "is_read": isRead,
        "date": date.toIso8601String(),
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn?.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
      };
}

class StudentDairyDetails {
  dynamic id;
  dynamic campusId;
  TeacherDetails teacherDetails;
  dynamic subjectTimetableId;
  dynamic academicYearId;
  dynamic classId;
  dynamic sectionId;
  dynamic subjectId;
  String subject;
  String dairy;
  String remarks;
  DateTime submissionDate;
  String document;
  dynamic status;
  dynamic createUserId;
  dynamic updateUserId;
  DateTime createdOn;
  DateTime updatedOn;

  StudentDairyDetails({
    required this.id,
    required this.campusId,
    required this.teacherDetails,
    required this.subjectTimetableId,
    required this.academicYearId,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
    required this.subject,
    required this.dairy,
    required this.remarks,
    required this.submissionDate,
    required this.document,
    required this.status,
    required this.createUserId,
    required this.updateUserId,
    required this.createdOn,
    required this.updatedOn,
  });

  factory StudentDairyDetails.fromJson(Map<String, dynamic> json) =>
      StudentDairyDetails(
        id: json["id"] ?? 0,
        campusId: json["campus_id"] ?? 0,
        teacherDetails: TeacherDetails.fromJson(
            json["teacher_details"] ?? <String, dynamic>{}),
        subjectTimetableId: json["subject_timetable_id"] ?? 0,
        academicYearId: json["academic_year_id"] ?? 0,
        classId: json["class_id"] ?? 0,
        sectionId: json["section_id"] ?? 0,
        subjectId: json["subject_id"] ?? 0,
        subject: json["subject"]?.toString() ?? '',
        dairy: json["dairy"]?.toString() ?? '',
        remarks: json["remarks"]?.toString() ?? '',
        submissionDate:
            DateTime.tryParse(json["submission_date"] ?? '') ?? DateTime.now(),
        document: json["document"]?.toString() ?? '',
        status: json["status"] ?? '',
        createUserId: json["create_user_id"] ?? 0,
        updateUserId: json["update_user_id"] ?? 0,
        createdOn:
            DateTime.tryParse(json["created_on"] ?? '') ?? DateTime.now(),
        updatedOn:
            DateTime.tryParse(json["updated_on"] ?? '') ?? DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "teacher_details": teacherDetails.toJson(),
        "subject_timetable_id": subjectTimetableId,
        "academic_year_id": academicYearId,
        "class_id": classId,
        "section_id": sectionId,
        "subject_id": subjectId,
        "subject": subject,
        "dairy": dairy,
        "remarks": remarks,
        "submission_date": submissionDate.toIso8601String(),
        "document": document,
        "status": status,
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
      };
}

class TeacherDetails {
  dynamic id;
  String name;
  String profileImage;
  dynamic gender;
  String contactNumber;
  String email;

  TeacherDetails({
    required this.id,
    required this.name,
    required this.profileImage,
    required this.gender,
    required this.contactNumber,
    required this.email,
  });

  factory TeacherDetails.fromJson(Map<String, dynamic> json) => TeacherDetails(
        id: json["id"] ?? 0,
        name: json["name"]?.toString() ?? '',
        profileImage: json["profile_image"]?.toString() ?? '',
        gender: json["gender"] ?? 0,
        contactNumber: json["contact_number"]?.toString() ?? '',
        email: json["email"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "profile_image": profileImage,
        "gender": gender,
        "contact_number": contactNumber,
        "email": email,
      };
}

class StudentDetails {
  dynamic studentId;
  String admissionNumber;
  String roolNumber;
  String profilePhoto;
  String studentName;
  String gender;
  DateTime dateOfBirth;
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

  factory StudentDetails.fromJson(Map<String, dynamic> json) => StudentDetails(
        studentId: json["student_id"] ?? 0,
        admissionNumber: json["admission_number"]?.toString() ?? '',
        roolNumber: json["rool_number"]?.toString() ?? '',
        profilePhoto: json["profile_photo"]?.toString() ?? '',
        studentName: json["student_name"]?.toString() ?? '',
        gender: json["gender"]?.toString() ?? '',
        dateOfBirth:
            DateTime.tryParse(json["date_of_birth"] ?? '') ?? DateTime.now(),
        status: json["status"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "student_id": studentId,
        "admission_number": admissionNumber,
        "rool_number": roolNumber,
        "profile_photo": profilePhoto,
        "student_name": studentName,
        "gender": gender,
        "date_of_birth": dateOfBirth.toIso8601String(),
        "status": status,
      };
}
