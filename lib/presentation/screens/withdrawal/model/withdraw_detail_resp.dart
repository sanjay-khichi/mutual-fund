class WithdrawDetail {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  WithdrawDetails? data;

  WithdrawDetail(
      {this.status, this.type, this.errorStatus, this.message, this.data});

  WithdrawDetail.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null
        ? new ErrorStatus.fromJson(json['error_status'])
        : null;
    message = json['message'];
    data = json['data'] != null ? new WithdrawDetails.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['type'] = this.type;
    if (this.errorStatus != null) {
      data['error_status'] = this.errorStatus!.toJson();
    }
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class ErrorStatus {
  String? errorCode;

  ErrorStatus({this.errorCode});

  ErrorStatus.fromJson(Map<String, dynamic> json) {
    errorCode = json['error_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error_code'] = this.errorCode;
    return data;
  }
}

class WithdrawDetails {
  BasicDetails? basicDetails;
  WithdrawalDetails? withdrawalDetails;

  WithdrawDetails({this.basicDetails, this.withdrawalDetails});

  WithdrawDetails.fromJson(Map<String, dynamic> json) {
    basicDetails = json['basic_details'] != null
        ? new BasicDetails.fromJson(json['basic_details'])
        : null;
    withdrawalDetails = json['withdrawal_details'] != null
        ? new WithdrawalDetails.fromJson(json['withdrawal_details'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.basicDetails != null) {
      data['basic_details'] = this.basicDetails!.toJson();
    }
    if (this.withdrawalDetails != null) {
      data['withdrawal_details'] = this.withdrawalDetails!.toJson();
    }
    return data;
  }
}

class BasicDetails {
  String? id;
  String? userId;
  dynamic amcId;
  String? schemeId;
  String? schemeName;
  String? schemeIsin;
  dynamic planType;
  dynamic mfInvestmentAccountNumber;
  String? folioNumber;
  dynamic status;

  BasicDetails(
      {this.id,
        this.userId,
        this.amcId,
        this.schemeId,
        this.schemeName,
        this.schemeIsin,
        this.planType,
        this.mfInvestmentAccountNumber,
        this.folioNumber,
        this.status});

  BasicDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    amcId = json['amc_id'];
    schemeId = json['scheme_id'];
    schemeName = json['scheme_name'];
    schemeIsin = json['scheme_isin'];
    planType = json['plan_type'];
    mfInvestmentAccountNumber = json['mf_investment_account_number'];
    folioNumber = json['folio_number'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['amc_id'] = this.amcId;
    data['scheme_id'] = this.schemeId;
    data['scheme_name'] = this.schemeName;
    data['scheme_isin'] = this.schemeIsin;
    data['plan_type'] = this.planType;
    data['mf_investment_account_number'] = this.mfInvestmentAccountNumber;
    data['folio_number'] = this.folioNumber;
    data['status'] = this.status;
    return data;
  }
}

class WithdrawalDetails {
  LockInPeriod? lockInPeriod;
  String? exitLoad;
  String? bankAccount;
  bool? instantWithdrawal;

  WithdrawalDetails(
      {this.lockInPeriod,
        this.exitLoad,
        this.bankAccount,
        this.instantWithdrawal});

  WithdrawalDetails.fromJson(Map<String, dynamic> json) {
    lockInPeriod = json['lock_in_period'] != null
        ? new LockInPeriod.fromJson(json['lock_in_period'])
        : null;
    exitLoad = json['exit_load'];
    bankAccount = json['bank_account'];
    instantWithdrawal = json['instant_withdrawal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.lockInPeriod != null) {
      data['lock_in_period'] = this.lockInPeriod!.toJson();
    }
    data['exit_load'] = this.exitLoad;
    data['bank_account'] = this.bankAccount;
    data['instant_withdrawal'] = this.instantWithdrawal;
    return data;
  }
}

class LockInPeriod {
  bool? servingLockIn;
  bool? isElss;
  String? timePeriod;

  LockInPeriod({this.servingLockIn, this.timePeriod, this.isElss});

  LockInPeriod.fromJson(Map<String, dynamic> json) {
    servingLockIn = json['serving_lock_in'];
    timePeriod = json['time_period'];
    isElss = json['is_elss'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['serving_lock_in'] = this.servingLockIn;
    data['time_period'] = this.timePeriod;
    data['is_elss'] = this.isElss;
    return data;
  }
}
