class OrderDetailResponse {
  Data? data;
  String? type;
  bool? status;
  String? message;

  OrderDetailResponse({this.data, this.type, this.status, this.message});

  OrderDetailResponse.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    type = json['type'];
    status = json['status'];
    message = json['message'];
  }
}

class Data {
  Order? order;

  Data({this.order});

  Data.fromJson(Map<String, dynamic> json) {
    order = json['order'] != null ? Order.fromJson(json['order']) : null;
  }
}

class Order {
  dynamic orderId;
  String? orderNumber;
  AmountObject? amountObject;
  AmountObject? navObject;
  String? navDate;
  String? units;
  String? folioNumber;
  String? paymentType;
  String? schemeName;
  String? schemeId;
  String? schemeIsin;
  String? schemeImage;
  String? product;
  String? orderType;
  String? mfId;
  String? transactionType;
  StatusDetails? statusDetails;
  String? orderStatus;
  String? statusMessage;
  String? createdAt;
  String? modifiedAt;
  List<OrderHistory>? orderHistory;

  Order(
      {this.orderId,
      this.orderNumber,
      this.amountObject,
      this.navObject,
      this.navDate,
      this.units,
      this.folioNumber,
      this.paymentType,
      this.schemeName,
      this.schemeId,
      this.schemeIsin,
      this.schemeImage,
      this.product,
      this.orderType,
      this.mfId,
      this.transactionType,
      this.statusDetails,
      this.orderStatus,
      this.statusMessage,
      this.createdAt,
      this.modifiedAt,
      this.orderHistory});

  Order.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderNumber = json['order_number'];
    amountObject = json['amount_object'] != null ? AmountObject.fromJson(json['amount_object']) : null;
    navObject = json['nav_object'] != null ? AmountObject.fromJson(json['nav_object']) : null;
    navDate = json['nav_date'];
    units = json['units'];
    folioNumber = json['folio_number'];
    paymentType = json['payment_type'];
    schemeName = json['scheme_name'];
    schemeId = json['scheme_id'];
    schemeIsin = json['scheme_isin'];
    schemeImage = json['scheme_image'];
    product = json['product'];
    orderType = json['order_type'];
    mfId = json['mf_id'];
    transactionType = json['transaction_type'];
    statusDetails = json['status_details'] != null ? StatusDetails.fromJson(json['status_details']) : null;
    orderStatus = json['order_status'];
    statusMessage = json['status_message'];
    createdAt = json['created_at'];
    modifiedAt = json['modified_at'];
    if (json['order_history'] != null) {
      orderHistory = <OrderHistory>[];
      json['order_history'].forEach((v) {
        orderHistory!.add(OrderHistory.fromJson(v));
      });
    }
  }
}

class AmountObject {
  String? currency;
  String? amount;

  AmountObject({this.currency, this.amount});

  AmountObject.fromJson(Map<String, dynamic> json) {
    currency = json['currency'];
    amount = json['amount'];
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

class OrderHistory {
  String? description;

  // String? masterStatusId;
  String? displayText;
  String? statusMessage;
  int? statusOrder;
  String? systemText;
  String? type;
  bool? stageCompleted;
  String? timestamp;
  String? systemStatus;

  OrderHistory(
      {this.description,
      // this.masterStatusId,
      this.displayText,
      this.statusMessage,
      this.statusOrder,
      this.systemText,
      this.type,
      this.stageCompleted,
      this.systemStatus,
      this.timestamp});

  OrderHistory.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    // masterStatusId = json['master_status_id'];
    displayText = json['display_text'];
    statusMessage = json['status_message'];
    statusOrder = json['status_order'];
    systemText = json['system_text'];
    type = json['type'];
    stageCompleted = json['stage_completed'];
    timestamp = json['timestamp'];
    systemStatus = json['system_status'];
  }
}
