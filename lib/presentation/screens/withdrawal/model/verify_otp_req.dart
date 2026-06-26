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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['otp'] = this.otp;
    data['request_id'] = this.requestId;
    data['order_id'] = this.orderId;
    data['retry'] = this.retry;
    data['step'] = this.step;
    data['product'] = this.product;
    data['order_type'] = this.orderType;
    return data;
  }
}
