class CountryListModel {
  List<Data>? data;
  String? type;
  bool? status;

  CountryListModel({this.data, this.type, this.status});

  CountryListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    type = json['type'];
    status = json['status'];
  }
}

class Data {
  dynamic ansiId;
  String? createdAt;
  String? id;
  String? name;
  bool? status;
  String? updatedAt;
  String? yesBankId;

  Data({this.ansiId, this.createdAt, this.id, this.name, this.status, this.updatedAt, this.yesBankId});

  Data.fromJson(Map<String, dynamic> json) {
    ansiId = json['ansi_id'];
    createdAt = json['created_at'];
    id = json['id'];
    name = json['name'];
    status = json['status'];
    updatedAt = json['updated_at'];
    yesBankId = json['yes_bank_id'];
  }
}
