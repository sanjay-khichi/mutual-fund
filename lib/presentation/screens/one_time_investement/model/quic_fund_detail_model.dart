class QuickFundDetailModel {
  String? returnRate;
  String? expenseRatio;
  String? fundSize;
  String? minInvestment;
  String? minSIPAmt;
  String? val;
  String? navDate;
  String? risk;
  String? type;
  String? category;
  List<String>? keysListYear;
  List<String>? valuesListYearReturnVal;

  QuickFundDetailModel(
      {this.expenseRatio,
      this.fundSize,
      this.minInvestment,
      this.minSIPAmt,
      this.returnRate,
      this.risk,
      this.type,
      this.category,
      this.keysListYear,
      this.valuesListYearReturnVal,
      this.navDate,
      this.val});
}
