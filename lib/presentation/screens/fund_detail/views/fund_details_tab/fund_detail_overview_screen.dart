import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/common_expansion_tile.dart';
import 'package:mf_flutter/presentation/common/common_single_tile.dart';
import 'package:mf_flutter/presentation/common/custom_list_tile.dart';
import 'package:mf_flutter/presentation/common/date_formater.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/get_activity_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/overview_fund_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/one_time_button.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class FundDetailOverViewScreen extends StatefulWidget {
  final String appreciateId;
  final FundDetailOverviewModel fundDetailOverviewModel;
  final FundDataResponse fundDataResponse;
  final GetActivityDataResponse getActivityDataResponse;

  const FundDetailOverViewScreen(
      {super.key,
      required this.appreciateId,
      required this.fundDetailOverviewModel,
      required this.fundDataResponse,
      required this.getActivityDataResponse});

  @override
  State<FundDetailOverViewScreen> createState() => _FundDetailOverViewScreenState();
}

class _FundDetailOverViewScreenState extends State<FundDetailOverViewScreen> {
  late OverViewFundDetailVM overViewFundDetailVM;

  @override
  void initState() {
    overViewFundDetailVM = OverViewFundDetailVM();
    // overViewFundDetailVM.fetchFundDetailOverviewData(
    //     appreciateId: widget.appreciateId, companyType: 'appreciate_id');
    super.initState();
    MixPanel.mixpanelTrack('view fund detail overview tab', true, 'fund detail screen');
  }

  @override
  Widget build(BuildContext context) {
    overViewFundDetailVM.fundDetailOverviewModel = widget.fundDetailOverviewModel;
    return ChangeNotifierProvider<OverViewFundDetailVM>(
        create: (_) => overViewFundDetailVM,
        builder: (context, child) => Consumer<OverViewFundDetailVM>(builder: (context, value, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    if (value.getFundDetailOverviewData.data != null &&
                        value.getFundDetailOverviewData.data!.fundDetails!.isNotEmpty)
                      OverViewFundDetail(value: value),
                    const SizedBox(height: 6),
                    Divider(
                        color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                        thickness: 2),
                    const SizedBox(height: 16),
                    OverViewDividendDetail(value: value),
                    const SizedBox(height: 6),
                    Divider(
                        color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                        thickness: 2),
                    const SizedBox(height: 16),
                    OverViewFundManager(value: value),
                    const SizedBox(height: 6),
                    Divider(
                        color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                        thickness: 2),
                    const SizedBox(height: 16),
                    OverViewFundHouseAndInvestmentObjective(
                        value: value, name: widget.fundDataResponse.data?.schemeName ?? ''),
                    const SizedBox(height: 5),
                    // OneTimeButton(
                    //     key: const ValueKey('one_time'),
                    //     fundDataResponse: widget.fundDataResponse,
                    //     fundDetailOverviewModel: widget.fundDetailOverviewModel,
                    //     getActivityDataResponse: widget.getActivityDataResponse),
                  ],
                ),
              );
            }));
  }
}

class OverViewFundHouseAndInvestmentObjective extends StatelessWidget {
  final OverViewFundDetailVM value;
  final String name;

  const OverViewFundHouseAndInvestmentObjective({super.key, required this.value, required this.name});

