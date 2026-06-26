import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';

class GlobalSearchResponse {
  bool? status;
  String? message;
  Data? data;
  String? type;
  OtherData? otherData;

  GlobalSearchResponse({this.status, this.message, this.data, this.type, this.otherData});

  GlobalSearchResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    type = json['type'];
    otherData = json['other_data'] != null ? OtherData.fromJson(json['other_data']) : null;
  }
}

class Data {
  int? took;
  bool? timedOut;
  Shards? sShards;
  Hits? hits;
  String? marketStatus;

  Data({this.took, this.timedOut, this.sShards, this.hits, this.marketStatus});

  Data.fromJson(Map<String, dynamic> json) {
    took = json['took'];
    timedOut = json['timed_out'];
    sShards = json['_shards'] != null ? Shards.fromJson(json['_shards']) : null;
    hits = json['hits'] != null ? Hits.fromJson(json['hits']) : null;
    marketStatus = json['market_status'];
  }


}

class Shards {
  int? total;
  int? successful;
  int? skipped;
  int? failed;

  Shards({this.total, this.successful, this.skipped, this.failed});

  Shards.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    successful = json['successful'];
    skipped = json['skipped'];
    failed = json['failed'];
  }


}

class Hits {
  Total? total;
  double? maxScore;
  List<ListOfHits>? listOfHits;

  Hits({this.total, this.maxScore, this.listOfHits});

  Hits.fromJson(Map<String, dynamic> json) {
    total = json['total'] != null ? Total.fromJson(json['total']) : null;
    maxScore = json['max_score'];
    if (json['hits'] != null) {
      listOfHits = <ListOfHits>[];
      json['hits'].forEach((v) {
        listOfHits!.add(ListOfHits.fromJson(v));
      });
    }
  }


}

class Total {
  int? value;
  String? relation;

  Total({this.value, this.relation});

  Total.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    relation = json['relation'];
  }


}

class ListOfHits {
  String? sIndex;
  String? sType;
  String? sId;
  double? dScore;
  Source? sSource;
  List<String>? country;
  String? flagImage;

  ListOfHits({this.sIndex, this.sType, this.sId, this.dScore, this.sSource, this.country, this.flagImage});

  ListOfHits.fromJson(Map<String, dynamic> json) {
    sIndex = json['_index'];
    sType = json['_type'];
    sId = json['_id'];
    dScore = json['_score'];
    sSource = json['_source'] != null ? Source.fromJson(json['_source']) : null;
    country = json['country'].cast<String>();
    flagImage = json['flag_image'];
  }


}

class Source {
  int? mfSchcode;
  String? cmotsCategory;
  double? y1Return;
  double? y5Return;
  String? type;
  double? y3Return;
  String? name;
  String? appreciateId;
  num? companyCode;
  String? risk;
  List<String>? category;
  double? expenseRatio;
  List<String>? sector;
  String? image;
  List<String>? publicTags;
  List<String>? persistentTags;

  Source(
      {this.mfSchcode,
      this.cmotsCategory,
      this.y1Return,
      this.y5Return,
      this.type,
      this.y3Return,
      this.name,
      this.appreciateId,
      this.companyCode,
      this.risk,
      this.category,
      this.expenseRatio,
      this.sector,
      this.image,
      this.publicTags,
      this.persistentTags});

  Source.fromJson(Map<String, dynamic> json) {
    mfSchcode = json['mf_schcode'];
    cmotsCategory = json['cmots_category'];
    y1Return = json['Y1Return'];
    y5Return = json['Y5Return'];
    type = json['type'];
    y3Return = json['Y3Return'];
    name = json['name'];
    appreciateId = json['appreciate_id'];
    companyCode = json['company_code'];
    risk = json['risk'];
    category = json['category'].cast<String>();
    expenseRatio = json['ExpenseRatio'];
    sector = json['sector'].cast<String>();
    image = json['image'];
    publicTags = json['public_tags'].cast<String>();
    persistentTags = json['persistent_tags'].cast<String>();
  }


}
