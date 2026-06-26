import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';

class WatchListModel {
  bool? status;
  List<Data>? data;
  String? type;
  int? total;
  OtherData? otherData;
  String? message;

  WatchListModel({this.status, this.data, this.type, this.total, this.otherData, this.message});

  WatchListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    type = json['type'];
    total = json['total'];
    otherData = json['other_data'] != null ? OtherData.fromJson(json['other_data']) : null;
    message = json['message'];
  }
}

class Data {
  String? name;
  Values? values;
  String? appreciateId;
  String? image;
  String? type;
  String? cmotsCategory;
  double? y3Return;
  String? risk;
  double? expenseRatio;

  Data(
      {this.name,
      this.values,
      this.appreciateId,
      this.image,
      this.type,
      this.cmotsCategory,
      this.y3Return,
      this.risk,
      this.expenseRatio});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? '';
    values = json['values'] != null ? Values.fromJson(json['values']) : null;
    appreciateId = json['appreciate_id'] ?? '';
    image = json['image'] ?? '';
    type = json['type'] ?? '';
    cmotsCategory = json['cmots_category'] ?? '';
    y3Return = json['Y3Return'] ?? 0.0;
    risk = json['risk'] ?? '';
    expenseRatio = json['ExpenseRatio'] ?? 0.0;
  }
}

class Values {
  Values();

  Values.fromJson(Map<String, dynamic> json);
}
