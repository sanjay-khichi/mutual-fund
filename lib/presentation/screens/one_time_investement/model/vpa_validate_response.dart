import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class VpaValidateResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  VpaValidateResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  VpaValidateResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }


}



class Data {
  String? validationStatus;
  String? message;

  Data({this.validationStatus, this.message});

  Data.fromJson(Map<String, dynamic> json) {
    validationStatus = json['validation_status'];
    message = json['message'];
  }


}
