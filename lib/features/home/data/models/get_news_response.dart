// To parse this JSON data, do
//
//     final newsResponse = newsResponseFromJson(jsonString);

import 'dart:convert';

NewsResponse newsResponseFromJson(String str) => NewsResponse.fromJson(json.decode(str));

String newsResponseToJson(NewsResponse data) => json.encode(data.toJson());

class NewsResponse {
  Map<String, StatusData> statuses;

  NewsResponse({required this.statuses});

  factory NewsResponse.fromJson(Map<String, dynamic> json) => NewsResponse(
    statuses: Map.from(json["statuses"]).map((k, v) => MapEntry<String, StatusData>(k, StatusData.fromJson(v))),
  );

  Map<String, dynamic> toJson() => {
    "statuses": Map.from(statuses).map((k, v) => MapEntry<String, dynamic>(k, v.toJson())),
  };
}

class StatusData {
  String status;

  StatusData({required this.status});

  factory StatusData.fromJson(Map<String, dynamic> json) => StatusData(status: json["status"]);

  Map<String, dynamic> toJson() => {"status": status};
}
