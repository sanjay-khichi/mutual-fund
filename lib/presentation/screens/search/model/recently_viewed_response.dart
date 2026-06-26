class RecentlyViewedResponse {
  bool? status;
  List<RecentlyViewedData>? data;
  String? type;
  int? total;
  String? message;

  RecentlyViewedResponse({this.status, this.data, this.type, this.total, this.message});

  RecentlyViewedResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <RecentlyViewedData>[];
      json['data'].forEach((v) {
        data!.add(RecentlyViewedData.fromJson(v));
      });
    }
    type = json['type'];
    total = json['total'];
    message = json['message'];
  }
}

class RecentlyViewedData {
  String? name;
  String? appreciateId;
  String? image;
  String? risk;
  String? type;
  String? cmotsCategory;

  RecentlyViewedData({
    this.name,
    this.appreciateId,
    this.image,
    this.risk,
    this.type,
    this.cmotsCategory,
  });

  RecentlyViewedData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    appreciateId = json['appreciate_id'];
    image = json['image'];
    type = json['type'];
    risk = json['risk'];
    cmotsCategory = json['cmots_category'];
  }
}
