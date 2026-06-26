import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class NewsDetailResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  List<Data>? data;

  NewsDetailResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  NewsDetailResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }
}



class Data {
  Heading? heading;
  Heading? description;
  Heading? url;

  Data({this.heading, this.description, this.url});

  Data.fromJson(Map<String, dynamic> json) {
    heading = json['heading'] != null ? Heading.fromJson(json['heading']) : null;
    description = json['description'] != null ? Heading.fromJson(json['description']) : null;
    url = json['url'] != null ? Heading.fromJson(json['url']) : null;
  }
}

class Heading {
  String? unit;
  String? value;

  Heading({this.unit, this.value});

  Heading.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
