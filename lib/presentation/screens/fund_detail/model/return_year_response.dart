import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class ReturnYearModelResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  List<DataYearList>? data;

  ReturnYearModelResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  ReturnYearModelResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    if (json['data'] != null) {
      data = <DataYearList>[];
      json['data'].forEach((v) {
        data!.add(DataYearList.fromJson(v));
      });
    }
  }
}



class DataYearList {
  String? displayText;
  String? id;

  DataYearList.fromJson(Map<String, dynamic> json) {
    displayText = json['display_text'];
    id = json['id'];
  }
}
