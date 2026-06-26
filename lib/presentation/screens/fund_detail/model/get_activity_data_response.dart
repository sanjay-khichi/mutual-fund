import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class GetActivityDataResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  Data? data;

  GetActivityDataResponse({this.status, this.type, this.errorStatus, this.message, this.data});

  GetActivityDataResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  BasicDetails? basicDetails;

  Data({this.basicDetails});

  Data.fromJson(Map<String, dynamic> json) {
    basicDetails = json['basic_details'] != null ? BasicDetails.fromJson(json['basic_details']) : null;
  }
}

class BasicDetails {
  String? id;
  String? userId;
  dynamic amcId;
  String? schemeId;
  String? schemeName;
  String? schemeIsin;
  dynamic planType;
  dynamic mfInvestmentAccountNumber;
  String? folioNumber;
  dynamic status;

  BasicDetails(
      {this.id,
      this.userId,
      this.amcId,
      this.schemeId,
      this.schemeName,
      this.schemeIsin,
      this.planType,
      this.mfInvestmentAccountNumber,
      this.folioNumber,
      this.status});

  BasicDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    amcId = json['amc_id'];
    schemeId = json['scheme_id'];
    schemeName = json['scheme_name'];
    schemeIsin = json['scheme_isin'];
    planType = json['plan_type'];
    mfInvestmentAccountNumber = json['mf_investment_account_number'];
    folioNumber = json['folio_number'];
    status = json['status'];
  }
}
