class FundCategoryModel {
  bool? status;
  String? type;
  List<Data>? data;
  String? message;

  FundCategoryModel({this.status, this.type, this.data, this.message});

  FundCategoryModel.fromJson(Map<String, dynamic> json) {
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
  String? vCLASS;
  String? displayText;
  String? status;
  String? fundImage;

  Data({this.vCLASS, this.displayText, this.status, this.fundImage});

  Data.fromJson(Map<String, dynamic> json) {
    vCLASS = json['VCLASS'];
    displayText = json['display_text'];
    status = json['status'];
    fundImage = json['fund_image'];
  }
}
