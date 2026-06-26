import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/common_expansion_tile.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/common_slider.dart';
import 'package:mf_flutter/presentation/common/dot_with_value.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/get_activity_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/return_fund_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/data_not_available_widget.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class FundDetailReturnScreen extends StatefulWidget {
  final String appreciateId;
  final FundDetailOverviewModel fundDetailOverviewModel;
  final FundDataResponse fundDataResponse;
  final GetActivityDataResponse getActivityDataResponse;

  const FundDetailReturnScreen(
      {super.key,
      required this.appreciateId,
      required this.fundDetailOverviewModel,
      required this.fundDataResponse,
      required this.getActivityDataResponse});

  @override
  State<FundDetailReturnScreen> createState() => _FundDetailReturnScreenState();
}

class _FundDetailReturnScreenState extends State<FundDetailReturnScreen> {
  late ReturnFundDetailVM returnFundDetailVM;

  final int _segmentsCount = 4;
  late List<LabelDetails> _labels;

  @override
  void initState() {
    returnFundDetailVM = ReturnFundDetailVM();
    returnFundDetailVM.appreciateId = widget.appreciateId;
    returnFundDetailVM
        .fetchReturnYearListApi(companyId: widget.appreciateId, companyIdType: 'appreciate_id')
        .then((value) {
      if (value.isNotEmpty) {
        /*  returnFundDetailVM.debounceApiCall(
                    companyIdType: 'appreciate_id',
                    companyId: widget.appreciateId,
                    investmentAmount: '5000',
                    period: value.first.id ?? "");*/
        returnFundDetailVM.setChipValue(0, widget.appreciateId);
      }
    });
    returnFundDetailVM.fetchReturnChartData(companyId: widget.appreciateId, companyIdType: 'appreciate_id');
    _labels = [];
    _calculateLabelsPosition(returnFundDetailVM);
    super.initState();
    MixPanel.mixpanelTrack('view fund detail return tab', true, 'fund detail screen');
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ReturnFundDetailVM>(
      create: (_) => returnFundDetailVM,
      builder: (context, child) => Consumer<ReturnFundDetailVM>(builder: (context, value, child) {
        // if (value.isLoading) {
        //   print("--------true");
        //   return Padding(
        //       padding: const EdgeInsets.only(top: 100),
        //       child: SizedBox(
        //         height: 200,
        //         child: Center(
        //             child: CircularProgressIndicator.adaptive(
        //                 backgroundColor: setColor(light: lightPrimary, dark: darkPrimary))),
        //       ));
        // } else {
        print("--------false");
        print(value.fundReturnChartResponse.status.runtimeType);
        return
            //  value.fundReturnChartResponse.data != null ?

            CommonResponse(
          responseData: value.fundReturnChartResponse,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomExpansionTile(
                    key: ValueKey("expansionTile"),
                    isExpanded: value.isExpandedReturnCalculator,
                    expandButtonOnTap: () => value.updateReturnCalculatorExpansion(),
                    title: AppLocalizations.of(context)!.returns_calculator,
                    body: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 20.0),
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.topCenter,
                            children: [
                              Card(
                                child: Container(
                                  width: MediaQuery.sizeOf(context).width,
                                  decoration: BoxDecoration(
                                    color: setColor(light: lightCardColor, dark: darkCardColor),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 20),
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 20.0, right: 20),
                                              child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        investmentAmount,
                                                        style: textTheme().titleMedium?.copyWith(
                                                            color: setColor(
                                                                light: lightBodyTextColor,
                                                                dark: darkBodyTextColor),
                                                            fontWeight: FontWeight.w500,
                                                            fontSize: 14.sp),
                                                      ),
                                                    ),
                                                    IntrinsicWidth(
                                                        child: SizedBox(
                                                      height: 40.sp,
                                                      child: TextFormField(
                                                        keyboardType: TextInputType.number,
                                                        controller: value.investmentAmountController,
                                                        style: textTheme().bodyMedium,
                                                        decoration: InputDecoration(
                                                          enabledBorder: OutlineInputBorder(
                                                              borderRadius: BorderRadius.circular(8),
                                                              borderSide: BorderSide(
                                                                  color: setColor(
                                                                      light: lightTertiary,
                                                                      dark: darkTertiary),
                                                                  width: 1)),
                                                          focusedBorder: OutlineInputBorder(
                                                              borderRadius: BorderRadius.circular(8),
                                                              borderSide: BorderSide(
                                                                  color: setColor(
                                                                      light: lightTertiary,
                                                                      dark: darkTertiary),
                                                                  width: 1)),
                                                          border: OutlineInputBorder(
                                                              borderRadius: BorderRadius.circular(8),
                                                              borderSide: BorderSide(
                                                                  color: setColor(
                                                                      light: lightTertiary,
                                                                      dark: darkTertiary),
                                                                  width: 1)),
                                                          contentPadding: const EdgeInsets.only(
                                                              left: 11, right: 12, top: 10, bottom: 5),
                                                          hintText: AppLocalizations.of(context)!.amt_5000,
                                                          hintStyle: textTheme().bodyMedium!.copyWith(
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 14.sp,
                                                              color: setColor(
                                                                  light: hintInfotextColorLight,
                                                                  dark: hintInfotextColorDark)),
                                                          errorMaxLines: 1,
                                                          prefix: Text("₹",
                                                              style: textTheme().bodyMedium!.copyWith(
                                                                  fontWeight: FontWeight.w500,
                                                                  fontSize: 14.sp,
                                                                  color: setColor(
                                                                      light: lightTextColor,
                                                                      dark: darkTextColor))),
                                                          errorStyle: const TextStyle(height: 0.0),
                                                        ),
                                                        //enableInteractiveSelection: false,
                                                        onTapOutside: (s) {
                                                          if (double.tryParse(
                                                                value.getInvestmentAmountController.text
                                                                    .replaceAll(",", ""),
                                                              )! <
                                                                  500) {
                                                                value.setInvestmentAmountController = '500';
                                                              }
                                                            },
                                                            onFieldSubmitted: (s) {
                                                              if (double.tryParse(
                                                                s.replaceAll(",", ""),
                                                              )! <
                                                                  500) {
                                                                value.setInvestmentAmountController = '500';
                                                              }
                                                            },
                                                            onChanged: (val) {
                                                              if (isNotEmptyCondition(val)) {
                                                                value.setSliderAmt =
                                                                    val.toString().replaceAll(",", "");
                                                              }
                                                              setState(() {});
                                                            },
                                                            showCursor: true,

                                                            inputFormatters: <TextInputFormatter>[
                                                              FilteringTextInputFormatter.digitsOnly,
                                                              ThousandSeparatorOperator(),
                                                              // TextInputFormatter
                                                              //     .withFunction(
                                                              //         (oldValue,
                                                              //             newValue) {
                                                              //   if (newValue.text
                                                              //       .isEmpty) {
                                                              //     return newValue;
                                                              //   }
                                                              //   final intVal =
                                                              //       int.tryParse(
                                                              //           newValue
                                                              //               .text);
                                                              //   return intVal !=
                                                              //               null &&
                                                              //           intVal <=
                                                              //               100000
                                                              //       ? newValue
                                                              //       : oldValue;
                                                              // }),
                                                              // IndianCurrencyInputFormatter(),
                                                            ],
                                                            textAlign: TextAlign.start,
                                                            validator: (val) {
                                                              if (isNotEmptyCondition(val)) {
                                                                if (double.tryParse(
                                                                  val!.replaceAll(",", ""),
                                                                )! <
                                                                    500) {
                                                                  return "";
                                                                } else {
                                                                  return null;
                                                                }
                                                              } else {
                                                                return "";
                                                              }
                                                            },
                                                            autovalidateMode: AutovalidateMode.onUserInteraction,
                                                          ),
                                                        ))
                                                  ]),
                                            ),
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width * 0.9,
                                              child: commonSlider(
                                                value: value.currentValue(value.sliderAmt, 500),
                                                max: double.tryParse(100000.toString()),
                                                min: double.tryParse(500.toString()),
                                                onSlide: (val) {
                                                  value.setInvestmentAmountController =
                                                      val.toString().replaceAll(".0", "");
                                                  value.setSliderAmt = val.toString().replaceAll(".0", "");
                                                  setState(() {});
                                                },
                                                sliderKey: ValueKey("fund_detail_key"),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 20.0, right: 20),
                                              child: SizedBox(
                                                height: 50,
                                                child: Row(
                                                  children: [
                                                    Text(
                                                      overThePast,
                                                      style: textTheme().bodyMedium?.copyWith(
                                                          fontWeight: FontWeight.w500,
                                                          color: setColor(
                                                              light: lightBodyTextColor,
                                                              dark: darkBodyTextColor)),
                                                    ),
                                                    const SizedBox(width: 10),
                                                    Expanded(
                                                      child: ListView.builder(
                                                        // reverse: true,
                                                        shrinkWrap: true,
                                                        scrollDirection: Axis.horizontal,
                                                        itemCount: value.fundSpanList.length,
                                                        itemBuilder: (context, index) {
                                                          return Padding(
                                                            padding: const EdgeInsets.only(right: 8.0),
                                                            child: InkWell(
                                                              key: ValueKey(value.fundSpanList[index]),
                                                              onTap: () => value.setChipValue(
                                                                  index, widget.appreciateId),
                                                              child: ChoiceChip(
                                                                  showCheckmark: false,
                                                                  shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                      BorderRadius.circular(20)),
                                                                  label: SizedBox(
                                                                    height: 26,
                                                                    width: 25,
                                                                    child: Center(
                                                                      child: Text(
                                                                        value.fundSpanList[index],
                                                                        style: textTheme().bodyMedium?.copyWith(
                                                                            fontWeight: FontWeight.w500,
                                                                            fontSize: 16.0.sp,
                                                                            color: value.selectedChipIndex ==
                                                                                index
                                                                                ? setColor(
                                                                                light: lightPrimary,
                                                                                dark: darkPrimary)
                                                                                : setColor(
                                                                                light: lightTextColor,
                                                                                dark: darkTextColor)),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  selected: value.selectedChipIndex == index,
                                                                  onSelected: (selected) {
                                                                    if (value.selectedChipIndex != index) {
                                                                      value.setChipValue(
                                                                          index, widget.appreciateId);
                                                                    }
                                                                    setState(() {});
                                                                  },
                                                                  backgroundColor: setColor(
                                                                      light: lightFillBackground,
                                                                      dark: darkFillBackground),
                                                                  side: BorderSide(
                                                                      color: value.selectedChipIndex == index
                                                                          ? setColor(
                                                                          light: lightPrimary,
                                                                          dark: darkPrimary)
                                                                          : setColor(
                                                                          light:
                                                                          lightBorderMuteBackground,
                                                                          dark:
                                                                          darkBorderMuteBackground)),
                                                                  selectedColor: setColor(
                                                                      light: lightBorderMuteBackground,
                                                                      dark: darkBorderMuteBackground)),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.only(top: 20),
                                        decoration: BoxDecoration(
                                          color: setColor(light: lightCardColor, dark: darkCardColor),
                                          borderRadius: const BorderRadius.only(
                                              bottomLeft: Radius.circular(16),
                                              bottomRight: Radius.circular(16)),
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                                          width: MediaQuery.sizeOf(context).width - 30,
                                          decoration: BoxDecoration(
                                              color: setColor(
                                                  light: lightFillBackground, dark: darkFillBackground),
                                              borderRadius: BorderRadius.circular(15),
                                              boxShadow: [BoxShadow(color: boxShadowColor, blurRadius: 6)]),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Text(' $investedAmount',
                                                      style: textTheme().titleMedium?.copyWith(
                                                          color: setColor(
                                                              light: lightBodyColor, dark: darkBodyColor),
                                                          fontSize: 14.0.sp,
                                                          fontWeight: FontWeight.w500)),
                                                  const SizedBox(
                                                    height: 6,
                                                  ),
                                                  if (value.returnCalculatorResponse.data != null)
                                                    Text(
                                                        " ₹${NumberFormat('#,##0.00', 'en_US').format(value.returnCalculatorResponse.data?.investedAmount?.value ?? 0.0)}",
                                                        style: textTheme().titleLarge?.copyWith(
                                                            color: setColor(
                                                                light: lightTextColor, dark: darkTextColor),
                                                            fontSize: 14.0.sp,
                                                            fontWeight: FontWeight.w800))
                                                  else
                                                    Text('  '),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  Text(wouldHaveBecome,
                                                      style: textTheme().titleMedium?.copyWith(
                                                          color: setColor(
                                                              light: lightBodyColor, dark: darkBodyColor),
                                                          fontSize: 14.0.sp,
                                                          fontWeight: FontWeight.w500)),
                                                  const SizedBox(height: 5),
                                                  Row(
                                                    children: [
                                                      Text(
                                                          "₹${value.returnCalculatorResponse.data?.returnedAmount?.value?.toStringAsFixed(2) ?? ''}",
                                                          style: textTheme().titleLarge?.copyWith(
                                                              color: setColor(
                                                                  light: lightTextColor, dark: darkTextColor),
                                                              fontSize: 14.0.sp,
                                                              fontWeight: FontWeight.w800)),
                                                      Text(
                                                          " ${value.returnCalculatorResponse.data?.returnInPercentage?.value?.toStringAsFixed(2) ?? ''}% ",
                                                          style: textTheme().titleMedium?.copyWith(
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 14.0.sp,
                                                              color: setColor(
                                                                  light: lightSuccessTextColor,
                                                                  dark: darkSuccessTextColor))),
                                                      SvgPicture.asset(Assets
                                                          .packages_mf_flutter_icons_mutual_funds_upload_button_svg)
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                elevation: 2,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                            AppLocalizations.of(context)!.theAboveReturns,
                            style: textTheme().bodyMedium!.copyWith(
                                fontWeight: FontWeight.w400,
                                color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                fontSize: 12.sp)),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Divider(
                      color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                      thickness: 2),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomExpansionTile(
                      key: ValueKey("expansionTile"),
                      isExpanded: value.isExpandedFundReturn,
                      expandButtonOnTap: () => value.updateFundTableExpansion(),
                      title: fundReturn,
                      body: Column(
                        children: [
                          Container(
                              margin: const EdgeInsets.only(top: 20),
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: setColor(light: lightCardColor, dark: darkCardColor),
                                borderRadius: BorderRadius.circular(16),
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: greyColor.withOpacity(0.5),
                                //     blurRadius: 16,
                                //     offset: const Offset(0, 0),
                                //   ),
                                // ]
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(AppLocalizations.of(context)!.fund_returns,
                                      style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 14.0.sp,
                                          fontWeight: FontWeight.w600,
                                          color: setColor(
                                              light: lightCaptionTextColor, dark: darkCaptionTextColor))),
                                  const SizedBox(height: 5),
                                  Text(
                                      "${value.formatValue(value.fundReturnChartResponse.data?.first.returns!.fundReturns!.oneYear?.value)}%",
                                      style: textTheme().titleMedium?.copyWith(
                                          fontSize: 14.0.sp,
                                          fontWeight: FontWeight.w800,
                                          color: setColor(
                                              light: darkScaffoldBackground, dark: lightScaffoldBackground))),
                                  const SizedBox(height: 5),
                                  Text(AppLocalizations.of(context)!.year_1,
                                      style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 14.0.sp,
                                          fontWeight: FontWeight.w400,
                                          color: setColor(light: lightBodyColor, dark: darkBodyColor))),
                                  const SizedBox(height: 10),
                                  Divider(
                                      color: setColor(
                                          light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                                      thickness: 1),
                                  const SizedBox(height: 10),
                                  Text(AppLocalizations.of(context)!.cagr,
                                      style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 14.0.sp,
                                          fontWeight: FontWeight.w600,
                                          color: setColor(
                                              light: lightCaptionTextColor, dark: darkCaptionTextColor))),
                                  Text(AppLocalizations.of(context)!.returns_above_1_year,
                                      style: textTheme().bodyLarge?.copyWith(
                                          fontSize: 12.0.sp,
                                          fontWeight: FontWeight.w400,
                                          color: setColor(light: lightBodyColor, dark: darkBodyColor))),
                                  const SizedBox(height: 15),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                              "${value.formatValue(value.fundReturnChartResponse.data?.first.returns?.cagr?.threeYear?.value)}%",
                                              style: textTheme().titleMedium?.copyWith(
                                                  fontSize: 14.0.sp,
                                                  fontWeight: FontWeight.w800,
                                                  color: setColor(
                                                      light: darkScaffoldBackground,
                                                      dark: lightScaffoldBackground))),
                                          Text(AppLocalizations.of(context)!.year_3,
                                              style: textTheme().bodyMedium?.copyWith(
                                                  fontSize: 14.0.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      setColor(light: lightBodyColor, dark: darkBodyColor))),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                              "${value.formatValue(value.fundReturnChartResponse.data?.first.returns!.cagr?.fiveYear?.value)}%",
                                              style: textTheme().titleMedium?.copyWith(
                                                  fontSize: 14.0.sp,
                                                  fontWeight: FontWeight.w800,
                                                  color: setColor(
                                                      light: darkScaffoldBackground,
                                                      dark: lightScaffoldBackground))),
                                          Text(AppLocalizations.of(context)!.year_5,
                                              style: textTheme().bodyMedium?.copyWith(
                                                  fontSize: 14.0.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      setColor(light: lightBodyColor, dark: darkBodyColor))),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                              "${value.formatValue(value.fundReturnChartResponse.data?.first.returns!.cagr?.all!.value)}%",
                                              style: textTheme().titleMedium?.copyWith(
                                                  fontSize: 14.0.sp,
                                                  fontWeight: FontWeight.w800,
                                                  color: setColor(
                                                      light: darkScaffoldBackground,
                                                      dark: lightScaffoldBackground))),
                                          Text(AppLocalizations.of(context)!.all,
                                              style: textTheme().bodyMedium?.copyWith(
                                                  fontSize: 14.0.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      setColor(light: lightBodyColor, dark: darkBodyColor))),
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              )

                              // DataTable(
                              //   columnSpacing: 30,
                              //   horizontalMargin: 0,
                              //   columns: <DataColumn>[
                              //     const DataColumn(label: Text('')),
                              //     DataColumn(
                              //         label: Text('Fund returns',
                              //             style: textTheme().bodyMedium?.copyWith(
                              //                 fontSize: 14.0.sp,
                              //                 color: setColor(
                              //                     light: lightTextColor, dark: darkTextColor)))),
                              //     DataColumn(
                              //         label: Text('XIRR',
                              //             style: textTheme().bodyMedium?.copyWith(
                              //                 fontSize: 14.0.sp,
                              //                 color: setColor(
                              //                     light: lightTextColor, dark: darkTextColor)))),
                              //     DataColumn(
                              //         label: Text('CAGR',
                              //             style: textTheme().bodyMedium?.copyWith(
                              //                 fontSize: 14.0.sp,
                              //                 color: setColor(
                              //                     light: lightTextColor, dark: darkTextColor)))),
                              //   ],
                              //   rows: <DataRow>[
                              //     DataRow(cells: <DataCell>[
                              //       DataCell(Text('1 Year',
                              //           style: textTheme().bodyMedium?.copyWith(
                              //               fontSize: 14.0.sp,
                              //               color: setColor(
                              //                   light: lightBodyTextColor, dark: darkBodyTextColor)))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.fundReturns!.d1y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.xirr!.d1y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.cagr!.d1y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14)))
                              //     ]),
                              //     DataRow(cells: <DataCell>[
                              //       DataCell(Text('3 Year',
                              //           style: textTheme().bodyMedium?.copyWith(
                              //               fontSize: 14.0.sp,
                              //               color: setColor(
                              //                   light: lightBodyTextColor, dark: darkBodyTextColor)))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.fundReturns!.d3y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.xirr!.d3y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.cagr!.d3y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14)))
                              //     ]),
                              //     DataRow(cells: <DataCell>[
                              //       DataCell(Text('5 Year',
                              //           style: textTheme().bodyMedium?.copyWith(
                              //               fontSize: 14.0.sp,
                              //               color: setColor(
                              //                   light: lightBodyTextColor, dark: darkBodyTextColor)))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.fundReturns!.d5y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.xirr!.d5y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.cagr!.d5y?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14)))
                              //     ]),
                              //     DataRow(cells: <DataCell>[
                              //       DataCell(Text('All',
                              //           style: textTheme().bodyMedium?.copyWith(
                              //               fontSize: 14.0.sp,
                              //               color: setColor(
                              //                   light: lightBodyTextColor, dark: darkBodyTextColor)))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.fundReturns!.all?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.xirr!.all?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14))),
                              //       DataCell(Text(
                              //           '${value.fundReturnChartResponse.data!.first.returns?.cagr!.all?.toStringAsFixed(2)}%',
                              //           style: textTheme().titleLarge?.copyWith(
                              //               fontWeight: FontWeight.w800,
                              //               color: setColor(light: lightTextColor, dark: darkTextColor),
                              //               fontSize: 14)))
                              //     ]),
                              //
                              //     // DataRow(cells: <DataCell>[
                              //     //   const DataCell(Text('1 Year')),
                              //     //   DataCell(Text('34.4%',
                              //     //       style: textTheme().titleLarge?.copyWith(color: setColor(light: lightTextColor, dark: darkTextColor)))),
                              //     //   DataCell(Text('33.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('22.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     // ]),
                              //     // DataRow(cells: <DataCell>[
                              //     //   const DataCell(Text('3 Year')),
                              //     //   DataCell(Text('48.5%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('32.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('24.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     // ]),
                              //     // DataRow(cells: <DataCell>[
                              //     //   const DataCell(Text('5 Year')),
                              //     //   DataCell(Text('43.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('42.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('25.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     // ]),
                              //     // DataRow(cells: <DataCell>[
                              //     //   const DataCell(Text('All')),
                              //     //   DataCell(Text('34.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('32.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     //   DataCell(Text('28.4%',
                              //     //       style: TextStyle(color: purplyblue, fontWeight: FontWeight.w800))),
                              //     // ]),
                              //   ],
                              // ),
                              ),
                          const SizedBox(height: 20),
                          InkWell(
                              key: ValueKey(knowMore),
                              onTap: () {
                                commonMutualFundsBottomSheet(
                                    showTitle: false,
                                    context,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 10),
                                          // Text(whatIsXIRR,
                                          //     style: textTheme().titleLarge?.copyWith(
                                          //         fontWeight: FontWeight.w600,
                                          //         color: setColor(
                                          //             light: lightTextColor, dark: darkTextColor),
                                          //         fontSize: 14)),
                                          // const SizedBox(height: 16),
                                          // const DotWithValue(
                                          //     value:
                                          //         'Full form of XIRR is Extended Internal Rate of Return'),
                                          // const SizedBox(height: 10),
                                          // const DotWithValue(
                                          //     value:
                                          //         'XIRR on an average between 7.5 - 12% is considered good basis on debt or equity MF'),
                                          // const SizedBox(height: 10),
                                          // const DotWithValue(
                                          //     value:
                                          //         'XIRR is mostly considered in the case of SIP investments'),
                                          // const SizedBox(height: 10),
                                          // const DotWithValue(
                                          //     value:
                                          //         'XIRR calculates returns on investments where there are multiple transactions taking place in different times'),
                                          // const SizedBox(height: 10),
                                          // Divider(thickness: 1, color: tabledivider),
                                          // const SizedBox(height: 15),
                                          Text(whatIsCAGR,
                                              style: textTheme().titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                  fontSize: 14)),
                                          const SizedBox(height: 16),
                                           DotWithValue(
                                              value: AppLocalizations.of(context)!.full_form_of_cagr),
                                          const SizedBox(height: 10),
                                          DotWithValue(
                                              value: AppLocalizations.of(context)!.on_an_average),
                                          const SizedBox(height: 10),
                                          DotWithValue(
                                              value:
                                              AppLocalizations.of(context)!.cagr_is_mostly_considered),
                                          const SizedBox(height: 10),
                                          DotWithValue(
                                              value:
                                              AppLocalizations.of(context)!.it_is_essentially_a_number),
                                          const SizedBox(height: 20),
                                          CommonElevatedButton(
                                              text: okay,
                                              onPressed: () => Navigator.pop(context),
                                              backgroundColor:
                                                  setColor(light: lightPrimary, dark: darkPrimary),
                                              showBorder: false,
                                              borderRadius: 16)
                                        ],
                                      ),
                                    ));
                              },
                              child: Text(knowMore,
                                  style: textTheme().bodyMedium?.copyWith(
                                      color: setColor(light: lightTitleColor, dark: darkTitleColor),
                                      fontSize: 14))),
                        ],
                      )),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Divider(
                      color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                      thickness: 2),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomExpansionTile(
                      key: ValueKey("expansionTile"),
                      isExpanded: value.isExpandedRiskMeter,
                      expandButtonOnTap: () => value.updateRiskMeterExpansion(),
                      title: riskoMeter,
                      body: value.fundReturnChartResponse.data?.first.riskometer!.cmotsValue!.value == null
                          ? DataNotAvailable(
                              value: riskometerIsNotAvailableForThisFund,
                              margin: const EdgeInsets.only(top: 10))
                          : Container(
                              margin: const EdgeInsets.only(top: 20),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: setColor(light: lightCardColor, dark: darkCardColor),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Stack(
                                    children: [
                                      SizedBox(
                                        height: 200,
                                        width: double.infinity,
                                        child: SfRadialGauge(axes: <RadialAxis>[
                                          RadialAxis(
                                            minimum: 0,
                                            maximum: 100,
                                            startAngle: 180,
                                            endAngle: 0,
                                            showLabels: false,
                                            showAxisLine: false,
                                            maximumLabels: 100,
                                            canScaleToFit: true,
                                            interval: 1,
                                            onLabelCreated: _handleLabelCreated,
                                            canRotateLabels: true,
                                            labelsPosition: ElementsPosition.outside,
                                            showTicks: false,
                                            pointers: <GaugePointer>[
                                              NeedlePointer(
                                                  value: value.riskoMeterValue(value.fundReturnChartResponse
                                                      .data!.first.riskometer!.displayText!.value!
                                                      .toLowerCase()),
                                                  enableAnimation: true,
                                                  needleLength: 0.8,
                                                  needleEndWidth: 4)
                                            ],
                                            ranges: _buildRanges(),
                                          ),
                                        ]),
                                      ),
                                      Positioned(
                                          bottom: 55,
                                          left: 10,
                                          child: Text(AppLocalizations.of(context)!.low,
                                              style: textTheme().titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                  fontSize: 14))),
                                      Positioned(
                                          top: 28,
                                          left: 55,
                                          child: Text(AppLocalizations.of(context)!.balanced,
                                              style: textTheme().titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                  fontSize: 14))),
                                      Positioned(
                                          top: 28,
                                          right: 85,
                                          child: Text(AppLocalizations.of(context)!.high,
                                              style: textTheme().titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                  fontSize: 14))),
                                      Positioned(
                                          bottom: 55,
                                          right: 10,
                                          child: Text(AppLocalizations.of(context)!.veryHigh,
                                              style: textTheme().titleLarge?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                  fontSize: 14))),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 20),
                                    child: Text(
                                        value.fundReturnChartResponse.data!.first.riskometer!.cmotsValue!
                                                    .value!
                                                    .toLowerCase() ==
                                            AppLocalizations.of(context)!.very_high
                                            ? thisFundIsAtVeryHighRisk
                                            : value.fundReturnChartResponse.data!.first.riskometer!
                                                        .cmotsValue!.value!
                                                        .toLowerCase() ==
                                            AppLocalizations.of(context)!.moderate
                                                ? thisFundIsAtModerateRisk
                                                : value.fundReturnChartResponse.data!.first.riskometer!
                                                            .cmotsValue!.value!
                                                            .toLowerCase() ==
                                            AppLocalizations.of(context)!.low
                                                    ? thisFundIsAtLowRisk
                                                    : thisFundIsAtModerateHighRisk,
                                        style: textTheme().titleLarge?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: setColor(light: lightTextColor, dark: darkTextColor),
                                            fontSize: 14)),
                                  ),
                                ],
                              ))),
                ),
                const SizedBox(height: 5),
                /* Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: OneTimeButton(
                        fundDetailOverviewModel: widget.fundDetailOverviewModel,
                        getActivityDataResponse: widget.getActivityDataResponse,
                        fundDataResponse: widget.fundDataResponse),
                  )*/
              ],
            ),
          ),
        );
        //  : const DataNotAvailable();
        // }
      }),
    );
  }

  void _calculateLabelsPosition(ReturnFundDetailVM value) {
    _labels.clear();
    double segmentLength = 100 / _segmentsCount;
    double start = segmentLength / 2;
    for (int i = 0; i < _segmentsCount; i++) {
      _labels.add(LabelDetails(start.toInt(), value.nameList[i]));
      start += segmentLength;
    }
  }

  void _handleLabelCreated(AxisLabelCreatedArgs args) {
    for (int i = 0; i < _segmentsCount; i++) {
      LabelDetails details = _labels[i];
      if (details.labelPoint == int.parse(args.text)) {
        args.text = details.customizedLabel;
        return;
      }
    }
    args.text = '';
  }

  List<GaugeRange> _buildRanges() {
    List<GaugeRange> ranges = [];
    List<Color> gaugeColor = [successColor, warningActionColor, yellowColor, warningColor];
    int gap = 2;
    double segmentLength = (100 - ((_segmentsCount - 1) * gap)) / _segmentsCount;
    double start = 0;
    for (int i = 0; i < _segmentsCount; i++) {
      _buildGaugeRange(start, start + segmentLength, ranges, gaugeColor[i]);
      start += segmentLength + gap;
    }
    return ranges;
  }

  void _buildGaugeRange(double start, double end, List<GaugeRange> ranges, Color gaugeColor) {
    ranges.add(GaugeRange(endWidth: 30, startWidth: 30, startValue: start, endValue: end, color: gaugeColor));
  }
}

