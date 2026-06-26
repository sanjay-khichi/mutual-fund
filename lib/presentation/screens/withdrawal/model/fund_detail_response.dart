class FundDetailResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  DataFund? data;

  FundDetailResponse(
      {this.status, this.type, this.errorStatus, this.message, this.data});

  FundDetailResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null
        ? new ErrorStatus.fromJson(json['error_status'])
        : null;
    message = json['message'];
    data = json['data'] != null ? new DataFund.fromJson(json['data']) : null;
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

class DataFund {
  List<FundSchemeData>? fundSchemeData;

  DataFund({this.fundSchemeData});

  DataFund.fromJson(Map<String, dynamic> json) {
    if (json['fund_scheme_data'] != null) {
      fundSchemeData = <FundSchemeData>[];
      json['fund_scheme_data'].forEach((v) {
        fundSchemeData!.add(new FundSchemeData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.fundSchemeData != null) {
      data['fund_scheme_data'] =
          this.fundSchemeData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FundSchemeData {
  String? id;
  dynamic mfSchemeId;
  int? fundSchemeId;
  String? name;
  dynamic investmentOption;
  int? minInitialInvestment;
  int? minAdditionalInvestment;
  int? initialInvestmentMultiples;
  int? maxInitialInvestment;
  int? maxAdditionalInvestment;
  int? additionalInvestmentMultiples;
  dynamic minWithdrawalAmount;
  dynamic minWithdrawalUnits;
  dynamic maxWithdrawalAmount;
  dynamic maxWithdrawalUnits;
  dynamic withdrawalMultiples;
  double? withdrawalMultiplesUnits;

  FundSchemeData(
      {this.id,
        this.mfSchemeId,
        this.fundSchemeId,
        this.name,
        this.investmentOption,
        this.minInitialInvestment,
        this.minAdditionalInvestment,
        this.initialInvestmentMultiples,
        this.maxInitialInvestment,
        this.maxAdditionalInvestment,
        this.additionalInvestmentMultiples,
        this.minWithdrawalAmount,
        this.minWithdrawalUnits,
        this.maxWithdrawalAmount,
        this.maxWithdrawalUnits,
        this.withdrawalMultiples,
        this.withdrawalMultiplesUnits});

  FundSchemeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mfSchemeId = json['mf_scheme_id'];
    fundSchemeId = json['fund_scheme_id'];
    name = json['name'];
    investmentOption = json['investment_option'];
    minInitialInvestment = json['min_initial_investment'];
    minAdditionalInvestment = json['min_additional_investment'];
    initialInvestmentMultiples = json['initial_investment_multiples'];
    maxInitialInvestment = json['max_initial_investment'];
    maxAdditionalInvestment = json['max_additional_investment'];
    additionalInvestmentMultiples = json['additional_investment_multiples'];
    minWithdrawalAmount = json['min_withdrawal_amount'];
    minWithdrawalUnits = json['min_withdrawal_units'];
    maxWithdrawalAmount = json['max_withdrawal_amount'];
    maxWithdrawalUnits = json['max_withdrawal_units'];
    withdrawalMultiples = json['withdrawal_multiples'];
    withdrawalMultiplesUnits = json['withdrawal_multiples_units'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['mf_scheme_id'] = this.mfSchemeId;
    data['fund_scheme_id'] = this.fundSchemeId;
    data['name'] = this.name;
    data['investment_option'] = this.investmentOption;
    data['min_initial_investment'] = this.minInitialInvestment;
    data['min_additional_investment'] = this.minAdditionalInvestment;
    data['initial_investment_multiples'] = this.initialInvestmentMultiples;
    data['max_initial_investment'] = this.maxInitialInvestment;
    data['max_additional_investment'] = this.maxAdditionalInvestment;
    data['additional_investment_multiples'] =
        this.additionalInvestmentMultiples;
    data['min_withdrawal_amount'] = this.minWithdrawalAmount;
    data['min_withdrawal_units'] = this.minWithdrawalUnits;
    data['max_withdrawal_amount'] = this.maxWithdrawalAmount;
    data['max_withdrawal_units'] = this.maxWithdrawalUnits;
    data['withdrawal_multiples'] = this.withdrawalMultiples;
    data['withdrawal_multiples_units'] = this.withdrawalMultiplesUnits;
    return data;
  }
}
