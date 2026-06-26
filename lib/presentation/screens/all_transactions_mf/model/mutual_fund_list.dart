import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class MyMutualFundResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  Data? data;

  MyMutualFundResponse({this.status, this.type, this.errorStatus, this.message, this.data});

  MyMutualFundResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  int? totalCount;
  List<MutualFundList>? mutualFundList;

  Data({this.totalCount, this.mutualFundList});

  Data.fromJson(Map<String, dynamic> json) {
    totalCount = json['total_count'];
    if (json['mutual_fund_list'] != null) {
      mutualFundList = <MutualFundList>[];
      json['mutual_fund_list'].forEach((v) {
        mutualFundList!.add(MutualFundList.fromJson(v));
      });
    }
  }
}

class MutualFundList {
  String? id;
  String? schemeName;
  String? schemeId;
  String? schemeIsin;
  String? absoluteReturn;
  int? currentValue;

  MutualFundList(
      {this.id, this.schemeName, this.schemeId, this.schemeIsin, this.absoluteReturn, this.currentValue});

  MutualFundList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    schemeName = json['scheme_name'];
    schemeId = json['scheme_id'];
    schemeIsin = json['scheme_isin'];
    absoluteReturn = json['absolute_return'];
    currentValue = json['current_value'];
  }
}
