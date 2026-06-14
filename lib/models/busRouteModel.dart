// To parse this JSON data, do
//
//     final busRouteModel = busRouteModelFromJson(jsonString);

// import 'package:meta/meta.dart';
import 'dart:convert';

BusRouteModel busRouteModelFromJson(String str) =>
    BusRouteModel.fromJson(json.decode(str));

String busRouteModelToJson(BusRouteModel data) => json.encode(data.toJson());

class BusRouteModel {
  BusRouteModel({
    required this.status,
    required this.url,
    required this.details,
  });

  String status;
  String url;
  List<Detail> details;

  factory BusRouteModel.fromJson(Map<String, dynamic> json) => BusRouteModel(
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
    required this.busRouteId,
    required this.campusId,
    required this.busId,
    required this.pointName,
    required this.lat,
    required this.lng,
    required this.shortOrder,
    required this.status,
    required this.busStatus,
    required this.studentRoutePA,
  });

  int busRouteId;
  int campusId;
  int busId;
  String pointName;
  double lat;
  double lng;
  int shortOrder;
  int status;
  BusStatus busStatus;
  dynamic studentRoutePA;

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        busRouteId: json["bus_route_id"],
        campusId: json["campus_id"],
        busId: json["bus_id"],
        pointName: json["point_name"],
        lat: json["lat"].toDouble(),
        lng: json["lng"].toDouble(),
        shortOrder: json["short_order"],
        status: json["status"],
        busStatus: BusStatus.fromJson(json["bus_status"]),
        studentRoutePA: json["student_route_p_a"],
      );

  Map<String, dynamic> toJson() => {
        "bus_route_id": busRouteId,
        "campus_id": campusId,
        "bus_id": busId,
        "point_name": pointName,
        "lat": lat,
        "lng": lng,
        "short_order": shortOrder,
        "status": status,
        "bus_status": busStatus.toJson(),
        "student_route_p_a": studentRoutePA,
      };
}

class BusStatus {
  BusStatus({
    required this.busStatusId,
    required this.busReachedTime,
    required this.busLeftTime,
    required this.uniqueKey,
    required this.statusDirection,
    required this.createdOn,
    required this.updatedOn,
    required this.status,
  });

  int busStatusId;
  dynamic busReachedTime;
  dynamic busLeftTime;
  String uniqueKey;
  int statusDirection;
  DateTime createdOn;
  DateTime updatedOn;
  int status;

  factory BusStatus.fromJson(Map<String, dynamic> json) => BusStatus(
        busStatusId: json["bus_status_id"],
        busReachedTime: json["bus_reached_time"],
        busLeftTime: json["bus_left_time"],
        uniqueKey: json["unique_key"],
        statusDirection: json["status_direction"],
        createdOn: DateTime.parse(json["created_on"]),
        updatedOn: DateTime.parse(json["updated_on"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "bus_status_id": busStatusId,
        "bus_reached_time": busReachedTime,
        "bus_left_time": busLeftTime,
        "unique_key": uniqueKey,
        "status_direction": statusDirection,
        "created_on": createdOn.toIso8601String(),
        "updated_on": updatedOn.toIso8601String(),
        "status": status,
      };
}
