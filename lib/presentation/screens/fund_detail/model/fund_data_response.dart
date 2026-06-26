import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class FundDataResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  FundDataResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  FundDataResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

}



class Data {
  String? risk;
  String? cmotsCategory;
  String? type;
  String? image;
  String? schemeName;
  String? appreciateId;

  Data({this.risk, this.cmotsCategory, this.type, this.image, this.schemeName, this.appreciateId});

  Data.fromJson(Map<String, dynamic> json) {
    risk = json['risk'];
    cmotsCategory = json['cmots_category'];
    type = json['type'];
    image = json['image'];
    schemeName = json['scheme_name'];
    appreciateId = json['appreciate_id'];
  }


}
