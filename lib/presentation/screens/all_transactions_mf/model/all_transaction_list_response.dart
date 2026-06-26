import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class AllTransactionListResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  AllTransactionListResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  AllTransactionListResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  List<OrderList>? orderList;
  dynamic nextPagingKey;
  int? pageCount;
  int? totalRecords;

  Data({this.orderList, this.nextPagingKey, this.pageCount, this.totalRecords});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['order_list'] != null) {
      orderList = <OrderList>[];
      json['order_list'].forEach((v) {
        orderList!.add(OrderList.fromJson(v));
      });
    }
    nextPagingKey = json['next_paging_key'];
    pageCount = json['page_count'];
    totalRecords = json['total_records'];
  }
}

class OrderList {
  String? statusMessage;
  String? product;
  String? requestedUnits;
  AmountObject? amountObject;
  String? orderNumber;
  String? createdAt;
  Consent? consent;
  NavObject? navObject;
  String? transactionType;
  String? mfId;
  String? schemeName;
  String? orderStatus;
  String? paymentType;
  String? orderPlacedBy;
  String? schemeId;
  String? schemeIsin;
  String? modifiedAt;
  String? orderId;
  String? orderType;
  String? user;
  String? units;
  StatusDetails? statusDetails;
  int? requestedCount;
  String? allottedUnits;
  String? navDate;
  PurchasedAmountObject? purchasedAmountObject;
  String? folioNumber;
  PurchasedPriceObject? purchasedPriceObject;

  OrderList(
      {this.statusMessage,
      this.product,
      this.requestedUnits,
      this.amountObject,
      this.orderNumber,
      this.createdAt,
      this.consent,
      this.navObject,
      this.transactionType,
      this.mfId,
      this.schemeName,
      this.orderStatus,
      this.paymentType,
      this.orderPlacedBy,
      this.schemeId,
      this.schemeIsin,
      this.modifiedAt,
      this.orderId,
      this.orderType,
      this.user,
      this.statusDetails,
      this.requestedCount,
      this.allottedUnits,
      this.navDate,
      this.purchasedAmountObject,
      this.folioNumber,
      this.purchasedPriceObject,
        this.units
      });

  OrderList.fromJson(Map<String, dynamic> json) {
    statusMessage = json['status_message'];
    product = json['product'];
    requestedUnits = json['requested_units'];
    amountObject = json['amount_object'] != null ? AmountObject.fromJson(json['amount_object']) : null;
    orderNumber = json['order_number'];
    createdAt = json['created_at'];
    consent = json['consent'] != null ? Consent.fromJson(json['consent']) : null;
    navObject = json['nav_object'] != null ? NavObject.fromJson(json['nav_object']) : null;
    transactionType = json['transaction_type'];
    mfId = json['mf_id'];
    schemeName = json['scheme_name'];
    orderStatus = json['order_status'];
    paymentType = json['payment_type'];
    orderPlacedBy = json['order_placed_by'];
    schemeId = json['scheme_id'];
    schemeIsin = json['scheme_isin'];
    modifiedAt = json['modified_at'];
    orderId = json['order_id'];
    orderType = json['order_type'];
    user = json['user'];
    units = json['units'];
    statusDetails = json['status_details'] != null ? StatusDetails.fromJson(json['status_details']) : null;
    requestedCount = json['requested_count'];
    allottedUnits = json['allotted_units'];
    navDate = json['nav_date'];
    purchasedAmountObject = json['purchased_amount_object'] != null
        ? PurchasedAmountObject.fromJson(json['purchased_amount_object'])
        : null;
    folioNumber = json['folio_number'];
    purchasedPriceObject = json['purchased_price_object'] != null
        ? PurchasedPriceObject.fromJson(json['purchased_price_object'])
        : null;
  }
}

class AmountObject {
  String? amount;
  String? currency;

  AmountObject({this.amount, this.currency});

  AmountObject.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    currency = json['currency'];
  }
}

class Consent {
  String? isdCode;
  String? mobile;
  String? email;

  Consent({this.isdCode, this.mobile, this.email});

  Consent.fromJson(Map<String, dynamic> json) {
    isdCode = json['isd_code'];
    mobile = json['mobile'];
    email = json['email'];
  }
}

class NavObject {
  String? amount;
  String? nav;
  String? currency;

  NavObject({this.amount, this.currency});

  NavObject.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    currency = json['currency'];
    nav = json['nav'];
  }
}

class StatusDetails {
  String? displayText;
  String? id;
  List<String>? messageCategorization;
  int? sortKey;
  String? statusMessage;
  int? statusOrder;
  String? systemText;
  String? type;

  StatusDetails(
      {this.displayText,
      this.id,
      this.messageCategorization,
      this.sortKey,
      this.statusMessage,
      this.statusOrder,
      this.systemText,
      this.type});

  StatusDetails.fromJson(Map<String, dynamic> json) {
    displayText = json['display_text'];
    id = json['id'];
    messageCategorization = json['message_categorization'].cast<String>();
    sortKey = json['sort_key'];
    statusMessage = json['status_message'];
    statusOrder = json['status_order'];
    systemText = json['system_text'];
    type = json['type'];
  }


}

class PurchasedAmountObject {
  String? currency;
  String? purchasedAmount;

  PurchasedAmountObject({this.currency, this.purchasedAmount});

  PurchasedAmountObject.fromJson(Map<String, dynamic> json) {
    currency = json['currency'];
    purchasedAmount = json['purchased_amount'];
  }


}

class PurchasedPriceObject {
  String? currency;
  String? purchasedPrice;

  PurchasedPriceObject({this.currency, this.purchasedPrice});

  PurchasedPriceObject.fromJson(Map<String, dynamic> json) {
    currency = json['currency'];
    purchasedPrice = json['purchased_price'];
  }


}
