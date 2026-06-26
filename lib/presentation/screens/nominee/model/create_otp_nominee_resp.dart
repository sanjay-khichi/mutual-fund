import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class CreateOtpNomineeResp {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  Data? data;

  CreateOtpNomineeResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  String? requestId;
  String? isdCode;
  String? mobileNumber;

  Data.fromJson(Map<String, dynamic> json) {
    requestId = json['request_id'];
    isdCode = json['isd_code'];
    mobileNumber = json['mobile_number'];
  }
}
