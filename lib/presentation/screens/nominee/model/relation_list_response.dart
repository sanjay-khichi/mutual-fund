class NomineeListModel {
  List<RelationshipList>? data;
  String? type;
  bool? status;

  NomineeListModel({this.data, this.type, this.status});

  NomineeListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <RelationshipList>[];
      json['data'].forEach((v) {
        data!.add(RelationshipList.fromJson(v));
      });
    }
    type = json['type'];
    status = json['status'];
  }
}

class RelationshipList {
  String? createdAt;
  bool? defaultList;
  String? id;
  String? name;
  int? sortingOrder;
  bool? status;
  String? systemText;
  String? updatedAt;
  String? yesBankId;
  bool? isDisabled;

  RelationshipList.fromJson(Map<String, dynamic> json) {
    createdAt = json['created_at'];
    defaultList = json['default_list'];
    id = json['id'];
    name = json['name'];
    sortingOrder = json['sorting_order'];
    status = json['status'];
    systemText = json['system_text'];
    updatedAt = json['updated_at'];
    yesBankId = json['yes_bank_id'];
  }
}
