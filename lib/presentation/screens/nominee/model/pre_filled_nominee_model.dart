import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class PrefilledNominee {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  PreFilledData? data;

  PrefilledNominee({this.message, this.status, this.type, this.errorStatus, this.data});

  PrefilledNominee.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? PreFilledData.fromJson(json['data']) : null;
  }
}



class PreFilledData {
  NomineeDetailsPreFilled? nomineeDetails;

  PreFilledData.fromJson(Map<String, dynamic> json) {
    nomineeDetails =
        json['nominee_details'] != null ? NomineeDetailsPreFilled.fromJson(json['nominee_details']) : null;
  }
}

class NomineeDetailsPreFilled {
  bool? skipNominee;
  String? nomineeName;
  String? nomineeDob;
  Relation? relation;

  NomineeDetailsPreFilled.fromJson(Map<String, dynamic> json) {
    skipNominee = json['skip_nominee'];
    nomineeName = json['nominee_name'];
    nomineeDob = json['nominee_dob'];
    relation = json['relation'] != null ? Relation.fromJson(json['relation']) : null;
  }
}

class Relation {
  String? relationId;
  String? relationText;

  Relation.fromJson(Map<String, dynamic> json) {
    relationId = json['relation_id'];
    relationText = json['relation_text'];
  }
}
