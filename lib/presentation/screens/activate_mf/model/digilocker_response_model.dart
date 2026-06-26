import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class DigilockerStatusResponseModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  DigilockerStatusResponseModel({this.message, this.status, this.type, this.errorStatus, this.data});

  DigilockerStatusResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  String? id;
  String? status;
  dynamic reason;
  String? kycRequestId;

  Data({this.id, this.status, this.reason, this.kycRequestId});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    reason = json['reason'];
    kycRequestId = json['kyc_request_id'];
  }
}
