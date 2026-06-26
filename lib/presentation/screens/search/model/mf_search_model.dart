class MfSearchModel {
  String? title;
  String? subTitle;
  String? icon;
  bool? isLike;

  MfSearchModel({this.title, this.icon, this.subTitle, this.isLike});

  MfSearchModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    subTitle = json['subTitle'];
    icon = json['icon'];

    isLike = json['isLike'];
  }
}