class ThousandSeparatorOperator extends TextInputFormatter {
  static const separator = ','; // change this to '.' for other locales

  @override
  TextEditingValue formatEditUpdate(oldValue, TextEditingValue newValue) {
    // short-circuit if the new value is empty
    if (newValue.text.startsWith('0')) {
      return newValue.replaced(TextRange(start: 0, end: 1), '');
    }

    if (newValue.text.isEmpty ||
        newValue.text.trim() == '' ||
        newValue.text.trim() == '0' ||
        int.parse(newValue.text) < 1) {
      return newValue.copyWith(text: '');
    }

    // handle "deletion" of separator character
    String oldValueText = oldValue.text.replaceAll(separator, '');
    String newValueText = newValue.text.replaceAll(separator, '');

    if (oldValue.text.endsWith(separator) && oldValue.text.length == newValue.text.length + 1) {
      newValueText = newValueText.substring(0, newValueText.length - 1);
    }

    if (int.parse(newValue.text) >= 100000) {
      final newText = '1,00,000';
      final newTextSelection = TextSelection.collapsed(
        offset: newText.length,
      );
      return TextEditingValue(
        text: newText,
        selection: newTextSelection,
      );
    }

    // only process if the old value and new value are different
    if (oldValueText != newValueText) {
      final int selectionIndex = newValue.text.length - newValue.selection.extentOffset;
      final chars = newValueText.split('');

      String newString = '';
      for (int i = chars.length - 1; i >= 0; i--) {
        if ((chars.length - 1 - i) % 3 == 0 && i != chars.length - 1) {
          newString = separator + newString;
        }
        newString = chars[i] + newString;
      }

      return TextEditingValue(
        text: newString,
        selection: TextSelection.collapsed(
          offset: newString.length - selectionIndex,
        ),
      );
    }

    // if the new value and old value are the same, just return as-is
    return newValue;
  }
}

class LabelDetails {
  LabelDetails(this.labelPoint, this.customizedLabel);

  int labelPoint;
  String customizedLabel;
}

class IndianCurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final double amount = double.parse(newValue.text);
    final NumberFormat formatter = NumberFormat.simpleCurrency(locale: 'en_IN');

    final String newText = formatter.format(amount);
    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
