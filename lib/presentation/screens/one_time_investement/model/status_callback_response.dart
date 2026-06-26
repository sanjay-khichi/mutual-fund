import '../../../common/common_error_status_model.dart';

class StatusCallBackResponse {
  dynamic? message;
  bool? status;
  dynamic? type;
  ErrorStatus? errorStatus;
  Data? data;

  StatusCallBackResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  StatusCallBackResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }


}



class Data {
  dynamic? orderNumber;
  dynamic? orderId;
  dynamic? schemeName;
  dynamic? schemeId;
  AmountObject? amountObject;
  dynamic? createdAt;
  dynamic? mfId;
  dynamic? orderStatus;
  dynamic? statusDescription;
  dynamic? statusMessage;

  Data(
      {this.orderNumber,
      this.orderId,
      this.schemeName,
      this.schemeId,
      this.amountObject,
      this.createdAt,
      this.mfId,
      this.orderStatus,
      this.statusDescription,
      this.statusMessage});

  Data.fromJson(Map<String, dynamic> json) {
    orderNumber = json['order_number'];
    orderId = json['order_id'];
    schemeName = json['scheme_name'];
    schemeId = json['scheme_id'];
    amountObject = json['amount_object'] != null ? AmountObject.fromJson(json['amount_object']) : null;
    createdAt = json['created_at'];
    mfId = json['mf_id'];
    orderStatus = json['order_status'];
    statusDescription = json['status_description'];
    statusMessage = json['status_message'];
  }


}

class AmountObject {
  dynamic? amount;
  dynamic? currency;

  AmountObject({this.amount, this.currency});

  AmountObject.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    currency = json['currency'];
  }


}
