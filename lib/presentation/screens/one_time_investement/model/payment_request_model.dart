class PaymentRequestModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  PaymentRequestModel(
      {message, status, type, errorStatus, data});

  PaymentRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null
        ?  ErrorStatus.fromJson(json['error_status'])
        : null;
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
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

  ErrorStatus({errorCode});

  ErrorStatus.fromJson(Map<String, dynamic> json) {
    errorCode = json['error_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['error_code'] = errorCode;
    return data;
  }
}

class Data {
  String? orderId;
  String? tokenUrl;
  String? paymentId;

  Data({orderId, tokenUrl,paymentId});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    tokenUrl = json['token_url'];
    paymentId = json['payment_id'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['order_id'] = orderId;
    data['token_url'] = tokenUrl;
    data['payment_id'] = paymentId;
    return data;
  }
}
