class WatchListAddRemoveModel {
  bool? status;
  String? message;
  String? type;
  Data? data;

  WatchListAddRemoveModel({this.status, this.message, this.type, this.data});

  WatchListAddRemoveModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    type = json['type'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  String? appreciateId;

  Data({this.appreciateId});

  Data.fromJson(Map<String, dynamic> json) {
    appreciateId = json['appreciate_id'];
  }
}
