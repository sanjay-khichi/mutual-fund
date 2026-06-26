import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class DigiLockerUrlModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  DigiLockerUrlModel({this.message, this.status, this.type, this.errorStatus, this.data});

  DigiLockerUrlModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  String? kycRequest;
  String? redirectUrl;
  String? status;
  dynamic reason;
  String? expiresAt;
  String? id;

  Data({this.kycRequest, this.redirectUrl, this.status, this.reason, this.expiresAt, this.id});

  Data.fromJson(Map<String, dynamic> json) {
    kycRequest = json['kyc_request'];
    redirectUrl = json['redirect_url'];
    status = json['status'];
    reason = json['reason'];
    expiresAt = json['expires_at'];
    id = json['id'];
  }
}
