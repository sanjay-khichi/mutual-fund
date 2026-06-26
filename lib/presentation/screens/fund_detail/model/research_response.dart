import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class ResearchResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  ResearchResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  ResearchResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  Equity? equity;
  Debt? debt;
  AdvancedRatio? advancedRatio;

  Data({this.equity, this.debt, this.advancedRatio});

  Data.fromJson(Map<String, dynamic> json) {
    equity = json['equity'] != null ? Equity.fromJson(json['equity']) : null;
    debt = json['debt'] != null ? Debt.fromJson(json['debt']) : null;
    advancedRatio = json['advanced_ratio'] != null ? AdvancedRatio.fromJson(json['advanced_ratio']) : null;
  }
}

class Equity {
  FundData? fundData;
  SectorData? sectorData;

  Equity({this.fundData, this.sectorData});

  Equity.fromJson(Map<String, dynamic> json) {
    fundData = json['fund_data'] != null ? FundData.fromJson(json['fund_data']) : null;
    sectorData = json['sector_data'] != null ? SectorData.fromJson(json['sector_data']) : null;
  }
}

class FundData {
  List<FundHoldings>? fundHoldings;
  FundHoldingsCount? fundHoldingsCount;

  FundData({this.fundHoldings, this.fundHoldingsCount});

  FundData.fromJson(Map<String, dynamic> json) {
    if (json['fund_holdings'] != null) {
      fundHoldings = <FundHoldings>[];
      json['fund_holdings'].forEach((v) {
        fundHoldings!.add(FundHoldings.fromJson(v));
      });
    }
    fundHoldingsCount =
        json['fund_holdings_count'] != null ? FundHoldingsCount.fromJson(json['fund_holdings_count']) : null;
  }
}

class FundHoldings {
  HoldingName? holdingName;
  Percentage? percentage;

  FundHoldings({this.holdingName, this.percentage});

  FundHoldings.fromJson(Map<String, dynamic> json) {
    holdingName = json['holding_name'] != null ? HoldingName.fromJson(json['holding_name']) : null;
    percentage = json['percentage'] != null ? Percentage.fromJson(json['percentage']) : null;
  }
}

class HoldingName {
  String? unit;
  String? value;

  HoldingName({this.unit, this.value});

  HoldingName.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class Percentage {
  String? unit;
  dynamic value;

  Percentage({this.unit, this.value});

  Percentage.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class FundHoldingsCount {
  String? unit;
  int? value;

  FundHoldingsCount({this.unit, this.value});

  FundHoldingsCount.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class SectorData {
  List<SectorDetails>? sectorDetails;
  FundHoldingsCount? sectorTotalCount;

  SectorData({this.sectorDetails, this.sectorTotalCount});

  SectorData.fromJson(Map<String, dynamic> json) {
    if (json['sector_details'] != null) {
      sectorDetails = <SectorDetails>[];
      json['sector_details'].forEach((v) {
        sectorDetails!.add(SectorDetails.fromJson(v));
      });
    }
    sectorTotalCount =
        json['sector_total_count'] != null ? FundHoldingsCount.fromJson(json['sector_total_count']) : null;
  }
}

class Debt {
  FundData? fundData;
  InstrumentData? instrumentData;

  Debt({this.fundData, this.instrumentData});

  Debt.fromJson(Map<String, dynamic> json) {
    fundData = json['fund_data'] != null ? FundData.fromJson(json['fund_data']) : null;
    instrumentData =
        json['instrument_data'] != null ? InstrumentData.fromJson(json['instrument_data']) : null;
  }
}

class InstrumentData {
  List<DebtInstruments>? debtInstruments;
  FundHoldingsCount? debtInstrumentsCount;

  InstrumentData({this.debtInstruments, this.debtInstrumentsCount});

  InstrumentData.fromJson(Map<String, dynamic> json) {
    if (json['debt_instruments'] != null) {
      debtInstruments = <DebtInstruments>[];
      json['debt_instruments'].forEach((v) {
        debtInstruments!.add(DebtInstruments.fromJson(v));
      });
    }
    debtInstrumentsCount = json['debt_instruments_count'] != null
        ? FundHoldingsCount.fromJson(json['debt_instruments_count'])
        : null;
  }
}

class AdvancedRatio {
  Percentage? alpha;
  Percentage? beta;
  Percentage? standardDeviation;
  Percentage? sharpeRatio;
  Percentage? treynorRatio;
  Percentage? rsquareRatio;
  Percentage? ptRatio;

  AdvancedRatio(
      {this.alpha,
      this.beta,
      this.standardDeviation,
      this.sharpeRatio,
      this.treynorRatio,
      this.rsquareRatio,
      this.ptRatio});

  AdvancedRatio.fromJson(Map<String, dynamic> json) {
    alpha = json['alpha'] != null ? Percentage.fromJson(json['alpha']) : null;
    beta = json['beta'] != null ? Percentage.fromJson(json['beta']) : null;
    standardDeviation =
        json['standard_deviation'] != null ? Percentage.fromJson(json['standard_deviation']) : null;
    sharpeRatio = json['sharpe_ratio'] != null ? Percentage.fromJson(json['sharpe_ratio']) : null;
    treynorRatio = json['treynor_ratio'] != null ? Percentage.fromJson(json['treynor_ratio']) : null;
    rsquareRatio = json['rsquare_ratio'] != null ? Percentage.fromJson(json['rsquare_ratio']) : null;
    ptRatio = json['pt_ratio'] != null ? Percentage.fromJson(json['pt_ratio']) : null;
  }
}

class DebtInstruments {
  HoldingName? holdingName;
  Percentage? percentage;

  DebtInstruments({this.holdingName, this.percentage});

  DebtInstruments.fromJson(Map<String, dynamic> json) {
    holdingName = json['holding_name'] != null ? HoldingName.fromJson(json['holding_name']) : null;
    percentage = json['percentage'] != null ? Percentage.fromJson(json['percentage']) : null;
  }
}

class SectorDetails {
  HoldingName? holdingName;
  Percentage? percentage;

  SectorDetails({this.holdingName, this.percentage});

  SectorDetails.fromJson(Map<String, dynamic> json) {
    holdingName = json['holding_name'] != null ? HoldingName.fromJson(json['holding_name']) : null;
    percentage = json['percentage'] != null ? Percentage.fromJson(json['percentage']) : null;
  }
}
