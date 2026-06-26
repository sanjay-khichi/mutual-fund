class SupportInfoModel {
  InfoData? data;
  bool? status;

  SupportInfoModel({this.data, this.status});

  SupportInfoModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ?  InfoData.fromJson(json['data']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    return data;
  }
}

class InfoData {
  String? phone;
  String? emailId;
  bool? phoneEnabled;
  String? whatsappNumber;

  InfoData({this.phone, this.emailId, this.phoneEnabled, this.whatsappNumber});

  InfoData.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    emailId = json['email_id'];
    phoneEnabled = json['phone_enabled'];
    whatsappNumber = json['whatsapp_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['phone'] = phone;
    data['email_id'] = emailId;
    data['phone_enabled'] = phoneEnabled;
    data['whatsapp_number'] = whatsappNumber;
    return data;
  }
}
