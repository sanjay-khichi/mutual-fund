import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';

class RedirectOneTimeParam {
  OverviewData? data;
  String? appreciateId;
  String? name;
  String? risk;
  String? type;
  String? category;
  String? mfId;
  int? index;

  RedirectOneTimeParam(
      {this.data, this.appreciateId, this.name, this.risk, this.type, this.category, this.mfId, this.index});
}
