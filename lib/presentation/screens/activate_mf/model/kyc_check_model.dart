import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class KycCheckModel {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  Data? data;

  KycCheckModel({this.status, this.type, this.errorStatus, this.message, this.data});

  KycCheckModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  Response? response;

  Data({this.response});

  Data.fromJson(Map<String, dynamic> json) {
    response = json['response'] != null ? Response.fromJson(json['response']) : null;
  }
}

class Response {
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

  Response(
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

  Response.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sourceRefId = json['source_ref_id'];
    pan = json['pan'];
    entityDetails = json['entity_details'] != null ? EntityDetails.fromJson(json['entity_details']) : null;
    status = json['status'];
    action = json['action'];
    reason = json['reason'];
    if (json['constraints'] != null) {
      constraints = <dynamic>[];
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
