class OneTimeReqModel {
  String? product;
  String? transactionType;
  String? orderType;
  String? schemeId;
  int? amount;
  String? mfId;
  double? nav;
  String? navDate;
  bool? retry;
  String? step;
  String? paymentType;

  OneTimeReqModel(
      {this.product,
      this.transactionType,
      this.orderType,
      this.schemeId,
      this.amount,
      this.mfId,
      this.nav,
      this.navDate,
      this.retry,
      this.step,
      this.paymentType});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['product'] = product;
    data['transaction_type'] = transactionType;
    data['order_type'] = orderType;
    data['scheme_id'] = schemeId;
    data['amount'] = amount;
    data['mf_id'] = mfId;
    data['nav'] = nav;
    data['nav_date'] = navDate;
    data['retry'] = retry;
    data['step'] = step;
    data['payment_type'] = paymentType;
    return data;
  }
}
