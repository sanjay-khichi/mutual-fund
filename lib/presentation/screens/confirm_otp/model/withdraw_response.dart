// class WithdrawDetailModel {
//   String? message;
//   bool? status;
//   String? type;
//   ErrorStatus? errorStatus;
//   WithdrawData? data;
//
//   WithdrawDetailModel({this.message, this.status, this.type, this.errorStatus, this.data});
//
//   WithdrawDetailModel.fromJson(Map<String, dynamic> json) {
//     message = json['message'];
//     status = json['status'];
//     type = json['type'];
//     errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
//     data = json['data'] != null ? WithdrawData.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['message'] = this.message;
//     data['status'] = this.status;
//     data['type'] = this.type;
//     if (this.errorStatus != null) {
//       data['error_status'] = this.errorStatus!.toJson();
//     }
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class ErrorStatus {
//   String? errorCode;
//
//   ErrorStatus({this.errorCode});
//
//   ErrorStatus.fromJson(Map<String, dynamic> json) {
//     errorCode = json['error_code'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['error_code'] = this.errorCode;
//     return data;
//   }
// }
//
// class WithdrawData {
//   String? orderId;
//   String? orderNumber;
//   String? schemeName;
//   AmountObject? amountObject;
//   String? requestedUnits;
//   bool? useQuantity;
//   String? schemeId;
//   String? createdAt;
//   String? orderStatus;
//   String? statusMessage;
//
//   WithdrawData(
//       {this.orderId,
//       this.orderNumber,
//       this.schemeName,
//       this.amountObject,
//       this.requestedUnits,
//       this.useQuantity,
//       this.schemeId,
//       this.createdAt,
//       this.orderStatus,
//       this.statusMessage});
//
//   WithdrawData.fromJson(Map<String, dynamic> json) {
//     orderId = json['order_id'];
//     orderNumber = json['order_number'];
//     schemeName = json['scheme_name'];
//     amountObject = json['amount_object'] != null ? AmountObject.fromJson(json['amount_object']) : null;
//     requestedUnits = json['requested_units'];
//     useQuantity = json['use_quantity'];
//     schemeId = json['scheme_id'];
//     createdAt = json['created_at'];
//     orderStatus = json['order_status'];
//     statusMessage = json['status_message'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['order_id'] = this.orderId;
//     data['order_number'] = this.orderNumber;
//     data['scheme_name'] = this.schemeName;
//     if (this.amountObject != null) {
//       data['amount_object'] = this.amountObject!.toJson();
//     }
//     data['requested_units'] = this.requestedUnits;
//     data['use_quantity'] = this.useQuantity;
//     data['scheme_id'] = this.schemeId;
//     data['created_at'] = this.createdAt;
//     data['order_status'] = this.orderStatus;
//     data['status_message'] = this.statusMessage;
//     return data;
//   }
// }
//
// class AmountObject {
//   String? amount;
//   String? currency;
//
//   AmountObject({this.amount, this.currency});
//
//   AmountObject.fromJson(Map<String, dynamic> json) {
//     amount = json['amount'];
//     currency = json['currency'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['amount'] = this.amount;
//     data['currency'] = this.currency;
//     return data;
//   }
// }
