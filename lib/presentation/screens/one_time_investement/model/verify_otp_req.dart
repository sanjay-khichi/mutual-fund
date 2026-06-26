class VerifyOtpReq {
  String? otp;
  String? requestId;
  String? orderId;
  bool? retry;
  String? step;
  String? product;
  String? orderType;

  VerifyOtpReq();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['otp'] = otp;
    data['request_id'] = requestId;
    data['order_id'] = orderId;
    data['retry'] = retry;
    data['step'] = step;
    data['product'] = product;
    data['order_type'] = orderType;
    return data;
  }
}
