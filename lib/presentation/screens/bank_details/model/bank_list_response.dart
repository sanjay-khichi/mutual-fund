import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class BankListResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  Data? data;

  BankListResponse(
      {this.status, this.type, this.errorStatus, this.message, this.data});

  BankListResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

}


class Data {
  List<BankDetails>? bankDetails;

  Data({this.bankDetails});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['bank_details'] != null) {
      bankDetails = <BankDetails>[];
      json['bank_details'].forEach((v) {
        bankDetails!.add( BankDetails.fromJson(v));
      });
    }
  }

}

class BankDetails {
  String? id;
  String? bankName;
  String? accountNumber;
  String? accountHolderName;
  String? ifscCode;
  String? branchDetails;
  String? bankLogo;
  num? fpOldId;

  BankDetails(
      {this.id,
        this.bankName,
        this.accountNumber,
        this.accountHolderName,
        this.ifscCode,
        this.branchDetails,
        this.bankLogo,
        this.fpOldId
      });

  BankDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bankName = json['bank_name'];
    accountNumber = json['account_number'];
    accountHolderName = json['account_holder_name'];
    ifscCode = json['ifsc_code'];
    branchDetails = json['branch_details'];
    bankLogo = json['bank_logo'];
    fpOldId = json['fp_old_id'];
  }

}
