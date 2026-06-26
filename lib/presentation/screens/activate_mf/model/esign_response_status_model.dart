import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class ESignStatusResponseModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  ESignStatusResponseModel({this.message, this.status, this.type, this.errorStatus, this.data});

  ESignStatusResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  String? esignId;
  String? status;
  String? kycRequestId;

  Data({this.esignId, this.status, this.kycRequestId});

  Data.fromJson(Map<String, dynamic> json) {
    esignId = json['esign_id'];
    status = json['status'];
    kycRequestId = json['kyc_request_id'];
  }
}
