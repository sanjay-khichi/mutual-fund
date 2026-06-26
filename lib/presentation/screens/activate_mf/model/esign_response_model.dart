import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class ESignUrlModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  ESignUrlModel({this.message, this.status, this.type, this.errorStatus, this.data});

  ESignUrlModel.fromJson(Map<String, dynamic> json) {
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
  String? esignId;

  Data({this.kycRequest, this.redirectUrl, this.status, this.esignId});

  Data.fromJson(Map<String, dynamic> json) {
    kycRequest = json['kyc_request'];
    redirectUrl = json['redirect_url'];
    status = json['status'];
    esignId = json['esign_id'];
  }
}
