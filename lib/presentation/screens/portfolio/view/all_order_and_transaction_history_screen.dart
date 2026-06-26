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
import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/common_radio.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_checkbox.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart'
    as tab;
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/view/all_transaction_list.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/data_not_available_widget.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/investment_order_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/widgets/transaction_skeleton.dart';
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

class AllOrderAndTransactionHistoryScreen extends StatefulWidget {
  final String title;
  final bool fromAllOrder;
  final String id;
  final String schemeName;
  final String appreciateId;

  const AllOrderAndTransactionHistoryScreen(
      {super.key,
      required this.title,
      required this.fromAllOrder,
      required this.id,
      required this.schemeName,
      required this.appreciateId});

  @override
  State<AllOrderAndTransactionHistoryScreen> createState() =>
      _AllOrderAndTransactionHistoryScreenState();
}

class _AllOrderAndTransactionHistoryScreenState
    extends State<AllOrderAndTransactionHistoryScreen>
    with TickerProviderStateMixin {
  TabController? tabController;

  Size? mediaQuery;
  final searchController = TextEditingController();
  int numbers = 10;
  TextEditingController fromController = TextEditingController();
  TextEditingController toController = TextEditingController();

  final portfolioDetailVM = Provider.of<PortfolioDetailVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  late RefreshController _refreshControllerInvestment;
  late RefreshController _refreshControllerWithdrawal;
  final orderFilterVM = Provider.of<OrderFilterVM>(NavigationService.navigatorKey.currentState!.context, listen: false);

  void _onRefreshInvestment() async {
    await portfolioDetailVM.getAllTransactionHistoryInvestmentData(
        1, widget.appreciateId,orderFilterVM.getSelectedId);
    _refreshControllerInvestment.refreshCompleted();
  }

  void _onLoadingInvestment() async {
    await portfolioDetailVM.nextPageInvestment(widget.appreciateId);
    _refreshControllerInvestment.loadComplete();
  }

  void _onRefreshWithdrawal() async {
    await portfolioDetailVM.getAllTransactionHistoryWithdrawalData(
        1, widget.appreciateId,orderFilterVM.getSelectedId);
    _refreshControllerWithdrawal.refreshCompleted();
  }

  void _onLoadingWithdrawal() async {
    await portfolioDetailVM.nextPageWithdrawal(widget.appreciateId);
    _refreshControllerWithdrawal.loadComplete();
  }

  @override
  void initState() {
    _refreshControllerInvestment = RefreshController(initialRefresh: false);
    _refreshControllerWithdrawal = RefreshController(initialRefresh: false);
    portfolioDetailVM.setInitialIsShowFilter = false;
    clearFilter();
    Provider.of<OrderFilterVM>(context, listen: false).getOrderFilterData();
    tabController = TabController(length: 2, vsync: this);
    portfolioDetailVM.getAllTransactionHistoryInvestmentData(
        1, widget.appreciateId,orderFilterVM.getSelectedId);
    portfolioDetailVM.getAllTransactionHistoryWithdrawalData(
        1, widget.appreciateId,orderFilterVM.getSelectedId);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderFilterVM>(builder: (context, filterValue, child) {
      return Consumer<PortfolioDetailVM>(builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            elevation: 0,
            centerTitle: true,
            title: Text(widget.title,
                style: textTheme().titleMedium?.copyWith(
                  color: setColor(light: darkScaffoldBackground, dark: lightScaffoldBackground),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  height: 0,
                )),
            leading: Padding(
              padding: EdgeInsets.only(left: 24.sp, top: 15, bottom: 15),
              child: commonBack(
                  key: ValueKey("back_key"), isLastScreen: false),
            ),
            actions: [
              Consumer<PortfolioDetailVM>(
                builder: (context, value, child) {
                  return InkWell(
                    key: ValueKey('filterButton'),
                    onTap: () {
                      //portfolioDetailVM.setIsShowFilter = false;
                      //portfolioDetailVM.clearSelectedFilter();
                      print(portfolioDetailVM.getSelectedFilter.length+portfolioDetailVM.getSingleSelectionFilter);
                      print(portfolioDetailVM.getSingleSelectionFilter);
                      print(portfolioDetailVM.getSelectedFilter.length);
                      showOrderFilter();
                    },
                    child: Row(
                      children: [
                        Text(AppLocalizations.of(context)!.filter.toLowerCase(),
                            style: textTheme().bodyLarge?.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                height: 0,
                                color: portfolioDetailVM.getIsShowFilter ==true
                                    ? setColor(
                                    light: lightPrimary,
                                    dark: darkPrimary)
                                    : setColor(
                                    light: lightCaptionTextColor,
                                    dark: darkCaptionTextColor))),
                        if (portfolioDetailVM.getIsShowFilter ==true) ...[

                          Text(
                              "(${(portfolioDetailVM.getSelectedFilter.length+portfolioDetailVM.getSingleSelectionFilter).toString()}) ",
                              style: textTheme().bodyLarge?.copyWith(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  height: 0,
                                  color: portfolioDetailVM.getIsShowFilter
                                      ? setColor(
                                      light: lightPrimary,
                                      dark: darkPrimary)
                                      : setColor(
                                      light: lightCaptionTextColor,
                                      dark: darkCaptionTextColor))),
                        ],
                        SizedBox(width: 2.sp),
                        SvgPicture.asset(
                            Assets.packages_mf_flutter_icons_mutual_funds_dropdown_button_svg,
                            colorFilter: ColorFilter.mode(
                                portfolioDetailVM.getIsShowFilter
                                    ? setColor(
                                    light: lightPrimary,
                                    dark: darkPrimary)
                                    : setColor(
                                    light: lightCaptionTextColor,
                                    dark: darkCaptionTextColor),
                                BlendMode.srcIn)),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(width: 20.sp),
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!widget.fromAllOrder)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.sp),
                  child: Text(widget.schemeName,
                      style: textTheme().headlineLarge?.copyWith(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        height: 0,
                      )),
                ),
              SizedBox(height: 16.sp),
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20)
                          .copyWith(top: 10),
                      padding: EdgeInsets.only(top: kToolbarHeight),
                      decoration: BoxDecoration(
                          color: setColor(
                              light: pureWhite,
                              dark: darkScaffoldBackground),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                                color: greyColor.withOpacity(0.5),
                                blurRadius: 16,
                                offset: const Offset(0, 0))
                          ]),
                      child: value.getCurrentIndex == 0
                          ? SmartRefresher(
                          enablePullDown: false,
                          enablePullUp: true,
                          scrollDirection: Axis.vertical,
                          footer: CustomFooter(
                            builder: (BuildContext? context,
                                LoadStatus? mode) {
                              Widget body;
                              if (mode == LoadStatus.idle) {
                                body = Text("",
                                    style: TextStyle(fontSize: 16));
                              } else if (mode == LoadStatus.loading) {
                                body =
                                const CupertinoActivityIndicator();
                              } else if (mode == LoadStatus.failed) {
                                body = Text("");
                              } else if (mode ==
                                  LoadStatus.canLoading) {
                                body = Text("");
                              } else {
                                body = Text("",
                                    style: TextStyle(fontSize: 16));
                              }
                              return Padding(
                                padding:
                                const EdgeInsets.only(top: 10.0),
                                child: Center(child: body),
                              );
                            },
                          ),
                          controller: _refreshControllerInvestment,
                          onRefresh: _onRefreshInvestment,
                          onLoading: _onLoadingInvestment,
                          child:CommonResponse(
                            responseData: value.investmentAllTransactionListResponse,
                            noDataWidget: DataNotAvailable(),
                            shimmerEffect: TransactionSkeleton(),
                            child: Container(
                              color: Colors.transparent,
                              child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  physics:
                                  NeverScrollableScrollPhysics(),
                                  itemCount: value
                                      .investmentAllTransactionListResponse.data==null?0:value.investmentAllTransactionListResponse
                                      .data!
                                      .orderList!
                                      .length,
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (context, index) {
                                    final orderData = value
                                        .investmentAllTransactionListResponse
                                        .data
                                        ?.orderList![index];
                                    return subWidget(orderData);
                                  }),
                            ),
                          ))
                          : SmartRefresher(
                          enablePullDown: false,
                          enablePullUp: true,
                          scrollDirection: Axis.vertical,
                          footer: CustomFooter(
                            builder: (BuildContext? context,
                                LoadStatus? mode) {
                              Widget body;
                              if (mode == LoadStatus.idle) {
                                body = Text("",
                                    style: TextStyle(fontSize: 16));
                              } else if (mode == LoadStatus.loading) {
                                body =
                                const CupertinoActivityIndicator();
                              } else if (mode == LoadStatus.failed) {
                                body = Text("");
                              } else if (mode ==
                                  LoadStatus.canLoading) {
                                body = Text("");
                              } else {
                                body = Text("",
                                    style: TextStyle(fontSize: 16));
                              }
                              return Padding(
                                padding:
                                const EdgeInsets.only(top: 10.0),
                                child: Center(child: body),
                              );
                            },
                          ),
                          controller: _refreshControllerWithdrawal,
                          onRefresh: _onRefreshWithdrawal,
                          onLoading: _onLoadingWithdrawal,
                          child:CommonResponse(
                            responseData:value
                                .withdrawalAllTransactionListResponse,
                            shimmerEffect: TransactionSkeleton(),
                            noDataWidget: DataNotAvailable(),
                            child: Container(
                              color: Colors.transparent,
                              child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  physics:
                                  NeverScrollableScrollPhysics(),
                                  itemCount: value
                                      .withdrawalAllTransactionListResponse
                                      .data == null? 0:value
                                      .withdrawalAllTransactionListResponse
                                      .data!
                                      .orderList!
                                      .length,
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (context, index) {
                                    final orderData = value
                                        .withdrawalAllTransactionListResponse
                                        .data
                                        ?.orderList![index];
                                    return subWidget(orderData);
                                  }),
                            ),
                          )),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                            height: 10.0,
                            width: 10.0,
                            child: CustomPaint(painter: TrianglePainter())),
                        DefaultTabController(
                          length: 3,
                          child: Container(
                            height: kToolbarHeight - 10,
                            decoration: BoxDecoration(
                                color: Colors.transparent,
                                boxShadow: [
                                  BoxShadow(
                                      color: greyColor.withOpacity(0.5),
                                      blurRadius: 16,
                                      spreadRadius: 2,
                                      offset: const Offset(0, 3)),
                                ]),
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(15.0.sp),
                                  bottomRight: Radius.circular(15.0.sp)),
                              child: Material(
                                color: setColor(
                                    light: lightFillBackground,
                                    dark: darkFillBackground),
                                child: tab.TabBar(
                                  key: ValueKey('tabBar'),
                                  controller: tabController,
                                  isScrollable: true,
                                  unselectedLabelColor:
                                  setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                  labelColor: buttonColor,
                                  indicatorSize: TabBarIndicatorSize.tab,
                                  indicator: UnderlineTabIndicator(
                                      borderSide: BorderSide(
                                          width: 2,
                                          color: setColor(light: lightPrimary, dark: darkPrimary)),
                                      insets: EdgeInsets.symmetric(horizontal: 45.sp)),
                                  tabs: [
                                    tabData(
                                        title: AppLocalizations.of(context)!
                                            .investment,
                                        index: 0,
                                        selectedIndex:
                                        value.getCurrentIndex),
                                    tabData(
                                        title: AppLocalizations.of(context)!
                                            .withdrawal,
                                        index: 1,
                                        selectedIndex:
                                        value.getCurrentIndex,
                                        isShownDot: false),
                                  ],
                                  onTap: (position) {
                                    value.setCurrentIndex = position;
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                            height: 10.0,
                            width: 10.0,
                            child: CustomPaint(
                                painter: UpsideDownTrianglePainter())),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        );
      });
    });
  }

  void showOrderFilter() {
    commonMutualFundsBottomSheet(
        showTitle: false,
        context,
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height - 150,
          child: Consumer<OrderFilterVM>(
              builder: (context, orderFilterValue, child) {
                if(orderFilterValue.orderStatusFilterList.isEmpty){
                  return Container(
                    width: MediaQuery.sizeOf(context).width,
                    child: CircularProgressIndicator.adaptive(),
                  );
                }else{
                  return StatefulBuilder(builder: (thisLowerContext, innerSetState) {
                    return Scaffold(
                      backgroundColor: Colors.transparent,
                      body: Column(
                        children: [
                          Padding(
                            padding:  EdgeInsets.only(
                                left: 24.sp, right: 24.sp, top: 10.sp),
                            child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(AppLocalizations.of(context)!.filter,
                                      style: textTheme().titleMedium?.copyWith(
                                        fontSize: 18.sp,
                                        height: 0,
                                        fontWeight: FontWeight.w800,
                                      )
                                  ),
                                  InkWell(
                                    key: ValueKey('clearAll'),
                                    onTap: () {
                                      portfolioDetailVM.setIsShowFilter = false;
                                      clearFilter();
                                      innerSetState(() {});
                                    },
                                    child: Text(
                                        AppLocalizations.of(context)!.clear_all,
                                        style: textTheme().titleSmall?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          height: 0,
                                        )),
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
                                  MediaQuery.of(context).size.width / 2.8,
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
                                                padding:  EdgeInsets.only(
                                                    left: 24.sp,
                                                    right: 6.sp,
                                                    top: 16.sp,
                                                    bottom: 16.sp),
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
                                                    fontSize: 14.sp,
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
                                                        ? FontWeight.w800
                                                        : FontWeight.w500,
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
                                        OrderFilterItems item = orderFilterValue.orderStatusFilterList[orderFilterValue.getCurrentFilterIndex].categoryItems![index];
                                        print("==========item=======");
                                        print(item.value.length);
                                        return Container(
                                          padding:  EdgeInsets.symmetric(vertical: 2.sp,horizontal: 16.sp),
                                          child: Column(children: [
                                            if (item.isMultiSelect) ...[
                                              InkWell(
                                                  key: ValueKey('orderFilterRight'),
                                                  onTap: () {

                                                    print("=======above");
                                                    print(item.value.length);
                                                    portfolioDetailVM.setSelectedFilter =item.title;
                                                    for (var element in item.value) {
                                                      orderFilterValue.setSelectedId =element;
                                                  }


                                                    // print(
                                                    //     "========getSelectedFilter");
                                                    // portfolioDetailVM
                                                    //         .setSelectedFilter =
                                                    //     item.title;
                                                    // orderFilterValue
                                                    //     .returnMultipleValue(index);
                                                    // if (orderFilterValue
                                                    //     .getSelectedFilterList
                                                    //     .isEmpty) {
                                                    //   portfolioDetailVM
                                                    //       .orderStatusId
                                                    //       .clear();
                                                    //   portfolioDetailVM.fromDate =
                                                    //       null;
                                                    //   portfolioDetailVM.toDate =
                                                    //       null;
                                                    //
                                                    //   innerSetState(() {});
                                                    // }
                                                  },
                                                  child: Container(
                                                    color: Colors.transparent,
                                                    child: Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                        children: [
                                                          Text(
                                                            item.title.capitalize(),
                                                            style: textTheme().bodyMedium?.copyWith(
                                                                fontSize: 14.sp,
                                                                fontWeight:item.value.any((element) =>
                                                                    orderFilterValue.getSelectedId
                                                                        .contains(
                                                                        element))? FontWeight.w800:FontWeight.w500,
                                                                height: 0,
                                                                color: item.value.any((element) =>
                                                                    orderFilterValue.getSelectedId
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
                                                                  lightInActiveColor,
                                                                  dark:
                                                                  darkInActiveColor),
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

                                                            ),
                                                          )
                                                        ]),
                                                  ))
                                            ] else ...[
                                              OrderFilter().singleOrderFilterOption(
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
                            padding:  EdgeInsets.all(24.sp),
                            child: tradeButton(
                                onPressed: () {
                                  if (orderFilterValue.getSelectedFilterList.isNotEmpty) {
                                    portfolioDetailVM.orderStatusId.clear();
                                    for (FilterData filterData
                                    in orderFilterValue
                                        .getSelectedFilterList) {
                                      if (filterData.category ==
                                          "Order status") {
                                        for (OrderFilterItems filterItem
                                        in filterData.categoryItems ?? []) {
                                          portfolioDetailVM.orderStatusId
                                              .addAll(filterItem.value);
                                        }
                                      } else if (filterData.category ==
                                          "Date") {
                                        for (OrderFilterItems filterItem
                                        in filterData.categoryItems ?? []) {
                                          portfolioDetailVM.fromDate =
                                              filterItem.fromDate;
                                          portfolioDetailVM.toDate =
                                              filterItem.toDate;
                                        }
                                      }
                                    }
                                    innerSetState(() {});
                                    portfolioDetailVM
                                        .getAllTransactionHistoryInvestmentData(
                                        1, widget.appreciateId,orderFilterValue.getSelectedId);
                                    portfolioDetailVM
                                        .getAllTransactionHistoryWithdrawalData(
                                        1, widget.appreciateId,orderFilterValue.getSelectedId);
                                    portfolioDetailVM.setIsShowFilter = true;
                                    Navigator.pop(context);
                                  }
                                  else {
                                    portfolioDetailVM
                                        .getAllTransactionHistoryInvestmentData(
                                        1, widget.appreciateId,orderFilterVM.getSelectedId);
                                    portfolioDetailVM
                                        .getAllTransactionHistoryWithdrawalData(
                                        1, widget.appreciateId,orderFilterVM.getSelectedId);
                                    if(portfolioDetailVM.getSelectedFilter.isEmpty){
                                      portfolioDetailVM.setIsShowFilter = false;
                                    }else{
                                      portfolioDetailVM.setIsShowFilter = true;
                                    }

                                    Navigator.pop(context);
                                  }
                                },
                                title: AppLocalizations.of(context)!.apply,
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
                  });
                }

              }),
        ));
  }

  void clearFilter(){


        portfolioDetailVM.clearSelectedFilter();
        portfolioDetailVM.orderStatusId.clear();
        portfolioDetailVM.fromDate = null;
        portfolioDetailVM.toDate = null;
        orderFilterVM.clearValue();
        portfolioDetailVM.getAllTransactionHistoryInvestmentData(1, widget.appreciateId,orderFilterVM.getSelectedId);
        portfolioDetailVM.getAllTransactionHistoryWithdrawalData(1, widget.appreciateId,orderFilterVM.getSelectedId);

  }

  Widget subWidget(orderData) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.sp),
      child: InkWell(
        key: Key('goForDetail'),
        onTap: () {
          print("========orderData.orderId======");
          print(orderData.orderId);
          CustomNavigation.push(InvestmentOrderDetailScreen(
              orderId: orderData.orderId.toString()),then: (){
            print("========startorderData.orderId======");
            Provider.of<OrderFilterVM>(context, listen: false).getOrderFilterData();
            portfolioDetailVM.getAllTransactionHistoryInvestmentData(
                1, widget.appreciateId,orderFilterVM.getSelectedId);
            portfolioDetailVM.getAllTransactionHistoryWithdrawalData(
                1, widget.appreciateId,orderFilterVM.getSelectedId);
          });
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                padding: EdgeInsets.symmetric(horizontal: 8.sp, vertical: 4.sp),
                decoration: BoxDecoration(
                    color: orderStatus(
                        orderData!.statusDetails!.systemText ?? '')["bgColor"],
                    borderRadius: BorderRadius.circular(120.sp)),
                child: Text(
                    orderStatus(
                            orderData.statusDetails!.systemText ?? '')["status"]
                        .toString()
                        .toUpperCase(),
                    style: textTheme().bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 0,
                        fontSize: 10.sp,
                        color: orderStatus(
                            orderData.statusDetails!.systemText ??
                                '')["textColor"]))),
            SizedBox(height: 6.sp),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                    orderType(
                        orderData.orderType ?? "", orderData.paymentType ?? ""),
                    // AppLocalizations.of(context)!.one_time,
                    style: textTheme().bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 0,
                        fontSize: 14.sp,
                        color: setColor(
                            light: lightBodyTextColor,
                            dark: darkBodyTextColor))),
                if (orderData.amountObject?.amount != null)
                  Text("₹${commaValue(double.parse(orderData.amountObject?.amount))}",
                      style: textTheme().titleSmall?.copyWith(
                          fontSize: 14.sp,
                          height: 0,
                          color: setColor(
                              light: lightTextColor,
                              dark: darkTextColor),
                          fontWeight: FontWeight.w600)),
              ],
            ),
            SizedBox(height: 2.sp),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                    (orderData.createdAt == null || orderData.createdAt == '')
                        ? ''
                        : DateFormat("d MMM, y").format(
                            DateFormat("y-MM-dd'T'HH:mm:ss.SSSSSS")
                                .parse(orderData.createdAt ?? "")),
                    style: textTheme().bodySmall?.copyWith(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          height: 0,
                          color: setColor(
                              light: lightBodyTextColor,
                              dark: darkSuccessTextColor),
                        )),
                Row(
                  children: [
                    if (orderData.units != null) ...[
                      Text(
                          '${AppLocalizations.of(context)!.unit}: ${double.parse(orderData.units).toPrecision(2)}',
                          style: textTheme().bodySmall?.copyWith(
                              fontSize: 12.sp,
                              height: 0,
                              color: setColor(
                                  light: lightBodyTextColor,
                                  dark: darkSuccessTextColor),
                              fontWeight: FontWeight.normal)),
                      SizedBox(width: 4.sp),

                    ],
                    if (orderData.navObject?.amount != null) ...[
                      const Dot(),
                      SizedBox(width: 4.sp),
                      Text('NAV: ${double.parse(orderData.navObject?.amount).toPrecision(2) }',
                          style: textTheme().bodySmall?.copyWith(
                              fontSize: 12.sp,
                              height: 0,
                              color: setColor(
                                  light: lightBodyTextColor,
                                  dark: darkSuccessTextColor),
                              fontWeight: FontWeight.normal)),
                    ]
                  ],
                )
              ],
            ),
            SizedBox(height: 8.sp),
            Divider(color: lightPrimaryDividerColor)
          ],
        ),
      ),
    );
  }

  Widget tabData(
      {required String title,
      required int index,
      bool isShownDot = true,
      required int selectedIndex}) {
    return Row(children: [
      Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Text(title,
              style: textTheme().titleMedium?.copyWith(
                  fontWeight: index == selectedIndex
                      ? FontWeight.w800
                      : FontWeight.w500,
                  height: 0,
                  fontSize: 14.sp,
                  color: index == selectedIndex
                      ? setColor(light: lightTitleColor, dark: darkTitleColor)
                      : setColor(
                          light: lightInActiveColor,
                          dark: darkInActiveColor)))),
      if (isShownDot)
        Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
                color: setColor(
                    light: lightFillIndigoBackground,
                    dark: darkFillIndigoBackground),
                shape: BoxShape.circle))
    ]);
  }
}

class MutualFund {
  final String name;
  final String price;
  final String returnPercentage;
  final bool isActiveSIP;

  MutualFund({
    required this.name,
    required this.price,
    required this.returnPercentage,
    required this.isActiveSIP,
  });
}
