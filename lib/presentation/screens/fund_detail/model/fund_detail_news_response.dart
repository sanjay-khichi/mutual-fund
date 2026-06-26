import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class FundDetailNewsResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  List<NewsData>? data;

  FundDetailNewsResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  FundDetailNewsResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    if (json['data'] is List && json['data'] != null) {
      data = <NewsData>[];
      json['data'].forEach((v) {
        data!.add(NewsData.fromJson(v));
      });
    }
  }
}



class NewsData {
  Heading? heading;
  Heading? date;
  Heading? time;
  Heading? serialNumber;
  Heading? imageUrl;

  NewsData({this.heading, this.date, this.time, this.serialNumber, this.imageUrl});

  NewsData.fromJson(Map<String, dynamic> json) {
    heading = json['heading'] != null ? Heading.fromJson(json['heading']) : null;
    date = json['date'] != null ? Heading.fromJson(json['date']) : null;
    time = json['time'] != null ? Heading.fromJson(json['time']) : null;
    serialNumber = json['serial_number'] != null ? Heading.fromJson(json['serial_number']) : null;
    imageUrl = json['image_url'] != null ? Heading.fromJson(json['image_url']) : null;
  }
}

class Heading {
  dynamic unit;
  dynamic value;

  Heading({this.unit, this.value});

  Heading.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
