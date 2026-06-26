import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class ActivateMfModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  ActivateMfModel({this.message, this.status, this.type, this.errorStatus, this.data});

  ActivateMfModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  KycCheckResponse? kycCheckResponse;
  MfFlags? mfFlags;

  Data({this.kycCheckResponse, this.mfFlags});

  Data.fromJson(Map<String, dynamic> json) {
    kycCheckResponse =
        json['kyc_check_response'] != null ? KycCheckResponse.fromJson(json['kyc_check_response']) : null;
    mfFlags = json['mf_flags'] != null ? MfFlags.fromJson(json['mf_flags']) : null;
  }
}

class KycCheckResponse {
  String? id;
  dynamic sourceRefId;
  String? pan;
  EntityDetails? entityDetails;
  bool? status;
  String? action;
  String? reason;
  List<dynamic>? constraints;
  List<Sources>? sources;
  String? createdAt;
  String? updatedAt;

  KycCheckResponse(
      {this.id,
      this.sourceRefId,
      this.pan,
      this.entityDetails,
      this.status,
      this.action,
      this.reason,
      this.constraints,
      this.sources,
      this.createdAt,
      this.updatedAt});

  KycCheckResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sourceRefId = json['source_ref_id'];
    pan = json['pan'];
    entityDetails = json['entity_details'] != null ? EntityDetails.fromJson(json['entity_details']) : null;
    status = json['status'];
    action = json['action'];
    reason = json['reason'];
    if (json['constraints'] != null) {
      constraints = <Null>[];
      json['constraints'].forEach((v) {
        constraints!.add(v);
      });
    }
    if (json['sources'] != null) {
      sources = <Sources>[];
      json['sources'].forEach((v) {
        sources!.add(Sources.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class EntityDetails {
  String? name;

  EntityDetails({this.name});

  EntityDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }
}

class Sources {
  String? name;
  String? responseVerbatim;
  String? fetchedAt;

  Sources({this.name, this.responseVerbatim, this.fetchedAt});

  Sources.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    responseVerbatim = json['response_verbatim'];
    fetchedAt = json['fetched_at'];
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

class MfComponentFlags {
  String? component;
  String? componentId;
  bool? status;
  String? action;
  String? reason;

  MfComponentFlags({this.component, this.componentId, this.status, this.action, this.reason});

  MfComponentFlags.fromJson(Map<String, dynamic> json) {
    component = json['component'];
    componentId = json['component_id'];
    status = json['status'];
    action = json['action'];
    reason = json['reason'];
  }
}

class KycRequest {
  String? id;
  String? fpKycRequestId;
  String? status;
  Verification? verification;
  String? createdAt;
  String? updatedAt;

  KycRequest({this.id, this.fpKycRequestId, this.status, this.verification, this.createdAt, this.updatedAt});

  KycRequest.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fpKycRequestId = json['fp_kyc_request_id'];
    status = json['status'];
    verification = json['verification'] != null ? Verification.fromJson(json['verification']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class Verification {
  String? status;
  dynamic details;
  dynamic detailsVerbose;

  Verification({this.status, this.details, this.detailsVerbose});

  Verification.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    details = json['details'];
    detailsVerbose = json['details_verbose'];
  }
}

class FpKycFlags {
  String? component;
  String? componentId;
  String? status;

  FpKycFlags({this.component, this.componentId, this.status});

  FpKycFlags.fromJson(Map<String, dynamic> json) {
    component = json['component'];
    componentId = json['component_id'];
    status = json['status'];
  }
}
