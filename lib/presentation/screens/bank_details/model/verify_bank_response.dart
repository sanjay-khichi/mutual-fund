import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class VerifyBankResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  Data? data;

  VerifyBankResponse(
      {this.status, this.type, this.errorStatus, this.message, this.data});

  VerifyBankResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null
        ?  ErrorStatus.fromJson(json['error_status'])
        : null;
    message = json['message'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

}


class Data {
  String? accountNumber;
  String? bankName;
  String? bankLogo;

  Data({this.accountNumber, this.bankName, this.bankLogo});

  Data.fromJson(Map<String, dynamic> json) {
    accountNumber = json['account_number'];
    bankName = json['bank_name'];
    bankLogo = json['bank_logo'];
  }

}
