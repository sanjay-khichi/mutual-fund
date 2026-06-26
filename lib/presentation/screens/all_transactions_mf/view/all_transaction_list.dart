import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_radio.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_checkbox.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/all_transaction_list_response.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/view_model/mutual_fund_list_vm.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/widget/transaction_skeleton.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/investment_order_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/order_filter_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/portfolio_detail_vm.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllTransactions extends StatefulWidget {
  const AllTransactions({Key? key}) : super(key: key);

  @override
  State<AllTransactions> createState() => _AllTransactionsState();
}

class _AllTransactionsState extends State<AllTransactions> {
  late AllTransactionListVM allTransactionListVM;
  RefreshController? _refreshController;

  @override
  void initState() {
    allTransactionListVM =
        Provider.of<AllTransactionListVM>(context, listen: false);
    allTransactionListVM.getAllTransactionHistoryInvestmentData();
    _refreshController = RefreshController(initialRefresh: false);
    Provider.of<OrderFilterVM>(context, listen: false).getOrderFilterData();
    // TODO: implement initState
    super.initState();
  }

  void _onRefresh() async {
    _onLoading();
    _refreshController!.refreshCompleted();
  }

  void _onLoading() async {
    await allTransactionListVM.onLoadingData();
    _refreshController!.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: allTransactionList(),
    );
  }

  String formatDate(String date) {
    DateTime dateTime = DateTime.parse(date);
    String formattedDate =
        DateFormat('dd MMM, yyyy hh:mm a').format(dateTime.toLocal());
    print(formattedDate); // Output: 17 May, 2024 02:07 AM
    return formattedDate;
  }

  Widget allTransactionList() {
    return Consumer<AllTransactionListVM>(
      builder: (context, value, child) {
        return CommonResponse(
          isFullHeight: true,
          shimmerEffect: TransactionSkeleton(),
          responseData: value.getAllTransactionList,
          child: SmartRefresher(
            enablePullDown: false,
            enablePullUp: true,
            scrollDirection: Axis.vertical,
            footer: CustomFooter(
              builder: (BuildContext? context, LoadStatus? mode) {
                Widget body;
                if (mode == LoadStatus.idle) {
                  body = const Text("", style: TextStyle(fontSize: 16));
                } else if (mode == LoadStatus.loading) {
                  body = CircularProgressIndicator.adaptive(
                      backgroundColor:
                          setColor(light: lightPrimary, dark: darkPrimary));
                } else if (mode == LoadStatus.failed) {
                  body = const Text("");
                } else if (mode == LoadStatus.canLoading) {
                  body = const Text("");
                } else {
                  body = const Text("", style: TextStyle(fontSize: 16));
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Center(child: body),
                );
              },
            ),
            controller: _refreshController!,
            onRefresh: _onRefresh,
            onLoading: _onLoading,
            child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(
                      height: 12.sp,
                    ),
                physics: AlwaysScrollableScrollPhysics(),
                itemCount:
                    value.getAllTransactionList.data?.orderList!.length ?? 0,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      print("=========orderDetails");
                      CustomNavigation.push(
                          InvestmentOrderDetailScreen(
                              orderId: value.getAllTransactionList.data!
                                  .orderList![index].orderId!
                                  .toString()), then: () {
                        print("========start=orderDetails");
                        allTransactionListVM
                            .getAllTransactionHistoryInvestmentData();
                        Provider.of<OrderFilterVM>(context, listen: false)
                            .getOrderFilterData();
                        print("=========endorderDetails");
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.sp),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.symmetric(
                            vertical: 20.sp, horizontal: 16.sp),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: setColor(
                              light: lightFillBackground,
                              dark: darkFillBackground),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  formatDate(value.getAllTransactionList.data!
                                      .orderList![index].createdAt!),
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.0.sp,
                                      height: 0,
                                      color: setColor(
                                          light: lightBodyColor,
                                          dark: darkBodyColor)),
                                ),
                                Container(
                                  padding: EdgeInsets.fromLTRB(
                                      8.sp, 4.sp, 8.sp, 4.sp),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(120),
                                      color: orderStatus(value
                                          .getAllTransactionList
                                          .data!
                                          .orderList![index]
                                          .statusDetails!
                                          .systemText!)["bgColor"]),
                                  child: Text(
                                    orderStatus(value
                                            .getAllTransactionList
                                            .data!
                                            .orderList![index]
                                            .statusDetails!
                                            .systemText!)['status']
                                        .toString()
                                        .toUpperCase(),
                                    style: textTheme().bodySmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 10.0.sp,
                                        height: 0,
                                        color: orderStatus(value
                                            .getAllTransactionList
                                            .data!
                                            .orderList![index]
                                            .statusDetails!
                                            .systemText!)['textColor']),
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 6.sp,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.sizeOf(context).width.w /
                                                2.sp,
                                        child: Text(
                                          value.getAllTransactionList.data!
                                              .orderList![index].schemeName!,
                                          style: textTheme()
                                              .bodyLarge
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14.0.sp,
                                                  height: 0,
                                                  color: setColor(
                                                      light: lightTextColor,
                                                      dark: darkTextColor)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 8.sp,
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.sp, vertical: 4.sp),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(120.sp),
                                          border: Border.all(
                                              width: 1,
                                              color: setColor(
                                                  light: lightBorderMuteColor,
                                                  dark: darkBorderMuteColor)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            orderType(
                                                        value
                                                                .getAllTransactionList
                                                                .data!
                                                                .orderList![
                                                                    index]
                                                                .orderType ??
                                                            "",
                                                        value
                                                                .getAllTransactionList
                                                                .data!
                                                                .orderList![
                                                                    index]
                                                                .paymentType ??
                                                            "") ==
                                                    "WITHDRAW"
                                                ? SvgPicture.asset(
                                                    Assets
                                                        .packages_mf_flutter_icons_left_up_arrow_svg,
                                                  )
                                                : SvgPicture.asset(
                                                    Assets
                                                        .packages_mf_flutter_icons_left_down_arrow_svg,
                                                  ),
                                            SizedBox(
                                              width: 4.sp,
                                            ),
                                            Text(
                                              orderType(
                                                  value
                                                          .getAllTransactionList
                                                          .data!
                                                          .orderList![index]
                                                          .orderType ??
                                                      "",
                                                  value
                                                          .getAllTransactionList
                                                          .data!
                                                          .orderList![index]
                                                          .paymentType ??
                                                      ""),
                                              style: textTheme()
                                                  .bodyLarge
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 10.0.sp,
                                                      height: 0,
                                                      color: setColor(
                                                          light: lightTextColor,
                                                          dark: darkTextColor)),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    if (value
                                            .getAllTransactionList
                                            .data!
                                            .orderList![index]
                                            .amountObject!
                                            .amount !=
                                        null)
                                      Text(
                                        "₹${commaValue(double.parse(value.getAllTransactionList.data!.orderList![index].amountObject!.amount!))}",
                                        style: textTheme().bodyLarge?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            height: 0,
                                            fontSize: 14.0.sp,
                                            color: setColor(
                                                light: lightTextColor,
                                                dark: darkTextColor)),
                                      ),
                                    SizedBox(
                                      width: 4.sp,
                                    ),
                                    SvgPicture.asset(Assets
                                        .packages_mf_flutter_icons_mf_forward_svg),
                                  ],
                                )
                              ],
                            ),
                            SizedBox(
                              height: 8.sp,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  value
                                              .getAllTransactionList
                                              .data!
                                              .orderList![index]
                                              .navObject!
                                              .amount !=
                                          null
                                      ? 'NAV:${double.parse(value.getAllTransactionList.data!.orderList![index].navObject!.amount!).toPrecision(2)}'
                                      : "",
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.0.sp,
                                      height: 0,
                                      color: setColor(
                                          light: lightBodyColor,
                                          dark: darkBodyColor)),
                                ),
                                Text(
                                  value.getAllTransactionList.data!
                                              .orderList![index].units !=
                                          null
                                      ? 'Units: ${double.parse(value.getAllTransactionList.data!.orderList![index].units!).toPrecision(3)}'
                                      : "",
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.0.sp,
                                      height: 0,
                                      color: setColor(
                                          light: lightBodyColor,
                                          dark: darkBodyColor)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
          ),
        );
      },
    );
  }
}

