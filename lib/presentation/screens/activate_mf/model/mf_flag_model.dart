import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/activate_mf_model.dart';

class MFFlagModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  MFFlagModel({this.message, this.status, this.type, this.errorStatus, this.data});

  MFFlagModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  MfFlags? mfFlags;

  Data({this.mfFlags});

  Data.fromJson(Map<String, dynamic> json) {
    mfFlags = json['mf_flags'] != null ? MfFlags.fromJson(json['mf_flags']) : null;
  }
}

class MfFlags {
  List<MfComponentFlags>? mfComponentFlags;
  KycRequest? kycRequest;
  List<FpKycFlags>? fpKycFlags;

  MfFlags({this.mfComponentFlags, this.kycRequest, this.fpKycFlags});

  MfFlags.fromJson(Map<String, dynamic> json) {
    if (json['mf_component_flags'] != null) {
      mfComponentFlags = <MfComponentFlags>[];
      json['mf_component_flags'].forEach((v) {
        mfComponentFlags!.add(MfComponentFlags.fromJson(v));
      });
    }
    kycRequest = json['kyc_request'] != null ? KycRequest.fromJson(json['kyc_request']) : null;
    if (json['fp_kyc_flags'] != null) {
      fpKycFlags = <FpKycFlags>[];
      json['fp_kyc_flags'].forEach((v) {
        fpKycFlags!.add(FpKycFlags.fromJson(v));
      });
    }
  }
}