  @override
  Widget build(BuildContext context) {
    final fundDetailData = value.getFundDetailOverviewData.data!.fundHouse?.first;
    return CustomExpansionTile(
      key: ValueKey("expansionTile"),
      isExpanded: value.isExpandableFundHouseInvestment,
      title: AppLocalizations.of(context)!.fund_house_investment_objective,
      expandButtonOnTap: () {
        value.updateFundHouseInvestmentExpandable();
      },
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        margin: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
            color: setColor(light: lightCardColor, dark: darkCardColor),
            boxShadow: [
              BoxShadow(
                color: setColor(light: lightShadowDividerColor, dark: lightShadowDividerColor),
                offset: const Offset(0, 2),
                blurRadius: 16,
                spreadRadius: 0,
              ),
            ],
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name,
                style: textTheme().bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.0.sp,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
            const SizedBox(height: 15),
            // const SingleListTile(singleKey: 'Rank (Total Assets)', singleValue: '#5 in India'),
            // const SizedBox(height: 10),
            // const Divider(color: Color(0xffF0F0F2), thickness: 1),
            // const SizedBox(height: 10),

            SingleListTile(
                singleKey: totalAssetsUnderManagement,
                singleValue: fundDetailData?.totalAssetsUnderManagement?.value==null?"":
                    '₹${fundDetailData?.totalAssetsUnderManagement?.value?.toStringAsFixed(2)} Crores'),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            SingleListTile(
                singleKey: dateOfIncorporation,
                singleValue: DateFormatter.dayMonthYear(fundDetailData?.dateOfIncorporation?.value ?? '')),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            Text(investmentObjective,
                style: TextStyle(color: setColor(light: lightTextColor, dark: darkTextColor), fontWeight: FontWeight.w600)),
            ExpandableText(fundDetailData?.investmentObjective?.value ?? '',
                expandText: showMore,
                collapseText: showLess,
                maxLines: 2,
                style: textTheme().bodyMedium?.copyWith(
                    fontSize: 14.0.sp, color: setColor(light: lightBodyColor, dark: darkBodyColor)),
                linkColor: setColor(light: lightTitleColor, dark: darkTitleColor)),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            SingleListTile(
                singleKey: AppLocalizations.of(context)!.fund_benchmark, singleValue: fundDetailData?.fundBenchmark?.value ?? ''),
          ],
        ),
      ),
    );
  }
}

class OverViewFundDetail extends StatelessWidget {
  final OverViewFundDetailVM value;