class OrderFilter {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  TextEditingController fromController = TextEditingController();
  TextEditingController toController = TextEditingController();
  AllTransactionListVM allTransactionListVM = Provider.of<AllTransactionListVM>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);
  final portfolioDetailVM = Provider.of<PortfolioDetailVM>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);
  final orderFilterVM = Provider.of<OrderFilterVM>(
      NavigationService.navigatorKey.currentState!.context,
      listen: false);

  void clearFilter() {
    allTransactionListVM.orderStatusId.clear();
    allTransactionListVM.fromDate = null;
    allTransactionListVM.toDate = null;
    allTransactionListVM.setAllTransactionListResponse =
        AllTransactionListResponse();
    allTransactionListVM.getAllTransactionHistoryInvestmentData();
    portfolioDetailVM.clearSelectedFilter();
    orderFilterVM.clearValue();
  }

  void showOrderFilter(BuildContext context) {
    commonMutualFundsBottomSheet(
        showTitle: false,
        context,
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height - 150,
          child: Consumer<OrderFilterVM>(
              builder: (context, orderFilterValue, child) =>
                  StatefulBuilder(builder: (thisLowerContext, innerSetState) {
                    return Scaffold(
                      backgroundColor: Colors.transparent,
                      body: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 15, right: 15, top: 10),
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Filter",
                                      style: textTheme().titleMedium),
                                  InkWell(
                                    key: ValueKey('clearAll'),
                                    onTap: () {
                                      clearFilter();
                                      innerSetState(() {});
                                    },
                                    child: Text("clear all",
                                        style: textTheme().titleSmall),
                                  ),
                                ]),
                          ),
                          const SizedBox(height: 20),
                          Container(
                              height: 1,
                              color: setColor(
                                  light: lightPrimaryDividerColor,
                                  dark: darkPrimaryDividerColor)),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width / 3.3,
                                  child: ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    itemCount: orderFilterValue
                                        .orderStatusFilterList.length,
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        key: ValueKey('orderStatusFilterItem'),
                                        onTap: () {
                                          print("==========index========");
                                          print(index);
                                          orderFilterValue
                                              .setCurrentFilterIndex = index;
                                        },
                                        child: Stack(
                                          alignment: Alignment.centerLeft,
                                          children: [
                                            Container(
                                                width: double.infinity,
                                                padding: const EdgeInsets.only(
                                                    left: 10,
                                                    top: 24,
                                                    bottom: 24),
                                                decoration: BoxDecoration(
                                                    color: orderFilterValue
                                                                .getCurrentFilterIndex ==
                                                            index
                                                        ? setColor(
                                                            light:
                                                                lightBorderMuteColor,
                                                            dark:
                                                                darkBorderMuteColor)
                                                        : setColor(
                                                            light:
                                                                lightFillBackground,
                                                            dark:
                                                                darkFillBackground)),
                                                child: Text(
                                                  orderFilterValue
                                                      .orderStatusFilterList[
                                                          index]
                                                      .category!,
                                                  style: textTheme()
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color: orderFilterValue
                                                                    .getCurrentFilterIndex ==
                                                                index
                                                            ? setColor(
                                                                light:
                                                                    lightTitleColor,
                                                                dark:
                                                                    darkTitleColor)
                                                            : setColor(
                                                                light:
                                                                    lightInActiveColor,
                                                                dark:
                                                                    darkInActiveColor),
                                                        fontWeight: orderFilterValue
                                                                    .getCurrentFilterIndex ==
                                                                index
                                                            ? FontWeight.bold
                                                            : null,
                                                      ),
                                                )),
                                            if (orderFilterValue
                                                    .getCurrentFilterIndex ==
                                                index)
                                              Positioned(
                                                  left: 0.5,
                                                  child: Container(
                                                    height: 30,
                                                    width: 2,
                                                    color: setColor(
                                                        light: lightTitleColor,
                                                        dark: darkTitleColor),
                                                  ))
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Container(
                                    width: 1,
                                    color: setColor(
                                        light: lightPrimaryDividerColor,
                                        dark: darkPrimaryDividerColor)),
                                Flexible(
                                    child: ListView.separated(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  shrinkWrap: true,
                                  itemCount: orderFilterValue
                                      .orderStatusFilterList[orderFilterValue
                                          .getCurrentFilterIndex]
                                      .categoryItems!
                                      .length,
                                  itemBuilder: (context, index) {
                                    OrderFilterItems item = orderFilterValue
                                        .orderStatusFilterList[orderFilterValue
                                            .getCurrentFilterIndex]
                                        .categoryItems![index];
                                    return Container(
                                      padding: const EdgeInsets.all(10),
                                      child: Column(children: [
                                        if (item.isMultiSelect) ...[
                                          InkWell(
                                              key: ValueKey('orderFilterRight'),
                                              onTap: () {
                                                portfolioDetailVM
                                                        .setSelectedFilter =
                                                    item.title;
                                                for (var element
                                                    in item.value) {
                                                  orderFilterValue
                                                      .setSelectedId = element;
                                                }
                                              },
                                              child: Container(
                                                color: Colors.transparent,
                                                child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        item.title,
                                                        style: textTheme().bodyMedium?.copyWith(
                                                            color: item.value.any((element) =>
                                                                    orderFilterValue
                                                                        .getSelectedId
                                                                        .contains(
                                                                            element))
                                                                ? setColor(
                                                                    light:
                                                                        lightTitleColor,
                                                                    dark:
                                                                        darkTitleColor)
                                                                : setColor(
                                                                    light:
                                                                        lightBodyTextColor,
                                                                    dark:
                                                                        darkBodyTextColor)),
                                                        // color:value.getMultipleValue.contains(item.value) ? buttonColor: hintInfotextColor,
                                                      ),
                                                      IgnorePointer(
                                                        child: CustomCheckBox(
                                                          borderColor: item.value.any((element) =>
                                                              orderFilterValue.getSelectedId
                                                                  .contains(
                                                                  element))
                                                              ? setColor(
                                                                  light:
                                                                      lightPrimary,
                                                                  dark:
                                                                      darkPrimary)
                                                              : setColor(
                                                                  light:
                                                                      lightBodyColor,
                                                                  dark:
                                                                      darkBodyColor),
                                                          checkedIconColor: item.value.any((element) =>
                                                              orderFilterValue.getSelectedId
                                                                  .contains(
                                                                  element))
                                                              ? setColor(
                                                                  light:
                                                                      lightPrimary,
                                                                  dark:
                                                                      darkPrimary)
                                                              : setColor(
                                                                  light:
                                                                      lightFillBackground,
                                                                  dark:
                                                                      darkFillBackground),
                                                          value: item.value.any((element) =>
                                                              orderFilterValue.getSelectedId
                                                                  .contains(
                                                                  element)),
                                                          onChanged: (bool val) {
                                                            orderFilterValue
                                                                .returnMultipleValue(
                                                                    index);
                                                            if (orderFilterValue
                                                                .getSelectedFilterList
                                                                .isEmpty) {
                                                              allTransactionListVM
                                                                  .orderStatusId
                                                                  .clear();
                                                              allTransactionListVM
                                                                      .fromDate =
                                                                  null;
                                                              allTransactionListVM
                                                                  .toDate = null;
                                                              innerSetState(
                                                                  () {});
                                                            }
                                                          },
                                                        ),
                                                      )
                                                    ]),
                                              ))
                                        ] else ...[
                                          singleOrderFilterOption(
                                              item,
                                              index,
                                              orderFilterValue
                                                  .orderStatusFilterList[
                                                      orderFilterValue
                                                          .getCurrentFilterIndex]
                                                  .category!)
                                        ]
                                      ]),
                                    );
                                  },
                                  separatorBuilder:
                                      (BuildContext context, int index) {
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, right: 20),
                                      child: Container(
                                        height: 1,
                                        color: setColor(
                                            light: lightPrimaryDividerColor,
                                            dark: darkPrimaryDividerColor),
                                      ),
                                    );
                                  },
                                )),
                              ],
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(15),
                            child: tradeButton(
                                onPressed: () {
                                  if (orderFilterValue.getSelectedFilterList.isNotEmpty) {
                                    allTransactionListVM.setAllTransactionListResponse =AllTransactionListResponse();
                                    allTransactionListVM.orderStatusId.clear();
                                    for (FilterData filterData
                                        in orderFilterValue
                                            .getSelectedFilterList) {
                                      if (filterData.category ==
                                          "Order status") {
                                        for (OrderFilterItems filterItem
                                            in filterData.categoryItems ?? []) {
                                          allTransactionListVM.orderStatusId
                                              .addAll(filterItem.value);
                                        }
                                      } else if (filterData.category ==
                                          "Date") {
                                        for (OrderFilterItems filterItem
                                            in filterData.categoryItems ?? []) {
                                          allTransactionListVM.fromDate =
                                              filterItem.fromDate;
                                          allTransactionListVM.toDate =
                                              filterItem.toDate;
                                        }
                                      }
                                    }
                                    innerSetState(() {});
                                    debugPrint(
                                        'order list - ${allTransactionListVM.orderStatusId}');
                                    debugPrint(
                                        'from date - ${allTransactionListVM.fromDate}');
                                    debugPrint(
                                        'to Date - ${allTransactionListVM.toDate}');
                                    allTransactionListVM
                                        .getAllTransactionHistoryInvestmentData();

                                    Navigator.pop(context);
                                  } else {}
                                },
                                title: "apply",
                                borderColor: setColor(
                                    light: lightPrimary, dark: darkPrimary),
                                buttonColor: setColor(
                                    light: lightPrimary, dark: darkPrimary),
                                textColor: setColor(
                                    light: lightFillBackground,
                                    dark: darkFillCTA),
                                padding: const EdgeInsets.all(15)),
                          ),
                        ],
                      ),
                    );
                  })),
        ));
  }

  Widget singleOrderFilterOption(
      OrderFilterItems item, int index, String category) {
    return Consumer<OrderFilterVM>(builder: (context, value, child) {
      return Column(
        children: [
          InkWell(
            key: ValueKey('orderFilterDate'),
            onTap: () {
              print("========single");
              print(item.isCustomDate);
              if (item.isCustomDate != true) {
                Provider.of<PortfolioDetailVM>(
                        NavigationService.navigatorKey.currentContext!,
                        listen: false)
                    .setSingleSelectionFilter = 1;
                print("========add");
                print(Provider.of<PortfolioDetailVM>(
                        NavigationService.navigatorKey.currentContext!,
                        listen: false)
                    .getSingleSelectionFilter);
              }
              value.returnValue(index, category,
                  fromDate: value.fromDate, toDate: value.toDate);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.title,
                  style: textTheme().bodyMedium?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: item.value.contains(value.getValue)
                            ? FontWeight.w800
                            : FontWeight.w400,
                        height: 0,
                        color: item.value.contains(value.getValue)
                            ? setColor(
                                light: lightTitleColor, dark: darkTitleColor)
                            : setColor(
                                light: lightBodyTextColor,
                                dark: darkBodyTextColor),
                      ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: CommonRadioWidget(
                      title: "",
                      currentValue: value.getValue,
                      onTap: (val) {
                        value.returnValue(index, category,
                            fromDate: value.fromDate, toDate: value.toDate);
                      },
                      value: item.value.first),
                ),
              ],
            ),
          ),
          if (item.isCustomDate && item.value.contains(value.getValue)) ...[
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                commonDateFilter((DateTime val) {
                  final DateFormat format = DateFormat('dd-MM-yyyy');
                  final String output = format.format(val);
                  print("======= fromController.text = output;====");
                  fromController.text = output;
                  value.setFromEditingController = output;
                  value.fromDate = val;
                  debugPrint('fromDate------ ${value.fromDate}');
                  debugPrint('toDate------ ${value.toDate}');
                  debugPrint(fromController.text);
                  value.returnValue(index, category,
                      fromDate: value.fromDate, toDate: value.toDate);
                }, context);
              },
              child: commonDateTextFiles(AppLocalizations.of(context)!.from,
                  value.getFromEditingController),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                commonDateFilter((DateTime val) {
                  final DateFormat format = DateFormat('dd-MM-yyyy');
                  final String output = format.format(val);

                  toController.text = output;
                  value.setToEditingController = output;
                  value.toDate = val;
                  debugPrint('fromDate------ ${value.fromDate}');
                  debugPrint('toDate------ ${value.toDate}');
                  value.returnValue(index, category,
                      fromDate: value.fromDate, toDate: value.toDate);
                }, context);
              },
              child: commonDateTextFiles(AppLocalizations.of(context)!.to,
                  value.getToEditingController),
            ),
          ]
        ],
      );
    });
  }

  void commonDateFilter(
      Function(DateTime value)? callBack, BuildContext context) {
    commonMutualFundsBottomSheet(
      bgColor: setColor(light: lightCardColor, dark: darkCardColor),
      showTitle: false,
      context,
      child: StatefulBuilder(
        builder: (context, setState) {
          return Column(
            children: [
              TableCalendar(
                availableGestures: AvailableGestures.none,
                pageJumpingEnabled: true,
                pageAnimationEnabled: true,
                startingDayOfWeek: StartingDayOfWeek.sunday,
                daysOfWeekHeight: 24.sp,
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: textTheme().bodyMedium!.copyWith(
                      color: setColor(
                          light: lightBodyTextColor, dark: darkBodyTextColor),
                      height: 0,
                      fontSize: 14.51.sp,
                      fontWeight: FontWeight.w500),
                  weekendStyle: textTheme().bodyMedium!.copyWith(
                      color: setColor(
                          light: lightBodyTextColor, dark: darkBodyTextColor),
                      height: 0,
                      fontSize: 14.51.sp,
                      fontWeight: FontWeight.w500),
                  dowTextFormatter: (date, locale) =>
                      commonWeekName(date.weekday),
                ),
                headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: textTheme().bodyMedium!.copyWith(
                          color: setColor(
                              light: lightTextColor, dark: darkTextColor),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          height: 0,
                        ),
                    leftChevronIcon: Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: setColor(
                                  light: lightInActiveColor,
                                  dark: darkInActiveColor),
                              width: 1.33.sp),
                          shape: BoxShape.circle),
                      padding: EdgeInsets.all(4.sp),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 10.sp,
                        color: setColor(
                            light: lightPrimaryIconColor,
                            dark: darkPrimaryIconColor),
                      ),
                    ),
                    rightChevronIcon: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: setColor(
                                light: lightInActiveColor,
                                dark: darkInActiveColor),
                            width: 1.33.sp),
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(4.sp),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 10.sp,
                        color: setColor(
                            light: lightPrimaryIconColor,
                            dark: darkPrimaryIconColor),
                      ),
                    )),
                calendarStyle: CalendarStyle(
                    outsideDaysVisible: false,
                    tablePadding: EdgeInsets.only(
                        bottom: 0, left: 24.sp, right: 24.sp, top: 0),
                    todayDecoration: BoxDecoration(
                        color: setColor(
                            light: lightBorderMuteColor,
                            dark: darkBorderMuteColor),
                        border: Border.all(color: buttonColor),
                        borderRadius: BorderRadius.circular(12.sp)),
                    todayTextStyle: textTheme().bodyMedium!.copyWith(
                        fontSize: 14.51.sp,
                        fontWeight: FontWeight.w500,
                        height: 0,
                        color:
                            setColor(light: lightPrimary, dark: darkPrimary)),
                    disabledTextStyle: textTheme().bodyMedium!.copyWith(
                        fontSize: 14.51.sp,
                        fontWeight: FontWeight.w500,
                        height: 0,
                        color: setColor(
                            light: lightInActiveColor,
                            dark: darkInActiveColor)),
                    selectedTextStyle: textTheme().bodyMedium!.copyWith(
                        fontSize: 14.51.sp,
                        fontWeight: FontWeight.w500,
                        height: 0,
                        color:
                            setColor(light: lightPrimary, dark: darkPrimary)),
                    defaultDecoration:
                        BoxDecoration(borderRadius: BorderRadius.zero),
                    //cellMargin: EdgeInsets.symmetric(vertical:  0.sp,horizontal: 0.sp),
                    selectedDecoration: BoxDecoration(
                        color: setColor(
                            light: lightBorderMuteColor,
                            dark: darkBorderMuteColor),
                        border: Border.all(color: buttonColor),
                        borderRadius: BorderRadius.circular(12.sp)),
                    isTodayHighlighted: false,
                    weekendTextStyle: textTheme().bodyMedium!.copyWith(
                        fontSize: 14.51.sp,
                        fontWeight: FontWeight.w500,
                        height: 0,
                        color: setColor(
                            light: lightInActiveColor,
                            dark: darkInActiveColor))),
                weekendDays: const [6, 7],
                firstDay: DateTime.utc(2024, 3),
                lastDay: DateTime.now(),
                focusedDay: _focusedDay,
                calendarFormat: _calendarFormat,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  //_focusedDay = focusedDay;
                  print("===========selected");
                  print(selectedDay.weekday);
                  if (![6, 7].contains(selectedDay.weekday)) {
                    setState(
                      () {
                        _selectedDay = selectedDay;
                      },
                    );
                  }

                  debugPrint(selectedDay.toString());
                  //callBack!(selectedDay);

                  //CustomNavigation.pop();
                },
                onFormatChanged: (format) {
                  if (_calendarFormat != format) {
                    // Call `setState()` when updating calendar format
                    setState(() {
                      _calendarFormat = format;
                    });
                  }
                },
                onPageChanged: (focusedDay) {
                  // No need to call `setState()` here
                  _focusedDay = focusedDay;
                },
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.sp),
                child: tradeButton(
                    onPressed: () {
                      setState(
                        () {
                          callBack!(_selectedDay!);
                          Provider.of<PortfolioDetailVM>(
                                  NavigationService
                                      .navigatorKey.currentContext!,
                                  listen: false)
                              .setSingleSelectionFilter = 1;
                          print("========date====");
                          print(Provider.of<PortfolioDetailVM>(
                                  NavigationService
                                      .navigatorKey.currentContext!,
                                  listen: false)
                              .getSingleSelectionFilter);
                          CustomNavigation.pop();
                        },
                      );
                    },
                    title: AppLocalizations.of(context)!.confirm,
                    borderColor:
                        setColor(light: lightPrimary, dark: darkPrimary),
                    buttonColor:
                        setColor(light: lightPrimary, dark: darkPrimary),
                    textColor:
                        setColor(light: lightFillBackground, dark: darkFillCTA),
                    padding: const EdgeInsets.all(15)),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget commonDateTextFiles(String title, TextEditingController controller) {
    print("=======controller====");
    print(controller.text);
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Container(
        padding: EdgeInsets.only(left: 20.sp, top: 16.sp, bottom: 16.sp),
        decoration: BoxDecoration(
            border: Border.all(
                color: setColor(
                    light: lightBorderMuteColor, dark: darkBorderMuteColor)),
            borderRadius: BorderRadius.circular(16.sp),
            color:
                setColor(light: lightFillBackground, dark: darkFillBackground)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textTheme().bodyMedium?.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  height: 0,
                  color: setColor(
                      light: lightBodyTextColor, dark: darkBodyTextColor)),
            ),
            TextFormField(
              enabled: false,
              controller: controller,
              readOnly: true,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                height: 0,
                color: setColor(
                    light: lightInActiveColor, dark: darkInActiveColor),
              ),
              decoration: InputDecoration(
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: setColor(
                        light: lightFillBackground, dark: darkFillBackground),
                    // Focused border color (#181636)
                    width: 1.0, // Border width
                  ),
                  borderRadius: BorderRadius.circular(16.sp), // Border radius
                ),
                hintText: "DD-MM-YYYY",
                hintStyle: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  height: 0,
                  color: setColor(
                      light: lightInActiveColor, dark: darkInActiveColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
