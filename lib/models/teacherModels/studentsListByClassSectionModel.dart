// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

StudentListModel welcomeFromJson(String str) => StudentListModel.fromJson(json.decode(str));

String welcomeToJson(StudentListModel data) => json.encode(data.toJson());

class StudentListModel {
  String status;
  String url;
  List<StudenListDetails> details;

  StudentListModel({
    required this.status,
    required this.url,
    required this.details,
  });

  factory StudentListModel.fromJson(Map<String, dynamic> json) => StudentListModel(
        status: json["status"],
        url: json["url"],
        details: List<StudenListDetails>.from(json["details"].map((x) => StudenListDetails.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "url": url,
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
      };
}

class StudenListDetails {
  int studentId;
  int campusId;
  int userId;
  String admissionNumber;
  String roolNumber;
  String profilePhoto;
  String studentName;
  String gender;
  DateTime dateOfBirth;
  String phoneNumber;
  dynamic bloodGroup;
  AcademicYear studentClass;
  StudentSection studentSection;
  AcademicYear academicYear;
  int hostalIsRequired;
  int busTransportRequired;
  int status;
  DateTime createdOn;
  DateTime updatedOn;
  int createUserId;
  int updateUserId;
  int amount;
  ParentDetails parentDetails;
  int studentAttendanceBus;
  dynamic studentHasBuses;

  StudenListDetails({
    required this.studentId,
    required this.campusId,
    required this.userId,
    required this.admissionNumber,
    required this.roolNumber,
    required this.profilePhoto,
    required this.studentName,
    required this.gender,
    required this.dateOfBirth,
    required this.phoneNumber,
    required this.bloodGroup,
    required this.studentClass,
    required this.studentSection,
    required this.academicYear,
    required this.hostalIsRequired,
    required this.busTransportRequired,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
    required this.amount,
    required this.parentDetails,
    required this.studentAttendanceBus,
    required this.studentHasBuses,
  });

  factory StudenListDetails.fromJson(Map<String, dynamic> json) => StudenListDetails(
        studentId: json["student_id"],
        campusId: json["campus_id"],
        userId: json["user_id"],
        admissionNumber: json["admission_number"],
        roolNumber: json["rool_number"],
        profilePhoto: json["profile_photo"],
        studentName: json["student_name"],
        gender: json["gender"],
        dateOfBirth: DateTime.parse(json["date_of_birth"]),
        phoneNumber: json["phone_number"],
        bloodGroup: json["blood_group"],
        studentClass: AcademicYear.fromJson(json["student_class"]),
        studentSection: StudentSection.fromJson(json["student_section"]),
        academicYear: AcademicYear.fromJson(json["academic_year"]),
        hostalIsRequired: json["hostal_is_required"],
        busTransportRequired: json["bus_transport_required"],
        status: json["status"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
        amount: json["amount"],
        parentDetails: ParentDetails.fromJson(json["parentDetails"]),
        studentAttendanceBus: json["student_attendance_bus"],
        studentHasBuses: json["studentHasBuses"],
      );

  Map<String, dynamic> toJson() => {
        "student_id": studentId,
        "campus_id": campusId,
        "user_id": userId,
        "admission_number": admissionNumber,
        "rool_number": roolNumber,
        "profile_photo": profilePhoto,
        "student_name": studentName,
        "gender": gender,
        "date_of_birth":
            "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
        "phone_number": phoneNumber,
        "blood_group": bloodGroup,
        "student_class": studentClass.toJson(),
        "student_section": studentSection.toJson(),
        "academic_year": academicYear.toJson(),
        "hostal_is_required": hostalIsRequired,
        "bus_transport_required": busTransportRequired,
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
        "amount": amount,
        "parentDetails": parentDetails.toJson(),
        "student_attendance_bus": studentAttendanceBus,
        "studentHasBuses": studentHasBuses,
      };
}

class AcademicYear {
  int id;
  int campusId;
  Title title;
  DateTime? yearFrom;
  DateTime? yearTo;
  int status;
  DateTime createdOn;
  DateTime updatedOn;
  int createUserId;
  int updateUserId;

  AcademicYear({
    required this.id,
    required this.campusId,
    required this.title,
    this.yearFrom,
    this.yearTo,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
  });

  factory AcademicYear.fromJson(Map<String, dynamic> json) => AcademicYear(
        id: json["id"],
        campusId: json["campus_id"],
        title: titleValues.map[json["title"]]!,
        yearFrom: json["year_from"] == null ? null : DateTime.parse(json["year_from"]),
        yearTo: json["year_to"] == null ? null : DateTime.parse(json["year_to"]),
        status: json["status"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "title": titleValues.reverse[title],
        "year_from":
            "${yearFrom!.year.toString().padLeft(4, '0')}-${yearFrom!.month.toString().padLeft(2, '0')}-${yearFrom!.day.toString().padLeft(2, '0')}",
        "year_to": "${yearTo!.year.toString().padLeft(4, '0')}-${yearTo!.month.toString().padLeft(2, '0')}-${yearTo!.day.toString().padLeft(2, '0')}",
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
      };
}

enum Title { CLASS_1, THE_20232024 }

final titleValues = EnumValues({"class 1": Title.CLASS_1, "2023 - 2024": Title.THE_20232024});

class BloodGroupClass {
  int id;
  String title;
  String bloodGroup;

  BloodGroupClass({
    required this.id,
    required this.title,
    required this.bloodGroup,
  });

  factory BloodGroupClass.fromJson(Map<String, dynamic> json) => BloodGroupClass(
        id: json["id"],
        title: json["title"],
        bloodGroup: json["blood_group"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "blood_group": bloodGroup,
      };
}

class ParentDetails {
  int id;
  int userId;
  String nameOfTheFather;
  String nameOfTheMother;
  String currentAddress;
  String permanentAddress;
  String contactNumber;
  String? fatherEducationQualification;
  String? motherEducationQualification;
  String? fatherAadhaarNumber;
  String? motherAadhaarNumber;
  String fatherOccupation;
  String motherOccupation;
  int status;
  DateTime createdOn;
  DateTime updatedOn;
  int createUserId;
  int updateUserId;

  ParentDetails({
    required this.id,
    required this.userId,
    required this.nameOfTheFather,
    required this.nameOfTheMother,
    required this.currentAddress,
    required this.permanentAddress,
    required this.contactNumber,
    this.fatherEducationQualification,
    this.motherEducationQualification,
    this.fatherAadhaarNumber,
    this.motherAadhaarNumber,
    required this.fatherOccupation,
    required this.motherOccupation,
    required this.status,
    required this.createdOn,
    required this.updatedOn,
    required this.createUserId,
    required this.updateUserId,
  });

  factory ParentDetails.fromJson(Map<String, dynamic> json) => ParentDetails(
        id: json["id"],
        userId: json["user_id"],
        nameOfTheFather: json["name_of_the_father"],
        nameOfTheMother: json["name_of_the_mother"],
        currentAddress: json["current_address"],
        permanentAddress: json["permanent_address"],
        contactNumber: json["contact_number"],
        fatherEducationQualification: json["father_education_qualification"],
        motherEducationQualification: json["mother_education_qualification"],
        fatherAadhaarNumber: json["father_aadhaar_number"],
        motherAadhaarNumber: json["mother_aadhaar_number"],
        fatherOccupation: json["father_occupation"],
        motherOccupation: json["mother_occupation"],
        status: json["status"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
        createUserId: json["create_user_id"],
        updateUserId: json["update_user_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "name_of_the_father": nameOfTheFather,
        "name_of_the_mother": nameOfTheMother,
        "current_address": currentAddress,
        "permanent_address": permanentAddress,
        "contact_number": contactNumber,
        "father_education_qualification": fatherEducationQualification,
        "mother_education_qualification": motherEducationQualification,
        "father_aadhaar_number": fatherAadhaarNumber,
        "mother_aadhaar_number": motherAadhaarNumber,
        "father_occupation": fatherOccupation,
        "mother_occupation": motherOccupation,
        "status": status,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "create_user_id": createUserId,
        "update_user_id": updateUserId,
      };
}

class StudentHasBusesClass {
  int id;
  int campusId;
  int studentId;
  int busId;
  int busRouteId;
  int status;

  StudentHasBusesClass({
    required this.id,
    required this.campusId,
    required this.studentId,
    required this.busId,
    required this.busRouteId,
    required this.status,
  });

  factory StudentHasBusesClass.fromJson(Map<String, dynamic> json) => StudentHasBusesClass(
        id: json["id"],
        campusId: json["campus_id"],
        studentId: json["student_id"],
        busId: json["bus_id"],
        busRouteId: json["bus_route_id"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "student_id": studentId,
        "bus_id": busId,
        "bus_route_id": busRouteId,
        "status": status,
      };
}

class StudentSection {
  int id;
  int campusId;
  int studentClassId;
  String sectionName;

  StudentSection({
    required this.id,
    required this.campusId,
    required this.studentClassId,
    required this.sectionName,
  });

  factory StudentSection.fromJson(Map<String, dynamic> json) => StudentSection(
        id: json["id"],
        campusId: json["campus_id"],
        studentClassId: json["student_class_id"],
        sectionName: json["section_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "campus_id": campusId,
        "student_class_id": studentClassId,
        "section_name": sectionName,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
