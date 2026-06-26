class VpaListResponse {
  String? message;
  bool? status;
  String? type;
  List<Data>? data;

  VpaListResponse({this.message, this.status, this.type, this.data});

  VpaListResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }


}

class Data {
  String? vpaAddress;
  String? bankName;
  String? imageUrl;
  String? id;

  Data({this.vpaAddress, this.bankName, this.imageUrl, this.id});

  Data.fromJson(Map<String, dynamic> json) {
    vpaAddress = json['vpa_address'];
    bankName = json['bank_name'];
    imageUrl = json['image_url'];
    id = json['id'];
  }


}
