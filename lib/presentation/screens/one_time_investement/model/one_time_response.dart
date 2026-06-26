import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class OneTimeResponseModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  DataOneTime? data;

  OneTimeResponseModel({this.message, this.status, this.type, this.errorStatus, this.data});

  OneTimeResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? DataOneTime.fromJson(json['data']) : null;
  }
}



class DataOneTime {
  String? isdCode;
  String? mobileNumber;
  String? requestId;
  String? orderId;

  DataOneTime({this.isdCode, this.mobileNumber, this.requestId, this.orderId});

  DataOneTime.fromJson(Map<String, dynamic> json) {
    isdCode = json['isd_code'];
    mobileNumber = json['mobile_number'];
    requestId = json['request_id'];
    orderId = json['order_id'];
  }
}
