import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class FundDetailResponse {
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  String? message;
  DataFund? data;

  FundDetailResponse({this.status, this.type, this.errorStatus, this.message, this.data});

  FundDetailResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    message = json['message'];
    data = json['data'] != null ? DataFund.fromJson(json['data']) : null;
  }


}



class DataFund {
  List<FundSchemeData>? fundSchemeData;

  DataFund({this.fundSchemeData});

  DataFund.fromJson(Map<String, dynamic> json) {
    if (json['fund_scheme_data'] != null) {
      fundSchemeData = <FundSchemeData>[];
      json['fund_scheme_data'].forEach((v) {
        fundSchemeData!.add(FundSchemeData.fromJson(v));
      });
    }
  }


}

class FundSchemeData {
  String? id;
  String? mfSchemeId;
  int? fundSchemeId;
  String? name;
  String? investmentOption;
  int? minInitialInvestment;
  int? minAdditionalInvestment;
  int? initialInvestmentMultiples;
  int? maxInitialInvestment;
  int? maxAdditionalInvestment;
  int? additionalInvestmentMultiples;
  int? minWithdrawalAmount;
  double? minWithdrawalUnits;
  int? maxWithdrawalAmount;
  int? maxWithdrawalUnits;
  int? withdrawalMultiples;
  double? withdrawalMultiplesUnits;
  bool? amcActive;
  /*Null? sipAllowed;
  Null? swpAllowed;
  Null? stpOutAllowed;
  Null? stpInAllowed;
  Null? switchInAllowed;
  Null? minSwitchInAmount;
  Null? switchInAmountMultiples;
  Null? fundCategory;
  Null? planType;
  Null? subCategory;
  Null? amfiCode;
  Null? isin;
  Null? closeEnded;
  Null? schemeCode;
  Null? lockIn;
  Null? lockInPeriod;
  Null? longTermPeriod;
  Null? purchaseAllowed;
  Null? redemptionAllowed;
  Null? instantRedemptionAllowed;
  Null? merged;
  Null? mergedToIsin;
  Null? mergerDate;
  Null? switchOutAllowed;
  Null? minSwitchOutAmount;
  Null? minSwitchOutUnits;
  Null? switchOutUnitMultiples;
  Null? switchOutAmountMultiples;
  Null? amcId;
  Null? rtaId;
  Null? nameChanges;
  Null? active;
  Null? deliveryMode;
  Null? switchMultiples;
  Null? switchInMinAmt;
*/
  FundSchemeData({
    this.id,
    this.amcActive,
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
    this.withdrawalMultiplesUnits,
    /* this.sipAllowed, this.swpAllowed, this.stpOutAllowed, this.stpInAllowed,  this.switchInAllowed, this.minSwitchInAmount, this.switchInAmountMultiples, this.fundCategory, this.planType, this.subCategory, this.amfiCode, this.isin, this.closeEnded, this.schemeCode, this.lockIn, this.lockInPeriod, this.longTermPeriod, this.purchaseAllowed, this.redemptionAllowed, this.instantRedemptionAllowed, this.merged, this.mergedToIsin, this.mergerDate, this.switchOutAllowed, this.minSwitchOutAmount, this.minSwitchOutUnits, this.switchOutUnitMultiples, this.switchOutAmountMultiples, this.amcId, this.rtaId, this.nameChanges, this.active, this.deliveryMode, this.switchMultiples, this.switchInMinAmt*/
  });

  FundSchemeData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mfSchemeId = json['mf_scheme_id'];
    fundSchemeId = json['fund_scheme_id'];
    name = json['name'];
    amcActive = json['amc_active'];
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
    /*sipAllowed = json['sip_allowed'];
    swpAllowed = json['swp_allowed'];
    stpOutAllowed = json['stp_out_allowed'];
    stpInAllowed = json['stp_in_allowed'];
    //frequencyData = json['frequency_data'] != null ?  FrequencyData.fromJson(json['frequency_data']) : null;
    switchInAllowed = json['switch_in_allowed'];
    minSwitchInAmount = json['min_switch_in_amount'];
    switchInAmountMultiples = json['switch_in_amount_multiples'];
    fundCategory = json['fund_category'];
    planType = json['plan_type'];
    subCategory = json['sub_category'];
    amfiCode = json['amfi_code'];
    isin = json['isin'];
    closeEnded = json['close_ended'];
    schemeCode = json['scheme_code'];
    lockIn = json['lock_in'];
    lockInPeriod = json['lock_in_period'];
    longTermPeriod = json['long_term_period'];
    purchaseAllowed = json['purchase_allowed'];
    redemptionAllowed = json['redemption_allowed'];
    instantRedemptionAllowed = json['instant_redemption_allowed'];
    merged = json['merged'];
    mergedToIsin = json['merged_to_isin'];
    mergerDate = json['merger_date'];
    switchOutAllowed = json['switch_out_allowed'];
    minSwitchOutAmount = json['min_switch_out_amount'];
    minSwitchOutUnits = json['min_switch_out_units'];
    switchOutUnitMultiples = json['switch_out_unit_multiples'];
    switchOutAmountMultiples = json['switch_out_amount_multiples'];
    amcId = json['amc_id'];
    rtaId = json['rta_id'];
    nameChanges = json['name_changes'];
    active = json['active'];
    deliveryMode = json['delivery_mode'];
    switchMultiples = json['switch_multiples'];
    switchInMinAmt = json['switch_in_min_amt'];*/
  }


}
