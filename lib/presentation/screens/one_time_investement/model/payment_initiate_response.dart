import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class PaymentInitiateResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  PaymentInitiateResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  PaymentInitiateResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }


}



class Data {
  String? orderId;
  String? txnId;
  String? intent;

  Data({this.orderId, this.txnId, this.intent});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    txnId = json['txn_id'];
    intent = json['intent'];
  }


}
