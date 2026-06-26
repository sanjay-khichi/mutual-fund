class FundSchemeModel {
  bool? status;
  String? type;
  List<Data>? data;
  String? message;

  FundSchemeModel({this.status, this.type, this.data, this.message});

  FundSchemeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
  }
}

class Data {
  String? name;
  double? d3yReturns;
  double? expenseRatio;
  String? risk;

  Data({this.name, this.d3yReturns, this.expenseRatio, this.risk});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    d3yReturns = json['3y_returns'];
    expenseRatio = json['expense_ratio'];
    risk = json['risk'];
  }
}
