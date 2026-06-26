class OrderFilterResponse {
  List<Data>? data;
  String? type;
  bool? status;
  String? message;

  OrderFilterResponse({this.data, this.type, this.status, this.message});

  OrderFilterResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    type = json['type'];
    status = json['status'];
    message = json['message'];
  }
}

class Data {
  String? displayText;
  String? id;
  List<String>? messageCategorization;
  int? sortKey;
  String? statusMessage;
  int? statusOrder;
  String? systemText;
  String? type;

  Data(
      {this.displayText,
      this.id,
      this.messageCategorization,
      this.sortKey,
      this.statusMessage,
      this.statusOrder,
      this.systemText,
      this.type});

  Data.fromJson(Map<String, dynamic> json) {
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
