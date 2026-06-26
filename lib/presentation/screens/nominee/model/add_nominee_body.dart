class NomineeItemBody {
  String? requestId;
  String? step;
  String? otp;
  bool? optOutNominee;
  List<Nominees>? nominees;

  NomineeItemBody({this.requestId, this.nominees});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['request_id'] = requestId;
    data['step'] = step;
    data['otp'] = otp;
    data['opt_out_nominee'] = optOutNominee;
    if (nominees != null) {
      data['nominees'] = nominees!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Nominees {
  //String? id;
  String? action;
  String? name;
  String? dateOfBirth;
  String? relationship;
  int? allocationPercentage;
  String? relationshipId;
  String? guardianName;
  String? guardianRelationshipId;
  String? guardianRelation;
  String? guardianPan;

  Nominees({
    this.action,
    //this.id,
    this.name,
    this.dateOfBirth,
    this.relationship,
    this.guardianPan,
    this.allocationPercentage,
    this.relationshipId,
    this.guardianName,
    this.guardianRelationshipId,
    this.guardianRelation,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    //data['id'] = id;
    data['action'] = action;
    data['name'] = name;
    data['date_of_birth'] = dateOfBirth;
    data['relationship'] = relationship;
    data['allocation_percentage'] = allocationPercentage;
    data['relationship_id'] = relationshipId;
    data['guardian_name'] = guardianName;
    data['guardian_pan'] = guardianPan;
    data['guardian_relationship_id'] = guardianRelationshipId;
    data['guardian_relation'] = guardianRelation;
    return data;
  }
}
