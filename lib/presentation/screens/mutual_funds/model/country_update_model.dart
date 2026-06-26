import '../../../common/common_error_status_model.dart';

class CountryUpdateResponseModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  CountryUpdateResponseModel({this.message, this.status, this.type, this.errorStatus, this.data});

  CountryUpdateResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'].toString();
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  Data();

  Data.fromJson(Map<String, dynamic> json);
}
