class PaymentStatusCallBackModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  PaymentStatusCallBackModel(
      {message, status, type, errorStatus, data});

  PaymentStatusCallBackModel.fromJson(Map<String, dynamic> json) {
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
  String? orderNumber;
  String? orderId;
  String? schemeName;
  String? schemeId;
  AmountObject? amountObject;
  String? createdAt;
  String? mfId;
  String? orderStatus;
  String? statusDescription;
  String? statusMessage;
  String? transactionErrorType;

  Data(
      {orderNumber,
        orderId,
        schemeName,
        schemeId,
        amountObject,
        createdAt,
        mfId,
        orderStatus,
        statusDescription,
        statusMessage,
        transactionErrorType});

  Data.fromJson(Map<String, dynamic> json) {
    orderNumber = json['order_number'];
    orderId = json['order_id'];
    schemeName = json['scheme_name'];
    schemeId = json['scheme_id'];
    amountObject = json['amount_object'] != null
        ?  AmountObject.fromJson(json['amount_object'])
        : null;
    createdAt = json['created_at'];
    mfId = json['mf_id'];
    orderStatus = json['order_status'];
    statusDescription = json['status_description'];
    statusMessage = json['status_message'];
    transactionErrorType = json['transaction_error_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['order_number'] = orderNumber;
    data['order_id'] = orderId;
    data['scheme_name'] = schemeName;
    data['scheme_id'] = schemeId;
    if (amountObject != null) {
      data['amount_object'] = amountObject!.toJson();
    }
    data['created_at'] = createdAt;
    data['mf_id'] = mfId;
    data['order_status'] = orderStatus;
    data['status_description'] = statusDescription;
    data['status_message'] = statusMessage;
    data['transaction_error_type'] = transactionErrorType;
    return data;
  }
}

class AmountObject {
  String? amount;
  String? currency;

  AmountObject({amount, currency});

  AmountObject.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    currency = json['currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['amount'] = amount;
    data['currency'] = currency;
    return data;
  }
}
