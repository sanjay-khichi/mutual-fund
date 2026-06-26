class WithDrawOtpResponseModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  DataOneTime? data;

  WithDrawOtpResponseModel(
      {this.message, this.status, this.type, this.errorStatus, this.data});

  WithDrawOtpResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null
        ? new ErrorStatus.fromJson(json['error_status'])
        : null;
    data = json['data'] != null ? new DataOneTime.fromJson(json['data']) : null;
  }
}

class ErrorStatus {
  String? errorCode;

  ErrorStatus({this.errorCode});

  ErrorStatus.fromJson(Map<String, dynamic> json) {
    errorCode = json['error_code'];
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
