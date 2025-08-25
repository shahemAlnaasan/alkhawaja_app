// To parse this JSON data, do
//
//     final infoResponse = infoResponseFromJson(jsonString);

import 'dart:convert';

InfoResponse infoResponseFromJson(String str) => InfoResponse.fromJson(json.decode(str));

String infoResponseToJson(InfoResponse data) => json.encode(data.toJson());

class InfoResponse {
  String address;
  String phone;
  String website;

  InfoResponse({required this.address, required this.phone, required this.website});

  factory InfoResponse.fromJson(Map<String, dynamic> json) =>
      InfoResponse(address: json["address"], phone: json["phone"], website: json["website"]);

  Map<String, dynamic> toJson() => {"address": address, "phone": phone, "website": website};
}
