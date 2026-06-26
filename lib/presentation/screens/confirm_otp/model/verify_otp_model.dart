/*
class VerifyOtpModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  VerifyOtpModel({this.message, this.status, this.type, this.errorStatus, this.data});

  VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['type'] = type;
    if (errorStatus != null) {
      data['error_status'] = errorStatus!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ErrorStatus {
  String? errorCode;

  ErrorStatus({this.errorCode});

  ErrorStatus.fromJson(Map<String, dynamic> json) {
    errorCode = json['error_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error_code'] = errorCode;
    return data;
  }
}

class Data {
  String? orderId;
  String? orderNumber;
  String? orderStatus;
  String? statusMessage;

  Data({this.orderId, this.orderNumber, this.orderStatus, this.statusMessage});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderNumber = json['order_number'];
    orderStatus = json['order_status'];
    statusMessage = json['status_message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['order_id'] = orderId;
    data['order_number'] = orderNumber;
    data['order_status'] = orderStatus;
    data['status_message'] = statusMessage;
    return data;
  }
}
*/