  const OverViewFundDetail({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final fundDetailData = value.getFundDetailOverviewData.data!.fundDetails?.first;
    if (fundDetailData == null) {
      return Center(
        child: Text(AppLocalizations.of(context)!.fund_details_available),
      );
    }
    return CustomExpansionTile(
      key: ValueKey("expansionTile"),
      isExpanded: value.isExpandableFundDetail,
      title: AppLocalizations.of(context)!.fund_details,
      expandButtonOnTap: () {
        value.updateFundDetailExpandable();
      },
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        margin: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
            color: setColor(light: lightCardColor, dark: darkCardColor),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff061058).withOpacity(0.1),
                offset: const Offset(0, 2),
                blurRadius: 16,
                spreadRadius: 0,
              ),
            ],
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            CustomListTile(
              firstKey: oneDayReturn,
              firstValue: "${value.formatPercent(fundDetailData.oneDayReturn?.value)}%",
              secondKey:
                  '${AppLocalizations.of(context)!.nav} : ${DateFormatter.stringToFormatDate(fundDetailData.navDate?.value.toString() ?? "")}',
              secondValue:
                  '₹${value.formatPercent(fundDetailData.navRupees?.value)} (${value.formatPercent(fundDetailData.navPercent?.value)}%)',
            ),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            CustomListTile(
              firstKey: fundSize,
              firstValue:
                  '${NumberFormat('#,##0.00', 'en_US').format(fundDetailData.fundSize?.value ?? 0.0)} Cr',
              secondKey: expenseRatio,
              secondValue: '${fundDetailData.expenseRatio?.value?.toStringAsFixed(2) ?? ""}%',
              secondInfoButton: true,
              secondButtonOnTap: () {
                commonMutualFundsBottomSheet(
                    showTitle: false,
                    context,
                    child: Container(
                      width: double.infinity,

                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 24, right: 24, ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:  105.sp),
                                  child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,fit: BoxFit.fill,),
                                ),
                                Text(whatIsExpenseRatio,
                                    style: textTheme().titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 21.sp,
                                        color: setColor(light: lightTextColor, dark: darkTextColor))),
                                const SizedBox(height: 16),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Dot(dotSize: 20, dotColor: blackColor),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                          AppLocalizations.of(context)!.the_expense_ratio_is_the_annual_maintenance,
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.0.sp,
                                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Dot(dotSize: 20, dotColor: blackColor),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                          AppLocalizations.of(context)!.a_good_expense_ratio_from_the,
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.0.sp,
                                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  // AppLocalizations.of(context)!.an_expense_ratio_greater_than,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Dot(dotSize: 20, dotColor: blackColor),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text("lsjn",
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.0.sp,
                                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 14, right: 14, ),
                            child: CommonElevatedButton(
                              text: okay,
                              onPressed: () => Navigator.pop(context),
                              backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                              borderRadius: 16,
                              showBorder: false,
                              textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                            ),
                          ),
                          SizedBox(height: 24.sp,)
                        ],
                      ),
                    ));
              },
            ),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            CustomListTile(
              firstKey: minLumpSumInvestmentAmount,
              firstValue: '₹${fundDetailData.minLumpsum?.value?.toStringAsFixed(2) ?? ""}',
              secondKey: lockInPeriod,
              secondValue: '${fundDetailData.lockInPeriod?.value.toString()} ${AppLocalizations.of(context)!.year}',
              secondInfoButton: true,
              secondButtonOnTap: () {
                commonMutualFundsBottomSheet(
                    showTitle: false,
                    context,
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 24,right: 24),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:  105.sp),
                                  child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,fit: BoxFit.fill,),
                                ),
                                Text(whatIsLockInPeriod,
                                    style: textTheme().titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 21.sp,
                                        color: setColor(light: lightTextColor, dark: darkTextColor))),
                                const SizedBox(height: 8),
                                Text(
                                    AppLocalizations.of(context)!.a_lock_in_period_means_you_can_withdraw_your_money,

                                    style: textTheme().bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14.0.sp,
                                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 14,right: 14),
                            child: CommonElevatedButton(
                                text: okay,
                                onPressed: () => Navigator.pop(context),
                                backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                                borderRadius: 16,
                                showBorder: false,
                                textColor: setColor(light: lightFillBackground, dark: darkFillCTA)),
                          ),
                          SizedBox(height: 24.sp,)
                        ],
                      ),
                    ));
              },
            ),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            CustomListTile(
              firstKey: AppLocalizations.of(context)!.fund_benchmark,
              firstValue: fundDetailData.benchmarkName?.value ?? "",
              secondKey: '',
              secondValue: '',
              firstInfoButton: fundDetailData.benchmarkName != null ? true : false,
              firstButtonOnTap: () {
                commonMutualFundsBottomSheet(
                    showTitle: false,
                    context,
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
                            child: Column(
                              children: [
                                SizedBox(height: 8.sp),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:  105.sp),
                                  child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,fit: BoxFit.fill,),
                                ),
                                SizedBox(height: 24.sp),
                                Text(whatIsBenchmark,
                                    textAlign: TextAlign.center,
                                    style: textTheme().displayLarge?.copyWith(
                                      fontSize: 21.sp,
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FontStyle.normal,
                                    )),
                                SizedBox(height: 16.sp),
                                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Dot(dotSize: 20, dotColor: blackColor),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: MyText(
                                        title:
                                        AppLocalizations.of(context)!.a_benchmark_is_an_index_against_which_a_mutual_fund,
                                        color: setColor(light: hintInfotextColorLight, dark: hintInfotextColorDark)),
                                  )
                                ]),
                                const SizedBox(height: 10),
                                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Dot(dotSize: 20, dotColor: blackColor),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: MyText(
                                      title:
                                      AppLocalizations.of(context)!.example_the_nifty_50_is_a_benchmark_against_which_many,
                                      color: setColor(light: hintInfotextColorLight, dark: hintInfotextColorDark),
                                    ),
                                  )
                                ]),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 14.sp, right: 14.sp),
                            child: CommonElevatedButton(
                                text: okay,
                                onPressed: () => Navigator.pop(context),
                                backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                                borderRadius: 16,
                                showBorder: false,
                                textColor: setColor(light: lightFillBackground, dark: darkFillCTA)),
                          )
                        ],
                      ),
                    ));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class OverViewDividendDetail extends StatelessWidget {
  final OverViewFundDetailVM value;

  const OverViewDividendDetail({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final fundDetailData = value.getFundDetailOverviewData.data!.dividendDetails?.first;
    var tempValue = fundDetailData?.divpayout?.value;
    bool isNegative = false;
    bool isEmpty = false;
    print("============tempValue");
    print(tempValue.toString().length);
    try {
      if (tempValue == '-') {
        print("============tempValue1");
        isEmpty = true;
      }else if (int.parse(tempValue) < 0) {
        print("============tempValue2");
        isNegative = true;
      }
    } catch (e) {
      print('error assign fund val: $e');
    }
    print('tempValue: $tempValue');
    print('isNegative: $isNegative');
    return CustomExpansionTile(
      key: ValueKey("expansionTile"),
      isExpanded: value.isExpandableDividends,
      title: AppLocalizations.of(context)!.dividends_details,
      expandButtonOnTap: () {
        value.updateDividendExpandable();
      },
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        margin: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
            color: setColor(light: lightCardColor, dark: darkCardColor),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff061058).withOpacity(0.1),
                offset: const Offset(0, 2),
                blurRadius: 16,
                spreadRadius: 0,
              ),
            ],
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Text(dividendReturns,
                  style: textTheme().bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.0.sp,
                      color: setColor(light: lightTextColor, dark: darkTextColor))),
              const SizedBox(width: 5),
              !isEmpty
                  ? SvgPicture.asset(
                      !isNegative
                          ? Assets.packages_mf_flutter_icons_mutual_funds_upload_button_svg
                          : Assets.packages_mf_flutter_icons_mutual_funds_download_icon_svg,
                      height: 20,
                      width: 20)
                  : SizedBox()
              //  CustomPaint(size: Size(16, (16 * 1.0625).toDouble()), painter: DownloadCustomPainter())
            ]),
            const SizedBox(height: 5),
            Text(AppLocalizations.of(context)!.this_mutual_fund_does_not,
                style: textTheme().bodyMedium?.copyWith(
                    fontSize: 14.0.sp, color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
            const SizedBox(height: 10),
            Divider(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                thickness: 1),
            const SizedBox(height: 10),
            CustomListTile(
              firstKey: lastDividendPayout,
              firstValue: '₹${fundDetailData?.divpayout?.value.toString() ?? ''}',
              secondKey: dividendYield,
              secondValue: '${fundDetailData?.divyield?.value ?? ''}%',
              secondInfoButton: true,
              secondButtonOnTap: () {
                commonMutualFundsBottomSheet(
                    showTitle: false,
                    context,
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
                            child: Column(
                              children: [
                                SizedBox(height: 8.sp),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:  105.sp),
                                  child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,fit: BoxFit.fill,),
                                ),
                                SizedBox(height: 24.sp),
                                Text(whatIsDividendYield,
                                    style: textTheme().titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 21.sp,
                                        color: setColor(light: lightTextColor, dark: darkTextColor))),
                                const SizedBox(height: 8),
                                Text(
                                    AppLocalizations.of(context)!.dividend_yield_is_the_percentage_a_company_pays,
                                    textAlign: TextAlign.center,
                                    style: textTheme().bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14.0.sp,
                                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 14.sp, right: 14.sp),
                            child: CommonElevatedButton(
                                text: okay,
                                onPressed: () => Navigator.pop(context),
                                backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                                borderRadius: 16,
                                showBorder: false,
                                textColor: setColor(light: lightFillBackground, dark: darkFillCTA)),
                          ),
                          SizedBox(height: 24.sp,)
                        ],
                      ),
                    ));
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class OverViewFundManager extends StatelessWidget {
  final OverViewFundDetailVM value;

  const OverViewFundManager({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final fundDetailData = value.getFundDetailOverviewData.data!.fundManager;
    return CustomExpansionTile(
      key: ValueKey("expansionTile"),
      isExpanded: value.isExpandableFundManager,
      title: AppLocalizations.of(context)!.fund_managers,
      expandButtonOnTap: () {
        value.updateFundManagerExpandable();
      },
      body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          margin: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
              color: setColor(light: lightCardColor, dark: darkCardColor),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff061058).withOpacity(0.1),
                  offset: const Offset(0, 2),
                  blurRadius: 16,
                  spreadRadius: 0,
                ),
              ],
              borderRadius: BorderRadius.circular(16)),
          child: ListView.separated(
              padding: const EdgeInsets.all(0),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(fundDetailData[index].fundManager?.value ?? '',
                                style: textTheme().titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14.0.sp,
                                    color: setColor(light: lightTextColor, dark: darkTextColor))),
                            const SizedBox(height: 5),
                            Text(
                                '${DateFormatter.formatMonthYearString(fundDetailData[index].startDate?.value ?? '')} - ${DateFormatter.formatMonthYearString(fundDetailData[index].toDate?.value ?? '')}',
                                style: textTheme().bodyMedium?.copyWith(
                                    fontSize: 12.0.sp,
                                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                          ],
                        ),
                      ),
                      InkWell(
                        key: const ValueKey('know more'),
                        onTap: () {
                          commonMutualFundsBottomSheet(
                              showTitle: false,
                              title: fundDetailData[index].fundManager?.value.toString() ?? '',
                              titleTextSize: 21.sp,
                              context,
                              child: Container(
                                width: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 24, right: 24, ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(fundDetailData[index].fundManager?.value ?? '',
                                              style: textTheme()
                                                  .titleMedium
                                                  ?.copyWith(fontWeight: FontWeight.w800, fontSize: 21.sp)),
                                          const SizedBox(height: 20),
                                          Text(education,
                                              style: textTheme().bodyMedium?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.0.sp,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor))),
                                          const SizedBox(height: 8),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                  padding: EdgeInsets.only(left: 8, right: 8.0),
                                                  child: Dot(
                                                      dotColor:
                                                          setColor(light: lightTextColor, dark: lightTextColor))),
                                              Flexible(
                                                child: Text(
                                                    (fundDetailData[index].educationProfile?.value ?? '-')
                                                        .toString()
                                                        .trim(),
                                                    style: textTheme().bodyMedium?.copyWith(
                                                        color: setColor(
                                                            light: lightBodyTextColor, dark: darkBodyTextColor))),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Divider(
                                              color: setColor(
                                                  light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                                              thickness: 1),
                                          const SizedBox(height: 15),
                                          Text(experience,
                                              style: textTheme().bodyMedium?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.0.sp,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor))),
                                          const SizedBox(height: 8),
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                  padding: EdgeInsets.only(left: 8, right: 8.0),
                                                  child: Dot(
                                                      dotColor:
                                                          setColor(light: lightTextColor, dark: lightTextColor))),
                                              Flexible(
                                                child: Text(
                                                    (fundDetailData[index].fundProfile!.value ?? '-')
                                                        .toString()
                                                        .trim(),
                                                    style: textTheme().bodyMedium?.copyWith(
                                                        color: setColor(
                                                            light: lightBodyTextColor, dark: darkBodyTextColor))),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Divider(
                                              color: setColor(
                                                  light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                                              thickness: 1),
                                          const SizedBox(height: 15),
                                          Text(alsoManagesTheseSchemes,
                                              style: textTheme().bodyMedium?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.0.sp,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor))),
                                          const SizedBox(height: 8),
                                          ListView.builder(
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemCount: fundDetailData[index].otherSchemesManaged?.value?.length,
                                            shrinkWrap: true,
                                            itemBuilder: (context, newIndex) => InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) => FundDetailScreen(
                                                            appreciateId: fundDetailData[index]
                                                                    .otherSchemesManaged
                                                                    ?.value?[newIndex]
                                                                    .id ??
                                                                '',
                                                            isLastScreen: false)));
                                              },
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                          fundDetailData[index]
                                                                  .otherSchemesManaged!
                                                                  .value![newIndex]
                                                                  .schemeName ??
                                                              '',
                                                          maxLines: 5,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                              color: setColor(
                                                                  light: lightBodyTextColor,
                                                                  dark: darkBodyTextColor))),
                                                    ),
                                                    SvgPicture.asset(
                                                      Assets
                                                          .packages_mf_flutter_icons_mutual_funds_forward_icon_svg,
                                                      colorFilter: ColorFilter.mode(
                                                          setColor(
                                                              light: lightPrimaryIconColor,
                                                              dark: darkPrimaryIconColor),
                                                          BlendMode.srcIn),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            // trailing: SvgPicture.asset(
                                            //   Assets.packages_mf_flutter_icons_mutual_funds_forward_icon_svg,
                                            //   colorFilter: ColorFilter.mode(
                                            //       setColor(
                                            //           light: lightPrimaryIconColor,
                                            //           dark: darkPrimaryIconColor),
                                            //       BlendMode.srcIn),
                                            // )
                                            // )
                                          ),
                                          const SizedBox(height: 20),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 14, right: 14, ),
                                      child: CommonElevatedButton(
                                          text: okay,
                                          onPressed: () => Navigator.pop(context),
                                          showBorder: false,
                                          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                                          textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                                          borderRadius: 16),
                                    ),
                                    SizedBox(height: 24.sp,)
                                  ],
                                ),
                              ));
                        },
                        child: Text(knowMore,
                            style: textTheme().bodyMedium?.copyWith(
                                fontSize: 14.0.sp,
                                color: setColor(light: lightTitleColor, dark: darkTitleColor))),
                      ),
                    ],
                  ),
              separatorBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Divider(
                      color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                      thickness: 1),
                );
              },
              itemCount: fundDetailData!.length)),
    );
  }
}
