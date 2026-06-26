import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class OptOutResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;

  OptOutResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
  }
}


