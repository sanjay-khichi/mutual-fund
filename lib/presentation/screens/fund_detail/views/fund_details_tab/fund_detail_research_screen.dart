import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/common_expansion_tile.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/common_single_tile.dart';
import 'package:mf_flutter/presentation/common/dot_with_value.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_holding_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/get_activity_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/research_fund_detail_vm.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class FundDetailResearchScreen extends StatefulWidget {
  final String appreciateId;
  final FundDetailOverviewModel fundDetailOverviewModel;
  final FundDataResponse fundDataResponse;
  final GetActivityDataResponse getActivityDataResponse;

  const FundDetailResearchScreen(
      {super.key,
      required this.appreciateId,
      required this.fundDetailOverviewModel,
      required this.fundDataResponse,
      required this.getActivityDataResponse});

  @override
  State<FundDetailResearchScreen> createState() => _FundDetailResearchScreenState();
}

class _FundDetailResearchScreenState extends State<FundDetailResearchScreen> {
  late ResearchFundDetailVM researchFundDetailVM;
  bool loading = true;

  @override
  void initState() {
    researchFundDetailVM = ResearchFundDetailVM();
    getResearchApi();
    super.initState();
    MixPanel.mixpanelTrack('view fund detail research tab', true, 'fund detail screen');
  }

  void getResearchApi() async {
    await researchFundDetailVM.fetchFundDetailResearchData(
        companyId: widget.appreciateId, companyIdType: 'appreciate_id');
    await researchFundDetailVM.fetchResearchData(
        companyId: widget.appreciateId, companyIdType: 'appreciate_id');
    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ResearchFundDetailVM>(
      create: (_) => researchFundDetailVM,
      builder: (context, child) => Consumer<ResearchFundDetailVM>(builder: (context, value, child) {
        if (loading) {
          return Padding(
              padding: const EdgeInsets.only(top: 100),
              child: SizedBox(
                height: 200,
                child: Center(
                    child: CircularProgressIndicator.adaptive(
                        backgroundColor: setColor(light: lightPrimary, dark: darkPrimary))),
              ));
        } else {
          return CommonResponse(
              responseData: value.researchResponse,
              shimmerEffect: SizedBox.shrink(),
              padding: EdgeInsets.only(top: 100),
              child: SingleChildScrollView(
                  child: Container(
                color: setColor(light: lightCardColor, dark: darkCardColor),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: CustomExpansionTile(
                            key: ValueKey("expansionTile"),
                            isExpanded: value.isExpandedAssetAllocation,
                            expandButtonOnTap: () {
                              value.updateExpansionAssetAllocation();
                            },
                            title: assetAlloc,
                            body: Column(children: [
                              CommonResponse(
                                responseData: value.fundDetailResearchResponse,
                                noDataWidget: SizedBox.shrink(),
                                shimmerEffect: SizedBox.shrink(),
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width,
                                  padding: const EdgeInsets.all(12),
                                  margin: const EdgeInsets.only(top: 15),
                                  decoration: BoxDecoration(
                                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                    borderRadius: BorderRadius.circular(16),
                                    // boxShadow: [
                                    //   BoxShadow(
                                    //     color: greyColor.withOpacity(0.5),
                                    //     blurRadius: 12,
                                    //     offset: const Offset(0, 0),
                                    //   ),
                                    // ]
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.symmetric(horizontal: 5),
                                        decoration: BoxDecoration(
                                            color: setColor(light: lightCardColor, dark: darkCardColor),
                                            borderRadius: BorderRadius.circular(16),
                                            border: Border.all(
                                              color: setColor(
                                                  light: lightPrimaryDividerColor,
                                                  dark: darkPrimaryDividerColor),
                                            )),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Opacity(
                                              opacity: (value.fundDetailResearchResponse.data?.equity?.value
                                                              ?.toDouble() ??
                                                          0.0) !=
                                                      0.0
                                                  ? 1
                                                  : 0.3,
                                              child: customTab(
                                                  dotBackgroundColor: equityColor,
                                                  dotBorderColor: setColor(light: buttonColor, dark: buttonColorDark),
                                                  name: AppLocalizations.of(context)!.equity,
                                                  percentValue: (value.fundDetailResearchResponse.data?.equity
                                                              ?.value ==
                                                          null)
                                                      ? ''
                                                      : "+${value.fundDetailResearchResponse.data?.equity?.value!.toStringAsFixed(2) ?? ''}%",
                                                  selected: value.selectedTab == 0,
                                                  onTap: () {
                                                    double equityValue = value
                                                            .fundDetailResearchResponse.data?.equity?.value
                                                            ?.toDouble() ??
                                                        0.0;
                                                    if (equityValue != 0.0) {
                                                      value.updateTabValue(0);
                                                    }
                                                  }),
                                            ),
                                            Opacity(
                                              opacity: (value.fundDetailResearchResponse.data?.debt?.value
                                                              ?.toDouble() ??
                                                          0.0) !=
                                                      0.0
                                                  ? 1
                                                  : 0.3,
                                              child: customTab(
                                                  dotBackgroundColor: debtColor,
                                                  dotBorderColor: debtBorderColor,
                                                  name: AppLocalizations.of(context)!.debt,
                                                  percentValue: (value
                                                              .fundDetailResearchResponse.data?.debt!.value ==
                                                          null)
                                                      ? ''
                                                      : "+${value.fundDetailResearchResponse.data?.debt?.value!.toStringAsFixed(2) ?? ''}%",
                                                  selected: value.selectedTab == 1,
                                                  onTap: () {
                                                    if (value.fundDetailResearchResponse.data?.debt!.value !=
                                                            null &&
                                                        value.fundDetailResearchResponse.data?.debt!.value
                                                                .toStringAsFixed(2) ==
                                                            '0.00') {
                                                    } else {
                                                      value.updateTabValue(1);
                                                    }
                                                  }),
                                            ),
                                            Opacity(
                                              opacity: 0.3,
                                              child: customTab(
                                                  dotBackgroundColor: otherColor,
                                                  dotBorderColor: otherBorderColor,
                                                  name: AppLocalizations.of(context)!.other,
                                                  percentValue: (value.fundDetailResearchResponse.data
                                                              ?.others!.value ==
                                                          null)
                                                      ? ''
                                                      : "${value.fundDetailResearchResponse.data?.others?.value!.toStringAsFixed(2) ?? ''}%",
                                                  selected: value.selectedTab == 2,
                                                  onTap: () {
                                                    // value.updateTabValue(2);
                                                  }),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      if (value.fundDetailResearchResponse.data != null)
                                        CustomLinearIndicator(
                                            equityPercentage: double.parse(value
                                                .fundDetailResearchResponse.data!.equity!.value!
                                                .toString()),
                                            debtPercentage: double.parse(value
                                                .fundDetailResearchResponse.data!.debt!.value!
                                                .toString()),
                                            otherPercentage: double.parse(value
                                                .fundDetailResearchResponse.data!.others!.value!
                                                .toString())),
                                    ],
                                  ),
                                ),
                              ),
                              CommonResponse(
                                responseData: value.researchResponse,
                                child: Opacity(
                                  opacity: value.selectedTab == 2 ? 0.3 : 1,
                                  child: (value.researchResponse.data?.equity == null)
                                      ? const SizedBox.shrink()
                                      : Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            value.fundHoldData()!.fundHoldings!.isEmpty
                                                ? const SizedBox.shrink()
                                                : Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      const SizedBox(height: 20),
                                                      Align(
                                                          alignment: Alignment.topLeft,
                                                          child: Text(fundHoldings,
                                                              style: textTheme().bodyMedium?.copyWith(
                                                                  fontWeight: FontWeight.w600,
                                                                  fontSize: 14.0.sp,
                                                                  color: setColor(
                                                                      light: lightTextColor,
                                                                      dark: darkTextColor)))),
                                                      Container(
                                                        width: MediaQuery.sizeOf(context).width,
                                                        padding: const EdgeInsets.only(
                                                            left: 15, right: 15, bottom: 20, top: 10),
                                                        margin: const EdgeInsets.only(top: 20),
                                                        decoration: BoxDecoration(
                                                          color: setColor(
                                                              light: lightFillBackground,
                                                              dark: darkFillBackground),
                                                          borderRadius: BorderRadius.circular(16),
                                                          // boxShadow: [
                                                          //   BoxShadow(
                                                          //     color: greyColor.withOpacity(0.5),
                                                          //     blurRadius: 12,
                                                          //     offset: const Offset(0, 0),
                                                          //   ),
                                                          // ]
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            const SizedBox(height: 10),
                                                            ListView.builder(
                                                                shrinkWrap: true,
                                                                padding: const EdgeInsets.all(0),
                                                                physics: const NeverScrollableScrollPhysics(),
                                                                itemBuilder: (context, index) => Column(
                                                                      children: [
                                                                        SingleListTile(
                                                                          singleKey: value
                                                                                  .fundHoldData()
                                                                                  ?.fundHoldings?[index]
                                                                                  .holdingName
                                                                                  ?.value ??
                                                                              '',
                                                                          singleValue:
                                                                              '${value.fundHoldData()?.fundHoldings?[index].percentage?.value?.toStringAsFixed(2) ?? ''}%',
                                                                        ),
                                                                        value
                                                                                    .fundHoldData()
                                                                                    ?.fundHoldings
                                                                                    ?.length ==
                                                                                1
                                                                            ? SizedBox(
                                                                                height: 6,
                                                                              )
                                                                            : Padding(
                                                                                padding: const EdgeInsets
                                                                                    .symmetric(vertical: 8),
                                                                                child: Divider(
                                                                                    color: setColor(
                                                                                        light:
                                                                                            lightPrimaryDividerColor,
                                                                                        dark:
                                                                                            darkPrimaryDividerColor),
                                                                                    thickness: 1),
                                                                              )
                                                                      ],
                                                                    ),
                                                                itemCount: value
                                                                    .fundHoldData()
                                                                    ?.fundHoldings
                                                                    ?.length),
                                                            if ((value
                                                                        .fundHoldData()
                                                                        ?.fundHoldingsCount
                                                                        ?.value ??
                                                                    0) >=
                                                                4)
                                                              InkWell(
                                                                  key: ValueKey("view_all_fund_holdings"),
                                                                  onTap: () {
                                                                    value
                                                                        .fetchFundHoldingData(
                                                                            companyIdType: 'appreciate_id',
                                                                            companyId: widget.appreciateId,
                                                                            assetType: value.selectedTab == 0
                                                                                ? AppLocalizations.of(context)!.equity_lowercase
                                                                                : AppLocalizations.of(context)!.debt_lowercase)
                                                                        .then((val) {
                                                                      if (val.status ?? false) {
                                                                        commonBottomSheet(
                                                                            title:
                                                                                "${AppLocalizations.of(context)!.fund_holdings} (${value.fundHoldData()?.fundHoldingsCount?.value})",
                                                                            showTitle: true,
                                                                            titleTextSize: 18,
                                                                            bgColor: setColor(
                                                                                light: lightCardColor,
                                                                                dark: darkCardColor),
                                                                            context,
                                                                            child: Expanded(
                                                                              child: Container(
                                                                                width: double.infinity,
                                                                                padding:
                                                                                    const EdgeInsets.only(
                                                                                        left: 20,
                                                                                        right: 20,
                                                                                        bottom: 16),
                                                                                child: ListView.separated(
                                                                                  shrinkWrap: true,
                                                                                  itemBuilder:
                                                                                      (context, index) {
                                                                                    FundHoldingData?
                                                                                        fundHoldData;
                                                                                    if (value.selectedTab ==
                                                                                        0) {
                                                                                      fundHoldData = value
                                                                                          .equityFundHoldingResponse
                                                                                          .data?[index];
                                                                                    } else {
                                                                                      fundHoldData = value
                                                                                          .debtFundHoldingResponse
                                                                                          .data?[index];
                                                                                    }
                                                                                    return SingleListTile(
                                                                                        singleKey: fundHoldData
                                                                                                ?.holdingName
                                                                                                ?.value ??
                                                                                            '',
                                                                                        singleValue:
                                                                                            '${formatPercent(fundHoldData?.percentage?.value)}%');
                                                                                  },
                                                                                  separatorBuilder:
                                                                                      (BuildContext context,
                                                                                          int index) {
                                                                                    return Padding(
                                                                                      padding:
                                                                                          const EdgeInsets
                                                                                              .symmetric(
                                                                                              vertical: 8),
                                                                                      child: Divider(
                                                                                          color: setColor(
                                                                                              light:
                                                                                                  lightPrimaryDividerColor,
                                                                                              dark:
                                                                                                  darkPrimaryDividerColor),
                                                                                          thickness: 1),
                                                                                    );
                                                                                  },
                                                                                  itemCount: value.selectedTab ==
                                                                                          0
                                                                                      ? value
                                                                                          .equityFundHoldingResponse
                                                                                          .data!
                                                                                          .length
                                                                                      : value
                                                                                          .debtFundHoldingResponse
                                                                                          .data!
                                                                                          .length,
                                                                                ),
                                                                              ),
                                                                            ));
                                                                      } else {}
                                                                    });
                                                                  },
                                                                  child: value.isLoading
                                                                      ? CircularProgressIndicator.adaptive(
                                                                          backgroundColor: setColor(
                                                                              light: lightPrimary,
                                                                              dark: darkPrimary))
                                                                      : Text(
                                                                          'view all (${value.fundHoldData()?.fundHoldingsCount?.value})',
                                                                          style: textTheme()
                                                                              .bodyMedium
                                                                              ?.copyWith(
                                                                                  fontSize: 14.0.sp,
                                                                                  color: setColor(
                                                                                      light: lightTitleColor,
                                                                                      dark: darkTitleColor))))
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                            if (value.selectedTab == 0)
                                              value.researchResponse.data!.equity!.sectorData!.sectorDetails!
                                                      .isEmpty
                                                  ? const SizedBox.shrink()
                                                  : Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        const SizedBox(height: 20),
                                                        Align(
                                                            alignment: Alignment.topLeft,
                                                            child: Text(sectors,
                                                                style: textTheme().bodyMedium?.copyWith(
                                                                    fontWeight: FontWeight.w600,
                                                                    fontSize: 14.0.sp,
                                                                    color: setColor(
                                                                        light: lightTextColor,
                                                                        dark: darkTextColor)))),
                                                        Container(
                                                          width: MediaQuery.sizeOf(context).width,
                                                          padding: const EdgeInsets.symmetric(
                                                              horizontal: 15, vertical: 20),
                                                          margin: const EdgeInsets.only(top: 20),
                                                          decoration: BoxDecoration(
                                                            color: setColor(
                                                                light: lightFillBackground,
                                                                dark: darkFillBackground),
                                                            borderRadius: BorderRadius.circular(16),
                                                            // boxShadow: [
                                                            //   BoxShadow(
                                                            //     color: greyColor.withOpacity(0.5),
                                                            //     blurRadius: 12,
                                                            //     offset: const Offset(0, 0),
                                                            //   ),
                                                            // ]
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              ListView.builder(
                                                                  shrinkWrap: true,
                                                                  padding: const EdgeInsets.all(0),
                                                                  physics:
                                                                      const NeverScrollableScrollPhysics(),
                                                                  itemBuilder: (context, index) => Column(
                                                                        children: [
                                                                          SingleListTile(
                                                                              singleKey: value
                                                                                      .researchResponse
                                                                                      .data
                                                                                      ?.equity
                                                                                      ?.sectorData!
                                                                                      .sectorDetails?[index]
                                                                                      .holdingName
                                                                                      ?.value ??
                                                                                  '',
                                                                              singleValue: (value
                                                                                              .researchResponse
                                                                                              .data
                                                                                              ?.equity
                                                                                              ?.sectorData!
                                                                                              .sectorDetails?[
                                                                                                  index]
                                                                                              .percentage
                                                                                              ?.value !=
                                                                                          null &&
                                                                                      value
                                                                                              .researchResponse
                                                                                              .data
                                                                                              ?.equity
                                                                                              ?.sectorData!
                                                                                              .sectorDetails?[
                                                                                                  index]
                                                                                              .percentage
                                                                                              ?.value !=
                                                                                          '-')
                                                                                  ? '${value.researchResponse.data?.equity?.sectorData!.sectorDetails?[index].percentage?.value!.toStringAsFixed(2) ?? ''}%'
                                                                                  : ''),
                                                                          value
                                                                                      .researchResponse
                                                                                      .data
                                                                                      ?.equity
                                                                                      ?.sectorData!
                                                                                      .sectorDetails
                                                                                      ?.length ==
                                                                                  1
                                                                              ? SizedBox(
                                                                                  height: 8,
                                                                                )
                                                                              : Padding(
                                                                                  padding: const EdgeInsets
                                                                                      .symmetric(vertical: 8),
                                                                                  child: Divider(
                                                                                      color: setColor(
                                                                                          light:
                                                                                              lightPrimaryDividerColor,
                                                                                          dark:
                                                                                              darkPrimaryDividerColor),
                                                                                      thickness: 1),
                                                                                )
                                                                        ],
                                                                      ),
                                                                  itemCount: value
                                                                      .researchResponse
                                                                      .data
                                                                      ?.equity
                                                                      ?.sectorData!
                                                                      .sectorDetails
                                                                      ?.length),
                                                              if ((value
                                                                          .researchResponse
                                                                          .data
                                                                          ?.equity
                                                                          ?.sectorData!
                                                                          .sectorTotalCount!
                                                                          .value ??
                                                                      0) >=
                                                                  4)
                                                                InkWell(
                                                                    key: ValueKey("view_all0"),
                                                                    onTap: () {
                                                                      value
                                                                          .fetchSectorDetailData(
                                                                              companyIdType: 'appreciate_id',
                                                                              companyId: widget.appreciateId)
                                                                          .then((val) {
                                                                        if (val.status ?? false) {
                                                                          commonBottomSheet(
                                                                              title:
                                                                                  "$sectors (${value.sectorResponse.data?.length})",
                                                                              titleTextSize: 18,
                                                                              showTitle: true,
                                                                              bgColor: setColor(
                                                                                  light: lightCardColor,
                                                                                  dark: darkCardColor),
                                                                              context,
                                                                              child: Expanded(
                                                                                child: Container(
                                                                                  width: double.infinity,
                                                                                  padding:
                                                                                      const EdgeInsets.only(
                                                                                          left: 20,
                                                                                          right: 20,
                                                                                          bottom: 16),
                                                                                  child: ListView.separated(
                                                                                      shrinkWrap: true,
                                                                                      itemBuilder:
                                                                                          (context, index) {
                                                                                        final sectorData =
                                                                                            value
                                                                                                .sectorResponse
                                                                                                .data?[index];
                                                                                        print(
                                                                                            "======sectorData?.percentage?.value");
                                                                                        print(sectorData
                                                                                            ?.percentage
                                                                                            ?.value);
                                                                                        return SingleListTile(
                                                                                            singleKey: sectorData
                                                                                                    ?.holdingName
                                                                                                    ?.value ??
                                                                                                '',
                                                                                            singleValue: sectorData
                                                                                                        ?.percentage
                                                                                                        ?.value
                                                                                                        .runtimeType ==
                                                                                                    String
                                                                                                ? "0%"
                                                                                                : '${sectorData?.percentage?.value?.toStringAsFixed(2) ?? ''}%');
                                                                                      },
                                                                                      itemCount: value
                                                                                          .sectorResponse
                                                                                          .data!
                                                                                          .length,
                                                                                      separatorBuilder:
                                                                                          (BuildContext
                                                                                                  context,
                                                                                              int index) {
                                                                                        return Padding(
                                                                                          padding:
                                                                                              const EdgeInsets
                                                                                                  .symmetric(
                                                                                                  vertical:
                                                                                                      8),
                                                                                          child: Divider(
                                                                                              color: setColor(
                                                                                                  light:
                                                                                                      lightPrimaryDividerColor,
                                                                                                  dark:
                                                                                                      darkPrimaryDividerColor),
                                                                                              thickness: 1),
                                                                                        );
                                                                                      }),
                                                                                ),
                                                                              ));
                                                                        }
                                                                      });
                                                                    },
                                                                    child: value.isSectorLoading
                                                                        ? CircularProgressIndicator.adaptive(
                                                                            backgroundColor: setColor(
                                                                                light: lightPrimary,
                                                                                dark: darkPrimary))
                                                                        : Text(
                                                                            'view all (${value.researchResponse.data?.equity?.sectorData!.sectorTotalCount?.value})',
                                                                            style: textTheme()
                                                                                .bodyMedium
                                                                                ?.copyWith(
                                                                                    fontSize: 14.0.sp,
                                                                                    color: setColor(
                                                                                        light:
                                                                                            lightTitleColor,
                                                                                        dark:
                                                                                            darkTitleColor))))
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                            if (value.selectedTab == 1)
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(height: 20),
                                                  Align(
                                                      alignment: Alignment.topLeft,
                                                      child: Text(instruments,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 14.0.sp,
                                                              color: setColor(
                                                                  light: lightTextColor,
                                                                  dark: darkTextColor)))),
                                                  Container(
                                                    width: MediaQuery.sizeOf(context).width,
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 15, vertical: 20),
                                                    margin: const EdgeInsets.only(top: 20),
                                                    decoration: BoxDecoration(
                                                      color: setColor(
                                                          light: lightFillBackground,
                                                          dark: darkFillBackground),
                                                      borderRadius: BorderRadius.circular(16),
                                                      // boxShadow: [
                                                      //   BoxShadow(
                                                      //     color: greyColor.withOpacity(0.5),
                                                      //     blurRadius: 12,
                                                      //     offset: const Offset(0, 0),
                                                      //   ),
                                                      // ]
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        const SizedBox(height: 10),
                                                        ListView.builder(
                                                            shrinkWrap: true,
                                                            padding: const EdgeInsets.all(0),
                                                            physics: const NeverScrollableScrollPhysics(),
                                                            itemBuilder: (context, index) => Column(
                                                                  children: [
                                                                    SingleListTile(
                                                                      singleKey: value
                                                                              .researchResponse
                                                                              .data
                                                                              ?.debt
                                                                              ?.instrumentData!
                                                                              .debtInstruments?[index]
                                                                              .holdingName
                                                                              ?.value ??
                                                                          '',
                                                                      singleValue:
                                                                          '${value.researchResponse.data?.debt?.instrumentData!.debtInstruments?[index].percentage?.value?.toStringAsFixed(2) ?? ''}%',
                                                                    ),
                                                                    value
                                                                                .researchResponse
                                                                                .data
                                                                                ?.debt
                                                                                ?.instrumentData!
                                                                                .debtInstruments
                                                                                ?.length ==
                                                                            1
                                                                        ? SizedBox(
                                                                            height: 8,
                                                                          )
                                                                        : Padding(
                                                                            padding:
                                                                                const EdgeInsets.symmetric(
                                                                                    vertical: 8),
                                                                            child: Divider(
                                                                                color: setColor(
                                                                                    light:
                                                                                        lightPrimaryDividerColor,
                                                                                    dark:
                                                                                        darkPrimaryDividerColor),
                                                                                thickness: 1),
                                                                          )
                                                                  ],
                                                                ),
                                                            itemCount: value.researchResponse.data?.debt
                                                                ?.instrumentData!.debtInstruments?.length),
                                                        if ((value
                                                                    .researchResponse
                                                                    .data
                                                                    ?.debt
                                                                    ?.instrumentData!
                                                                    .debtInstrumentsCount
                                                                    ?.value ??
                                                                0) >=
                                                            4)
                                                          InkWell(
                                                              key: ValueKey("view_all_instrument"),
                                                              onTap: () {
                                                                value
                                                                    .fetchInstrumentData(
                                                                        companyIdType: 'appreciate_id',
                                                                        companyId: widget.appreciateId)
                                                                    .then((val) {
                                                                  if (val.status ?? false) {
                                                                    commonBottomSheet(
                                                                        title:
                                                                            "$instruments (${value.instrumentsResponse.data?.length})",
                                                                        titleTextSize: 18,
                                                                        showTitle: true,
                                                                        bgColor: setColor(
                                                                            light: lightCardColor,
                                                                            dark: darkCardColor),
                                                                        context,
                                                                        child: Container(
                                                                          width: double.infinity,
                                                                          padding: const EdgeInsets.only(
                                                                              left: 20,
                                                                              right: 20,
                                                                              bottom: 16),
                                                                          child: ListView.separated(
                                                                            shrinkWrap: true,
                                                                            physics:
                                                                                const NeverScrollableScrollPhysics(),
                                                                            itemBuilder: (context, index) {
                                                                              final sectorData = value
                                                                                  .instrumentsResponse
                                                                                  .data?[index];
                                                                              return SingleListTile(
                                                                                  singleKey: sectorData
                                                                                          ?.holdingName
                                                                                          ?.value ??
                                                                                      '',
                                                                                  singleValue:
                                                                                      '${sectorData?.percentage?.value?.toStringAsFixed(2) ?? ''}%');
                                                                            },
                                                                            itemCount: value
                                                                                .instrumentsResponse
                                                                                .data!
                                                                                .length,
                                                                            separatorBuilder:
                                                                                (BuildContext context,
                                                                                    int index) {
                                                                              return Padding(
                                                                                padding: const EdgeInsets
                                                                                    .symmetric(vertical: 8),
                                                                                child: Divider(
                                                                                    color: setColor(
                                                                                        light:
                                                                                            lightPrimaryDividerColor,
                                                                                        dark:
                                                                                            darkPrimaryDividerColor),
                                                                                    thickness: 1),
                                                                              );
                                                                            },
                                                                          ),
                                                                        ));
                                                                  }
                                                                });
                                                              },
                                                              child: value.isInstrumentsLoading
                                                                  ? CircularProgressIndicator.adaptive(
                                                                      backgroundColor: setColor(
                                                                          light: lightPrimary,
                                                                          dark: darkPrimary))
                                                                  : Text(
                                                                      '${AppLocalizations.of(context)!.view_all} (${value.researchResponse.data?.debt?.instrumentData!.debtInstrumentsCount?.value})',
                                                                      style: textTheme().bodyMedium?.copyWith(
                                                                          fontSize: 14.0.sp,
                                                                          color: setColor(
                                                                              light: lightTitleColor,
                                                                              dark: darkTitleColor))))
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              )
                                          ],
                                        ),
                                ),
                              )
                            ]))),
                    if (value.researchResponse.data != null)
                      Opacity(
                        opacity: value.selectedTab == 2 ? 0.3 : 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                children: [
                                  Divider(
                                      color: setColor(
                                          light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                                      thickness: 3),
                                  const SizedBox(height: 20),
                                  CustomExpansionTile(
                                    key: ValueKey("expansionTile"),
                                    isExpanded: value.isExpandedAdvanceRations,
                                    expandButtonOnTap: () {
                                      value.expansionAdvanceRations();
                                    },
                                    title: advancedRatios,
                                    body: Container(
                                      width: MediaQuery.sizeOf(context).width,
                                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                                      margin: const EdgeInsets.only(top: 20),
                                      decoration: BoxDecoration(
                                          color:
                                              setColor(light: lightFillBackground, dark: darkFillBackground),
                                          borderRadius: BorderRadius.circular(16)),
                                      child: Column(
                                        children: [
                                          Column(children: [
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.alpha,
                                                singleValue: returnVal(
                                                    value.researchResponse.data?.advancedRatio?.alpha?.value),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.beta,
                                                singleValue: returnVal(
                                                    value.researchResponse.data?.advancedRatio?.beta?.value),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.standard_deviation,
                                                singleValue: returnVal(value.researchResponse.data
                                                    ?.advancedRatio?.standardDeviation?.value),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.sharpe_ratio,
                                                singleValue: returnVal(value.researchResponse.data
                                                    ?.advancedRatio?.sharpeRatio?.value),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.treynor_ratio,
                                                singleValue: returnVal(value.researchResponse.data
                                                    ?.advancedRatio?.treynorRatio?.value),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.rsquare_ratio,
                                                singleValue: returnVal(value.researchResponse.data
                                                    ?.advancedRatio?.rsquareRatio?.value),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                            SingleListTile(
                                                singleKey: AppLocalizations.of(context)!.pt_ratio,
                                                singleValue: value
                                                    .researchResponse.data!.advancedRatio!.ptRatio!.value
                                                    .toString(),
                                                valueFontWeight: FontWeight.w600),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                              child: Divider(
                                                  color: setColor(
                                                      light: lightPrimaryDividerColor,
                                                      dark: darkPrimaryDividerColor),
                                                  thickness: 1),
                                            ),
                                          ]),
                                          InkWell(
                                            key: ValueKey("view_all_advanced_ratio"),
                                            onTap: () {
                                              commonMutualFundsBottomSheet(
                                                  showTitle: false,
                                                  titleTextSize: 18,
                                                  context,
                                                  child: Container(
                                                    width: double.infinity,
                                                    padding: const EdgeInsets.only(
                                                        left: 20, right: 20, bottom: 25),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        const SizedBox(height: 10),
                                                        Text(AppLocalizations.of(context)!.alpha,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor))),
                                                        const SizedBox(height: 5),
                                                        Text(alphaDescription,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor))),
                                                        Padding(
                                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                                            child: Divider(
                                                                thickness: 2,
                                                                color: setColor(
                                                                    light: lightPrimaryDividerColor,
                                                                    dark: darkPrimaryDividerColor))),
                                                        Text(AppLocalizations.of(context)!.beta,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor))),
                                                        Text(betaDescription,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor))),
                                                        Padding(
                                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                                            child: Divider(
                                                                thickness: 2,
                                                                color: setColor(
                                                                    light: lightPrimaryDividerColor,
                                                                    dark: darkPrimaryDividerColor))),
                                                        Text(AppLocalizations.of(context)!.standard_deviation,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor))),
                                                        const SizedBox(height: 5),
                                                        Text(standardDescription,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor))),
                                                        Padding(
                                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                                            child: Divider(
                                                                thickness: 2,
                                                                color: setColor(
                                                                    light: lightPrimaryDividerColor,
                                                                    dark: darkPrimaryDividerColor))),
                                                        Text(AppLocalizations.of(context)!.sharpe_ratio,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor))),
                                                        const SizedBox(height: 5),
                                                        Text(sharpRatioDescription,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor))),
                                                        Padding(
                                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                                            child: Divider(
                                                                thickness: 2,
                                                                color: setColor(
                                                                    light: lightPrimaryDividerColor,
                                                                    dark: darkPrimaryDividerColor))),
                                                        Text(AppLocalizations.of(context)!.treynor_ratio,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor))),
                                                        const SizedBox(height: 5),
                                                        Text(
                                                          treynorRatioDescription,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor),
                                                              ),
                                                        ),
                                                        Padding(
                                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                                            child: Divider(
                                                                thickness: 2,
                                                                color: setColor(
                                                                    light: lightPrimaryDividerColor,
                                                                    dark: darkPrimaryDividerColor))),
                                                        Text(AppLocalizations.of(context)!.r_squared,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor))),
                                                        const SizedBox(height: 5),
                                                        Text(rSquaredInformation,
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor))),
                                                        Padding(
                                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                                            child: Divider(
                                                                thickness: 2,
                                                                color: setColor(
                                                                    light: lightPrimaryDividerColor,
                                                                    dark: darkPrimaryDividerColor))),
                                                        Text(
                                                            AppLocalizations.of(context)!.pt_ratio_portfolio_turnover,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor),
                                                              ),
                                                        ),
                                                        const SizedBox(height: 5),
                                                        Text(
                                                          pTRatioInformation,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.0.sp,
                                                                color: setColor(
                                                                    light: lightBodyTextColor,
                                                                    dark: darkBodyTextColor),
                                                              ),
                                                        ),
                                                        const SizedBox(height: 20),
                                                        CommonElevatedButton(
                                                            text: okay,
                                                            textColor: setColor(
                                                                light: lightFillBackground,
                                                                dark: darkFillCTA),
                                                            onPressed: () => Navigator.pop(context),
                                                            backgroundColor: setColor(
                                                                light: lightPrimary, dark: darkPrimary),
                                                            showBorder: false,
                                                            borderRadius: 16)
                                                      ],
                                                    ),
                                                  ));
                                            },
                                            child: Text(
                                              knowMore,
                                              style: textTheme().bodyMedium?.copyWith(
                                                    fontSize: 14.0.sp,
                                                    color: setColor(
                                                        light: lightTitleColor, dark: darkTitleColor),
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                              child: Divider(
                                  color: setColor(
                                      light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                                  thickness: 3),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: CustomExpansionTile(
                                key: ValueKey("expansionTile"),
                                isExpanded: value.isExpandedExitLoadAndTax,
                                expandButtonOnTap: () {
                                  value.updateExpansionExitLoadAndTax();
                                },
                                title: exitLoadAndTaxImplications,
                                body: Container(
                                  width: MediaQuery.sizeOf(context).width,
                                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                                  margin: const EdgeInsets.only(top: 20),
                                  decoration: BoxDecoration(
                                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                    borderRadius: BorderRadius.circular(16),
                                    // boxShadow: [
                                    //   BoxShadow(
                                    //     color: greyColor.withOpacity(0.5),
                                    //     blurRadius: 12,
                                    //     offset: const Offset(0, 0),
                                    //   ),
                                    // ]
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(exitLoad,
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.0.sp,
                                              color: setColor(light: lightTextColor, dark: darkTextColor))),
                                      const SizedBox(height: 5),
                                      Text(
                                          AppLocalizations.of(context)!.exit_load_is_a_fee_charged_by_mutual,
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontSize: 14.0.sp,
                                              color: setColor(
                                                  light: lightBodyTextColor, dark: darkBodyTextColor))),
                                      const SizedBox(height: 10),
                                      // Divider(
                                      //     thickness: 1,
                                      //     color: setColor(
                                      //         light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                                      // const SizedBox(height: 10),
                                      // Text(stampDutyOnInvestment,
                                      //     style: textTheme().bodyMedium?.copyWith(
                                      //         fontWeight: FontWeight.w600,
                                      //         fontSize: 14.0.sp,
                                      //         color: setColor(light: lightTextColor, dark: darkTextColor))),
                                      // const SizedBox(height: 5),
                                      // Text('0.005% (from July 1st, 2022)',
                                      //     style: textTheme().bodyMedium?.copyWith(
                                      //         fontSize: 14.0.sp,
                                      //         color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 10),
                                        child: Divider(
                                            color: setColor(
                                                light: lightPrimaryDividerColor,
                                                dark: darkPrimaryDividerColor),
                                            thickness: 1),
                                      ),
                                      Text(taxImplication,
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.0.sp,
                                              color: setColor(light: lightTextColor, dark: darkTextColor))),
                                      const SizedBox(height: 5),
                                      Text(
                                          AppLocalizations.of(context)!.returns_are_taxed_at,
                                          style: textTheme().bodyMedium?.copyWith(
                                              fontSize: 14.0.sp,
                                              color: setColor(
                                                  light: lightBodyTextColor, dark: darkBodyTextColor))),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 10),
                                        child: Divider(
                                            color: setColor(
                                                light: lightPrimaryDividerColor,
                                                dark: darkPrimaryDividerColor),
                                            thickness: 1),
                                      ),
                                      InkWell(
                                          key: ValueKey("view_all_exit"),
                                          onTap: () {
                                            commonMutualFundsBottomSheet(
                                                showTitle: false,
                                                titleTextSize: 18,
                                                context,
                                                child: Container(
                                                  width: double.infinity,
                                                  padding:
                                                      const EdgeInsets.only(left: 20, right: 20, bottom: 25),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      const SizedBox(height: 10),
                                                      Center(
                                                          child: Image.asset(Assets
                                                              .packages_mf_flutter_icons_mutual_funds_announcement_icon_png)),
                                                      const SizedBox(height: 10),
                                                      Text(
                                                          AppLocalizations.of(context)!.what_is_the_exit_load_and_applicable,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                                fontWeight: FontWeight.w600,
                                                                color: setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor),
                                                              )),
                                                      const SizedBox(height: 10),
                                                      Text(
                                                          AppLocalizations.of(context)!.exit_load_is_a_fee_or_an_amount,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                              fontSize: 14.0.sp,
                                                              color: setColor(
                                                                  light: lightBodyTextColor,
                                                                  dark: darkBodyTextColor))),
                                                      const SizedBox(height: 10),
                                                       Padding(
                                                        padding: EdgeInsets.only(left: 8),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            DotWithValue(
                                                                value: AppLocalizations.of(context)!.equity_funds_generally,),
                                                            SizedBox(height: 5),
                                                            DotWithValue(
                                                                value: AppLocalizations.of(context)!.debt_funds_generally,),
                                                            SizedBox(height: 5),
                                                            DotWithValue(
                                                                value: AppLocalizations.of(context)!.liquid_funds_no_exit_loads,),
                                                          ],
                                                        ),
                                                      ),
                                                      const SizedBox(height: 10),
                                                      Text(
                                                          AppLocalizations.of(context)!.for_units_above_10_of_the_investment,
                                                          style: textTheme().bodyMedium?.copyWith(
                                                              fontSize: 14.0.sp,
                                                              color: setColor(
                                                                  light: lightBodyTextColor,
                                                                  dark: darkBodyTextColor))),
                                                      const SizedBox(height: 20),
                                                      CommonElevatedButton(
                                                          text: okay,
                                                          textColor: setColor(
                                                              light: lightFillBackground, dark: darkFillCTA),
                                                          onPressed: () => Navigator.pop(context),
                                                          backgroundColor: setColor(
                                                              light: lightPrimary, dark: darkPrimary),
                                                          showBorder: false,
                                                          borderRadius: 16)
                                                    ],
                                                  ),
                                                ));
                                          },
                                          child: Center(
                                              child: Text(knowMore,
                                                  style: textTheme().bodyMedium?.copyWith(
                                                      fontSize: 14.0.sp,
                                                      color: setColor(
                                                          light: lightTitleColor, dark: darkTitleColor)))))
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 5),
                    /* Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: OneTimeButton(
                          fundDetailOverviewModel: widget.fundDetailOverviewModel,
                          getActivityDataResponse: widget.getActivityDataResponse,
                          fundDataResponse: widget.fundDataResponse),
                    )*/
                    // Visibility(
                    //   visible: false,
                    //   child: Padding(
                    //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    //     child: CommonElevatedButton(
                    //       text: oneTime,
                    //       onPressed: () {},
                    //       backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                    //       showBorder: false,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              )));
        }
      }),
    );
  }

  Widget customTab({
    required Color dotBackgroundColor,
    required Color dotBorderColor,
    required String name,
    required String percentValue,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      key: ValueKey(name),
      onTap: onTap,
      child: Container(
        ///   width: 95,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: selected
            ? BoxDecoration(
                color: setColor(light: lightFillBackground, dark: darkFillBackground),
                borderRadius: BorderRadius.circular(10),
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.grey.withOpacity(0.5),
                //     blurRadius: 10,
                //     offset: const Offset(0, 0),
                //   )
                // ],
              )
            : const BoxDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 6,
                  width: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dotBackgroundColor,
                    border: Border.all(color: dotBorderColor),
                  ),
                ),
                const SizedBox(width: 5),
                Text(name,
                    style: textTheme().bodyMedium?.copyWith(
                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor), fontSize: 12.sp))
              ],
            ),
            if (percentValue != '')
              Padding(
                padding: const EdgeInsets.only(top: 0),
                child: Text(percentValue,
                    style: textTheme().bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: selected
                            ? setColor(light: lightTitleColor, dark: darkTitleColor)
                            : setColor(light: lightTextColor, dark: darkTextColor),
                        fontSize: 14.sp)),
              )
          ],
        ),
      ),
    );
  }

  String returnVal(val) {
    if (val.toString().contains('-')) {
      return '-';
    } else {
      return val.toStringAsFixed(2);
    }
  }
}

class CustomModelForAdvanceRatios {
  final String key;
  final String value;

  CustomModelForAdvanceRatios({required this.key, required this.value});
}

class CustomLinearIndicator extends StatelessWidget {
  final double equityPercentage;
  final double debtPercentage;
  final double otherPercentage;

  const CustomLinearIndicator(
      {super.key,
      required this.equityPercentage,
      required this.debtPercentage,
      required this.otherPercentage});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 8,
      child: Row(
        children: [
          _buildIndicatorBar(equityPercentage, equityColor, startRadius: 10.0, endRadius: 0),
          _buildIndicatorBar(debtPercentage, debtColor, startRadius: 0.0, endRadius: 0.0),
          _buildIndicatorBar(otherPercentage, otherColor, startRadius: 0.0, endRadius: 10.0),
        ],
      ),
    );
  }

  Widget _buildIndicatorBar(double percentage, Color color,
      {double startRadius = 0.0, double endRadius = 0.0}) {
    return Expanded(
      flex: (percentage * 100).toInt(),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(startRadius),
            bottomLeft: Radius.circular(startRadius),
            topRight: Radius.circular(endRadius),
            bottomRight: Radius.circular(endRadius),
          ),
        ),
      ),
    );
  }
}
