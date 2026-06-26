class MfCardModel {
  String? title;
  String? icon;
  String? returns;
  String? expanseRation;
  String? risk;
  bool? isLike;

  MfCardModel({this.title, this.icon, this.returns, this.expanseRation, this.risk, this.isLike});

  MfCardModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    icon = json['icon'];
    returns = json['returns'];
    expanseRation = json['expanseRation'];
    risk = json['risk'];
    isLike = json['isLike'];
  }
}
