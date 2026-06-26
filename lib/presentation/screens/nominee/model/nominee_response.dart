import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class AddGetNomineeResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  DataNominee? data;

  AddGetNomineeResponse({this.status, this.type, this.errorStatus, this.message, this.data});

  AddGetNomineeResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ? DataNominee.fromJson(json['data']) : null;
  }
}



class DataNominee {
  List<NomineeDetails>? nomineeDetailsList;
  String? mfId;
  NomineeInvested? nomineeInvested;

  DataNominee({this.nomineeDetailsList, this.mfId, this.nomineeInvested});

  DataNominee.fromJson(Map<String, dynamic> json) {
    if (json['nominee_details'] != null) {
      nomineeDetailsList = <NomineeDetails>[];
      json['nominee_details'].forEach((v) {
        nomineeDetailsList!.add(NomineeDetails.fromJson(v));
      });
    }
    nomineeInvested =
        json['nominee_invested'] != null ? NomineeInvested.fromJson(json['nominee_invested']) : null;
    mfId = json['mf_id'];
  }
}

class NomineeDetails {
  String? id;
  String? name;
  String? pan;
  String? dateOfBirth;
  String? relationship;
  String? guardianName;
  String? guardianRelationshipId;
  String? guardianRelationship;
  String? guardianPan;
  int? allocationPercentage;
  String? relationshipId;
  bool? isAdded = false;
  String? action;

  NomineeDetails(
      {this.id,
      this.name,
      this.pan,
      this.dateOfBirth,
      this.relationship,
      this.guardianName,
      this.guardianPan,
      this.allocationPercentage,
      this.relationshipId,
      this.guardianRelationship,
      this.guardianRelationshipId,
      this.action,
      this.isAdded});

  NomineeDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    pan = json['pan'];
    dateOfBirth = json['date_of_birth'];
    relationship = json['relationship'];
    guardianName = json['guardian_name'];
    guardianPan = json['guardian_pan'];
    guardianRelationship = json['guardian_relation'];
    guardianRelationshipId = json['guardian_relationship_id'];
    allocationPercentage = json['allocation_percentage'];
    relationshipId = json['relationship_id'];
  }



  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NomineeDetails &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          dateOfBirth == other.dateOfBirth &&
          relationshipId == other.relationshipId &&
          relationship == other.relationship &&
          id == other.id &&
          allocationPercentage == other.allocationPercentage &&
          guardianName == other.guardianName &&
          guardianRelationship == other.guardianRelationship &&
          guardianRelationshipId == other.guardianRelationshipId;

  @override
  int get hashCode =>
      name.hashCode ^
      dateOfBirth.hashCode ^
      relationshipId.hashCode ^
      relationship.hashCode ^
      id.hashCode ^
      allocationPercentage.hashCode ^
      guardianName.hashCode ^
      guardianRelationship.hashCode ^
      guardianRelationshipId.hashCode;
}

class NomineeInvested {
  bool? nomineeAdded;
  String? reason;

  NomineeInvested({this.nomineeAdded, this.reason});

  NomineeInvested.fromJson(Map<String, dynamic> json) {
    nomineeAdded = json['nominee_added'];
    reason = json['reason'];
  }
}
