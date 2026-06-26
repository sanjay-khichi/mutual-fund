class OtherData {
  String? title;
  String? description;
  String? icon;

  OtherData({this.title, this.description, this.icon});

  OtherData.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    icon = json['icon'];
  }
}
