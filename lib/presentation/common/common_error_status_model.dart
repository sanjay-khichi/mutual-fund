class ErrorStatus {
  String? errorCode;

  ErrorStatus({this.errorCode});

  ErrorStatus.fromJson(Map<String, dynamic> json) {
    errorCode = json['error_code'];
  }
}