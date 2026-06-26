import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class FundDetailOverviewModel {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  OverviewData? data;

  FundDetailOverviewModel({this.message, this.status, this.type, this.errorStatus, this.data});

  FundDetailOverviewModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? OverviewData.fromJson(json['data']) : null;
  }


}



class OverviewData {
  List<FundDetails>? fundDetails;
  List<DividendDetails>? dividendDetails;
  List<FundManager>? fundManager;
  List<FundHouse>? fundHouse;

  OverviewData({this.fundDetails, this.dividendDetails, this.fundManager, this.fundHouse});

  OverviewData.fromJson(Map<String, dynamic> json) {
    if (json['fund_details'] != null) {
      fundDetails = <FundDetails>[];
      json['fund_details'].forEach((v) {
        fundDetails!.add(FundDetails.fromJson(v));
      });
    }
    if (json['dividend_details'] != null) {
      dividendDetails = <DividendDetails>[];
      json['dividend_details'].forEach((v) {
        dividendDetails!.add(DividendDetails.fromJson(v));
      });
    }
    if (json['fund_manager'] != null) {
      fundManager = <FundManager>[];
      json['fund_manager'].forEach((v) {
        fundManager!.add(FundManager.fromJson(v));
      });
    }
    if (json['fund_house'] != null) {
      fundHouse = <FundHouse>[];
      json['fund_house'].forEach((v) {
        fundHouse!.add(FundHouse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (fundDetails != null) {
      data['fund_details'] = fundDetails!.map((v) => v.toJson()).toList();
    }
    if (dividendDetails != null) {
      data['dividend_details'] = dividendDetails!.map((v) => v.toJson()).toList();
    }
    if (fundManager != null) {
      data['fund_manager'] = fundManager!.map((v) => v.toJson()).toList();
    }
    if (fundHouse != null) {
      data['fund_house'] = fundHouse!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FundDetails {
  OneDayReturn? oneDayReturn;
  NavDate? navDate;
  OneDayReturn? navRupees;
  OneDayReturn? navPercent;
  OneDayReturn? expenseRatio;
  OneDayReturn? fundSize;
  LockInPeriod? lockInPeriod;
  LockInPeriod? minLumpsum;
  LockInPeriod? minSipamount;
  NavDate? benchmarkName;

  FundDetails(
      {this.oneDayReturn,
      this.navDate,
      this.navRupees,
      this.navPercent,
      this.expenseRatio,
      this.fundSize,
      this.lockInPeriod,
      this.minLumpsum,
      this.minSipamount,
      this.benchmarkName});

  FundDetails.fromJson(Map<String, dynamic> json) {
    oneDayReturn = json['one_day_return'] != null ? OneDayReturn.fromJson(json['one_day_return']) : null;
    navDate = json['nav_date'] != null ? NavDate.fromJson(json['nav_date']) : null;
    navRupees = json['nav_rupees'] != null ? OneDayReturn.fromJson(json['nav_rupees']) : null;
    navPercent = json['nav_percent'] != null ? OneDayReturn.fromJson(json['nav_percent']) : null;
    expenseRatio = json['expense_ratio'] != null ? OneDayReturn.fromJson(json['expense_ratio']) : null;
    fundSize = json['fund_size'] != null ? OneDayReturn.fromJson(json['fund_size']) : null;
    lockInPeriod = json['lock_in_period'] != null ? LockInPeriod.fromJson(json['lock_in_period']) : null;
    minLumpsum = json['min_lumpsum'] != null ? LockInPeriod.fromJson(json['min_lumpsum']) : null;
    minSipamount = json['min_sipamount'] != null ? LockInPeriod.fromJson(json['min_sipamount']) : null;
    benchmarkName = json['benchmark_name'] != null ? NavDate.fromJson(json['benchmark_name']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (oneDayReturn != null) {
      data['one_day_return'] = oneDayReturn!.toJson();
    }
    if (navDate != null) {
      data['nav_date'] = navDate!.toJson();
    }
    if (navRupees != null) {
      data['nav_rupees'] = navRupees!.toJson();
    }
    if (navPercent != null) {
      data['nav_percent'] = navPercent!.toJson();
    }
    if (expenseRatio != null) {
      data['expense_ratio'] = expenseRatio!.toJson();
    }
    if (fundSize != null) {
      data['fund_size'] = fundSize!.toJson();
    }
    if (lockInPeriod != null) {
      data['lock_in_period'] = lockInPeriod!.toJson();
    }
    if (minLumpsum != null) {
      data['min_lumpsum'] = minLumpsum!.toJson();
    }
    if (minSipamount != null) {
      data['min_sipamount'] = minSipamount!.toJson();
    }
    if (benchmarkName != null) {
      data['benchmark_name'] = benchmarkName!.toJson();
    }
    return data;
  }
}

class OneDayReturn {
  String? unit;
  dynamic value;

  OneDayReturn({this.unit, this.value});

  OneDayReturn.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unit'] = unit;
    data['value'] = value;
    return data;
  }
}

class NavDate {
  String? unit;
  dynamic value;

  NavDate({this.unit, this.value});

  NavDate.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unit'] = unit;
    data['value'] = value;
    return data;
  }
}

class LockInPeriod {
  dynamic unit;
  dynamic value;

  LockInPeriod({this.unit, this.value});

  LockInPeriod.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unit'] = unit;
    data['value'] = value;
    return data;
  }
}

class DividendDetails {
  NavDate? divyield;
  NavDate? divpayout;

  DividendDetails({this.divyield, this.divpayout});

  DividendDetails.fromJson(Map<String, dynamic> json) {
    divyield = json['divyield'] != null ? NavDate.fromJson(json['divyield']) : null;
    divpayout = json['divpayout'] != null ? NavDate.fromJson(json['divpayout']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (divyield != null) {
      data['divyield'] = divyield!.toJson();
    }
    if (divpayout != null) {
      data['divpayout'] = divpayout!.toJson();
    }
    return data;
  }
}

class FundManager {
  NavDate? fundManager;
  NavDate? fundProfile;
  NavDate? startDate;
  NavDate? toDate;
  NavDate? educationProfile;
  OtherSchemesManaged? otherSchemesManaged;

  FundManager(
      {this.fundManager,
      this.fundProfile,
      this.startDate,
      this.toDate,
      this.educationProfile,
      this.otherSchemesManaged});

  FundManager.fromJson(Map<String, dynamic> json) {
    fundManager = json['fund_manager'] != null ? NavDate.fromJson(json['fund_manager']) : null;
    fundProfile = json['fund_profile'] != null ? NavDate.fromJson(json['fund_profile']) : null;
    startDate = json['start_date'] != null ? NavDate.fromJson(json['start_date']) : null;
    toDate = json['to_date'] != null ? NavDate.fromJson(json['to_date']) : null;
    educationProfile = json['education_profile'] != null ? NavDate.fromJson(json['education_profile']) : null;
    otherSchemesManaged = json['other_schemes_managed'] != null
        ? OtherSchemesManaged.fromJson(json['other_schemes_managed'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (fundManager != null) {
      data['fund_manager'] = fundManager!.toJson();
    }
    if (fundProfile != null) {
      data['fund_profile'] = fundProfile!.toJson();
    }
    if (startDate != null) {
      data['start_date'] = startDate!.toJson();
    }
    if (toDate != null) {
      data['to_date'] = toDate!.toJson();
    }
    if (educationProfile != null) {
      data['education_profile'] = educationProfile!.toJson();
    }
    if (otherSchemesManaged != null) {
      data['other_schemes_managed'] = otherSchemesManaged!.toJson();
    }
    return data;
  }
}

class OtherSchemesManaged {
  String? unit;
  List<Value>? value;

  OtherSchemesManaged({this.unit, this.value});

  OtherSchemesManaged.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    if (json['value'] != null) {
      value = <Value>[];
      json['value'].forEach((v) {
        value!.add(Value.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unit'] = unit;
    if (value != null) {
      data['value'] = value!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Value {
  String? id;
  String? schemeName;

  Value({this.id, this.schemeName});

  Value.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    schemeName = json['scheme_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['scheme_name'] = schemeName;
    return data;
  }
}

class FundHouse {
  OneDayReturn? totalAssetsUnderManagement;
  NavDate? dateOfIncorporation;
  NavDate? investmentObjective;
  NavDate? fundBenchmark;

  FundHouse(
      {this.totalAssetsUnderManagement,
      this.dateOfIncorporation,
      this.investmentObjective,
      this.fundBenchmark});

  FundHouse.fromJson(Map<String, dynamic> json) {
    totalAssetsUnderManagement = json['total_assets_under_management'] != null
        ? OneDayReturn.fromJson(json['total_assets_under_management'])
        : null;
    dateOfIncorporation =
        json['date_of_incorporation'] != null ? NavDate.fromJson(json['date_of_incorporation']) : null;
    investmentObjective =
        json['investment_objective'] != null ? NavDate.fromJson(json['investment_objective']) : null;
    fundBenchmark = json['fund_benchmark'] != null ? NavDate.fromJson(json['fund_benchmark']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (totalAssetsUnderManagement != null) {
      data['total_assets_under_management'] = totalAssetsUnderManagement!.toJson();
    }
    if (dateOfIncorporation != null) {
      data['date_of_incorporation'] = dateOfIncorporation!.toJson();
    }
    if (investmentObjective != null) {
      data['investment_objective'] = investmentObjective!.toJson();
    }
    if (fundBenchmark != null) {
      data['fund_benchmark'] = fundBenchmark!.toJson();
    }
    return data;
  }
}
