import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';

class PopularFundsModel {
  bool? status;
  String? message;
  Data? data;
  String? type;
  OtherData? otherData;

  PopularFundsModel({this.status, this.message, this.data, this.type, this.otherData});

  PopularFundsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    otherData = json['other_data'] != null ? OtherData.fromJson(json['other_data']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    type = json['type'];
  }
}

class Data {
  int? took;
  bool? timedOut;
  Shards? sShards;
  Hits? hits;
  String? marketStatus;
  List<dynamic>? quotesData;

  Data({this.took, this.timedOut, this.sShards, this.hits, this.marketStatus, this.quotesData});

  Data.fromJson(Map<String, dynamic> json) {
    took = json['took'];
    timedOut = json['timed_out'];
    sShards = json['_shards'] != null ? Shards.fromJson(json['_shards']) : null;
    hits = json['hits'] != null ? Hits.fromJson(json['hits']) : null;
    marketStatus = json['market_status'];
    quotesData = json['quotes_data'];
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
  List<HitsChild>? hits;

  Hits({this.total, this.maxScore, this.hits});

  Hits.fromJson(Map<String, dynamic> json) {
    total = json['total'] != null ? Total.fromJson(json['total']) : null;
    maxScore = json['max_score'];
    if (json['hits'] != null) {
      hits = <HitsChild>[];
      json['hits'].forEach((v) {
        hits!.add(HitsChild.fromJson(v));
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

class HitsChild {
  String? sIndex;
  String? sType;
  String? sId;
  double? dScore;
  List<dynamic>? lIgnored;
  Source? sSource;
  List<dynamic>? country;
  String? flagImage;

  HitsChild(
      {this.sIndex,
      this.sType,
      this.sId,
      this.dScore,
      this.lIgnored,
      this.sSource,
      this.country,
      this.flagImage});

  HitsChild.fromJson(Map<String, dynamic> json) {
    sIndex = json['_index'];
    sType = json['_type'];
    sId = json['_id'];
    dScore = json['_score'];
    lIgnored = json['_ignored'];
    sSource = json['_source'] != null ? Source.fromJson(json['_source']) : null;
    country = json['country'];
    flagImage = json['flag_image'];
  }
}

class Source {
  num? mfSchcode;
  List<dynamic>? cmotsCategory;
  num? y1Return;
  num? y5Return;
  String? type;
  num? y3Return;
  String? name;
  String? appreciateId;
  num? companyCode;
  String? risk;
  List<dynamic>? category;
  num? expenseRatio;
  List<dynamic>? sector;
  String? image;
  List<dynamic>? publicTags;
  List<dynamic>? persistentTags;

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
    cmotsCategory =
        json['cmots_category'].runtimeType == String ? [json['cmots_category']] : json['cmots_category'];
    y1Return = json['Y1Return'];
    y5Return = json['Y5Return'];
    type = json['type'];
    y3Return = json['Y3Return'];
    name = json['name'];
    appreciateId = json['appreciate_id'];
    companyCode = json['company_code'];
    risk = json['risk'];
    category = json['category'];
    expenseRatio = json['ExpenseRatio'];
    sector = json['sector'];
    image = json['image'];
    publicTags = json['public_tags'];
    persistentTags = json['persistent_tags'];
  }
}
