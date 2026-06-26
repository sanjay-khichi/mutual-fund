import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/common_key_value_widget.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart' as tab;
import 'package:mf_flutter/presentation/common/disable_scroll_glow.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/common/top_indicator.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/data_not_available_widget.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/all_order_and_transaction_history_screen.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/investment_order_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/widgets/pl_skeletone.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/widgets/transaction_skeleton.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/porfolio_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/portfolio_detail_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/mixpanel.dart';

class PortfolioDetailScreen extends StatefulWidget {
  final String id;
  final String schemeName;
  final String schemeId;
  final String? appreciateId;
  final bool fromActivity;

  const PortfolioDetailScreen(
      {super.key,
      required this.id,
      required this.schemeName,
      required this.fromActivity,
      required this.schemeId,
      this.appreciateId
      });

  @override
  State<PortfolioDetailScreen> createState() => _PortfolioDetailScreenState();
}

class _PortfolioDetailScreenState extends State<PortfolioDetailScreen> with TickerProviderStateMixin {
  TabController? tabController;

  TabController? sipTabController;
  late PortfolioDetailVM portfolioDetailVM;

  final fundDetailVM = Provider.of<FundDetailVM>(NavigationService.navigatorKey.currentContext!,listen: false);
  @override
  void initState() {
    portfolioDetailVM = PortfolioDetailVM();
    tabController = TabController(length: 3, vsync: this);
    sipTabController = TabController(length: 3, vsync: this);
    initApi();
    super.initState();
  }

  initApi(){
    fundDetailVM.fetchFundDetailOverviewData(appreciateId: widget.schemeId, companyType: 'appreciate_id');
    fundDetailVM.getFundData(appreciateId: widget.schemeId, companyType: 'appreciate_id');
    portfolioDetailVM.getPortfolioData(mfId: widget.id);
    portfolioDetailVM.getWithdrawDetails(widget.id);
    portfolioDetailVM.init(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    return PopScope(
      onPopInvoked: (didPop) {
        print("===========PopScope=======");
        final portfolioProvider = Provider.of<PortfolioProvider>(context,listen: false);
        portfolioProvider.getPortfolioData();
        portfolioProvider.getPortfolioMutualFundData();
        print("===========End---PopScope=======");
      },
      child: widget.fromActivity? ChangeNotifierProvider<PortfolioDetailVM>(
        create: (context) => portfolioDetailVM,
        child: Consumer<PortfolioDetailVM>(builder: (context, value, child) {
          return bodyItem(value);


        }),
      ) :
      Scaffold(
        backgroundColor: setColor(
            light: lightScaffoldBackground, dark: darkScaffoldBackground),
        body: ChangeNotifierProvider<PortfolioDetailVM>(
          create: (context) => portfolioDetailVM,
          child: Consumer<PortfolioDetailVM>(builder: (context, value, child) {
            return GestureDetector(
              onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
              child: SafeArea(
                top: false,
                child: DisableOverscrollGlow(
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: <Widget>[
                      ExtendedSliverAppbar(
                        toolBarColor:setColor(
                            light: lightScaffoldBackground, dark: darkScaffoldBackground),
                        title: Text(
                            widget.schemeName.length > 35
                                ? '${widget.schemeName.substring(0, 35)}...'
                                : widget.schemeName,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: textTheme().bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                                color: setColor(light: lightTextColor, dark: darkTextColor))),
                        leading: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: commonBack(
                            key: ValueKey("back_key"),
                            isLastScreen:false,
                          ),
                        ),
                        background: Stack(
                          children: <Widget>[
                            Container(
                              color: setColor(
                                  light: lightScaffoldBackground, dark: darkScaffoldBackground),
                              padding: EdgeInsets.only(
                                top: kToolbarHeight + statusBarHeight,
                                bottom: 0,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: <Widget>[
                                    Padding(
                                      padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
                                      child: Visibility(
                                        visible: !widget.fromActivity,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    widget.schemeName,
                                                    style: textTheme()
                                                        .headlineLarge
                                                        ?.copyWith(fontWeight: FontWeight.w800, fontSize: 18),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Row(
                                                    children: [
                                                      Text(
                                                        AppLocalizations.of(context)!.equity,
                                                        style: textTheme()
                                                            .bodyMedium
                                                            ?.copyWith(fontWeight: FontWeight.normal),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      const Dot(),
                                                      const SizedBox(width: 10),
                                                      Text(
                                                        AppLocalizations.of(context)!.small_cap,
                                                        style: textTheme()
                                                            .bodyMedium
                                                            ?.copyWith(fontWeight: FontWeight.normal),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 20),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 8.0),
                                              child: InkWell(
                                                onTap: () {
                                                  CustomNavigation.push(
                                                    FundDetailScreen(
                                                      isLastScreen: false,
                                                      appreciateId: widget.schemeId,
                                                    ),
                                                  );
                                                },
                                                child: SvgPicture.asset(
                                                  Assets.packages_mf_flutter_icons_mutual_funds_forward_icon_svg,
                                                  colorFilter: ColorFilter.mode(
                                                    setColor(
                                                      light: lightPrimaryIconColor,
                                                      dark: darkPrimaryIconColor,
                                                    ),
                                                    BlendMode.srcIn,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),),
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                              (BuildContext context, int index) {
                            return bodyItem(value);
                          },
                          childCount: 1,
                        ),
                      )

                    ],
                  ),
                ),
              ),
            );

          }),
        ),
      ),
    );
  }

  Widget bodyItem(PortfolioDetailVM value) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 24.sp),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.sp),
          value.isLoading
              ? PlSkeleton()
              : Padding(
            padding: EdgeInsets.only(bottom: 0.h, top: 20.h),
            child: Column(
              children: [
                Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      value.portfolioTotalDailyPLResponse.data == null
                          ? const SizedBox.shrink(): Container(
                        width: double.infinity,
                        height: 250.h,
                        decoration: BoxDecoration(
                          color: value.getcurrentIndexForPL == 0
                              ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),failOpacity: 0.1,successOpacity: 0.1,neutralOpacity: 0.05)
                              : value.getcurrentIndexForPL == 2
                              ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),failOpacity: 0.1,successOpacity: 0.1,neutralOpacity: 0.05)
                              : Colors.white,
                          border: Border.all(
                            color: value.getcurrentIndexForPL == 0
                                ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),failOpacity: 0.6,successOpacity: 0.6,neutralOpacity: 0.6)
                                : value.getcurrentIndexForPL == 2
                                ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),failOpacity: 0.6,successOpacity: 0.6,neutralOpacity: 0.6)
                                : Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(16.sp),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  value.getcurrentIndexForPL == 0
                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value!.toStringAsFixed(2)))}"
                                      : value.getcurrentIndexForPL == 2
                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value!.toString()).toPrecision(2))}"
                                      : '',
                                  style: textTheme().titleLarge?.copyWith(
                                      color: value.getcurrentIndexForPL == 0
                                          ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),failOpacity: 1,successOpacity: 1,neutralOpacity: 1)
                                          : value.getcurrentIndexForPL == 2
                                          ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),failOpacity: 1,successOpacity: 1,neutralOpacity: 1)
                                          : Colors.white,
                                      height: 0,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 24.sp),
                                ),
    if((value.getcurrentIndexForPL == 0 && value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value!=0) || (value.getcurrentIndexForPL == 2 && value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value!=0))...[
                                SizedBox(width: 12.sp),
                                Container(
                                  padding: EdgeInsets.all(3.sp),
                                  decoration: BoxDecoration(
                                      color: value.getcurrentIndexForPL == 0
                                          ? (double.parse(
                                          (value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value ??
                                              0)
                                              .toString()) >=
                                          0)
                                          ? setColor(
                                          light: lightFillSuccessBackground,
                                          dark: darkFillSuccessBackground)
                                          : setColor(
                                          light: lightWarningTextColor,
                                          dark: darkWarningTextColor)
                                          : value.getcurrentIndexForPL == 2
                                          ? (double.parse((value.portfolioTotalDailyPLResponse.data!.pnl!.daily!
                                          .value ??
                                          0)
                                          .toString()) >=
                                          0)
                                          ? setColor(
                                          light:
                                          lightFillSuccessBackground,
                                          dark: darkFillSuccessBackground)
                                          : setColor(
                                          light: lightWarningTextColor,
                                          dark: darkWarningTextColor)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(5.sp)),
                                  child: Icon(
                                      value.getcurrentIndexForPL == 0
                                          ? (double.parse(
                                          (value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value ??
                                              0)
                                              .toString()) >=
                                          0)
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward
                                          : value.getcurrentIndexForPL == 2
                                          ? (double.parse((value.portfolioTotalDailyPLResponse.data!.pnl!.daily!
                                          .value ??
                                          0)
                                          .toString()) >=
                                          0)
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward
                                          : null,
                                      color: setColor(
                                          light: lightFillBackground,
                                          dark: darkFillBackground),
                                      size: 10.sp),
                                ),
                                SizedBox(width: 4.sp),
                                Text(
                                  value.getcurrentIndexForPL == 0
                                      ? "${value.portfolioTotalDailyPLResponse.data!.pnl!.total!.absoluteReturn.toStringAsFixed(2) ?? ''}%"
                                      : value.getcurrentIndexForPL == 2
                                      ? "${value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.absoluteReturn.toStringAsFixed(2) ?? ''}%"
                                      : '',
                                  style: textTheme().bodyLarge?.copyWith(
                                    height: 0,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: value.getcurrentIndexForPL == 0
                                        ? (double.parse((value.portfolioTotalDailyPLResponse.data!.pnl!.total!
                                        .value ??
                                        0)
                                        .toString()) >=
                                        0)
                                        ? setColor(
                                        light: lightSuccessTextColor,
                                        dark: darkSuccessTextColor)
                                        : setColor(
                                        light: lightWarningTextColor,
                                        dark: darkWarningTextColor)
                                        : value.getcurrentIndexForPL == 2
                                        ? (double.parse((value.portfolioTotalDailyPLResponse.data!.pnl!
                                        .daily!.value ??
                                        0)
                                        .toString()) >=
                                        0)
                                        ? setColor(
                                        light: lightSuccessTextColor,
                                        dark: darkSuccessTextColor)
                                        : setColor(
                                        light: lightWarningTextColor,
                                        dark: darkWarningTextColor)
                                        : Colors.white,
                                  ),
                                ),
    ],


                              ],
                            ),
                            SizedBox(height: 150.sp,)
                          ],
                        ),
                      ),
                      Positioned(
                        child: IntrinsicWidth(
                          child: DefaultTabController(
                            length: 3,
                            child: SizedBox(
                              height: 30.sp,
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(12.0.sp),
                                    bottomRight: Radius.circular(12.0.sp)),
                                child: Material(
                                  color: setColor(
                                      light: lightFillBackground,
                                      dark: darkFillBackground),
                                  child: tab.TabBar(
                                    unselectedLabelColor: Colors.red,
                                    isScrollable: true,
                                    indicatorSize: TabBarIndicatorSize.tab,
                                    indicator: TopIndicator(),
                                    tabs: [
                                      Padding(
                                          padding: EdgeInsets.only(
                                              left: 14.sp, right: 14.sp),
                                          child: Text(
                                            "Total P&L",
                                            style: textTheme().labelMedium?.copyWith(
                                                height: 0,
                                                fontSize: 12.sp,
                                                fontWeight: value.getcurrentIndexForPL == 0
                                                    ? FontWeight.w700
                                                    : FontWeight.w400,
                                                color: value.getcurrentIndexForPL == 0
                                                    ? setColor(
                                                    light:
                                                    lightCaptionTextColor,
                                                    dark:
                                                    darkCaptionTextColor)
                                                    : setColor(
                                                    light: lightInActiveColor,
                                                    dark: darkInActiveColor)),
                                          )),
                                      Container(
                                        width: 5.sp,
                                        height: 5.sp,
                                        decoration: BoxDecoration(
                                            color: setColor(
                                                light: lightFillIndigoBackground,
                                                dark: darkFillIndigoBackground),
                                            shape: BoxShape.circle),
                                      ),
                                      Padding(
                                          padding: EdgeInsets.only(
                                              left: 14.sp, right: 14.sp),
                                          child: Text(
                                            "Day’s P&L",
                                            style: textTheme().labelMedium?.copyWith(
                                                height: 0,
                                                fontSize: 12.sp,
                                                fontWeight: value.getcurrentIndexForPL == 2
                                                    ? FontWeight.w700
                                                    : FontWeight.w400,
                                                color: value.getcurrentIndexForPL == 2
                                                    ? setColor(
                                                    light:
                                                    lightCaptionTextColor,
                                                    dark:
                                                    darkCaptionTextColor)
                                                    : setColor(
                                                    light: lightInActiveColor,
                                                    dark: darkInActiveColor)),
                                          ))
                                    ],
                                    onTap: (position) {
                                      if (position == 0) {
                                        MixPanel.mixpanelTrack('P&L click', true,
                                            'Mutual Fund home screen',
                                            extraData: {
                                              'clickedOn': 'Total P&L'
                                            });
                                      } else {
                                        MixPanel.mixpanelTrack('P&L click', true,
                                            'Mutual Fund home screen',
                                            extraData: {
                                              'clickedOn': 'Day\'s P&L'
                                            });
                                      }
                                      setState(() {
                                        value.updateTabValue(position);
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom:- 5.h, // This positions the child widget to overlap 25 pixels from the bottom of the parent.
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: 16.sp,
                              right: 16.sp,
                              top: 12.sp,
                              bottom: 15.sp),
                          decoration: BoxDecoration(
                            color: setColor(
                                light: lightFillBackground,
                                dark: darkFillBackground),
                            borderRadius: BorderRadius.circular(16.sp),
                          ),
                          child:Column(
                            children: [
                              keyValueWidget(
                                  firstKey: AppLocalizations.of(context)!.invested,
                                  firstValue: value
                                      .portfolioTotalDailyPLResponse.data!.investedAmount !=
                                      null
                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.investedAmount.toStringAsFixed(2)))}"
                                      : "₹-",
                                  secondKey: AppLocalizations.of(context)!.current,
                                  secondValue: value
                                      .portfolioTotalDailyPLResponse.data!.currentValue !=
                                      null
                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.currentValue!.toStringAsFixed(2)))}"
                                      : "₹-"),
                              SizedBox(height: 20.sp),
                              keyValueWidget(
                                  firstKey: 'XIRR',
                                  firstValue: value.portfolioTotalDailyPLResponse.data!.xirr != null
                                      ? "${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.xirr.toString()))} %"
                                      : "-",
                                  secondKey: AppLocalizations.of(context)!.total_units,
                                  secondValue: value
                                      .portfolioTotalDailyPLResponse.data!.totalUnits !=
                                      null
                                      ? commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.totalUnits!.toStringAsFixed(2)))
                                      : "-"),
                              SizedBox(height: 20.sp),
                              keyValueWidget(
                                  firstKey: AppLocalizations.of(context)!.current_nav,
                                  firstValue: value
                                      .portfolioTotalDailyPLResponse.data!.currentNav !=
                                      null
                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.currentNav!.toStringAsFixed(2)))}"
                                      : "₹-",
                                  secondKey: AppLocalizations.of(context)!.average_nav,
                                  secondValue: value.portfolioTotalDailyPLResponse.data!.avgNav !=
                                      null
                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.avgNav.toStringAsFixed(2)))}"
                                      : "₹-"),
                            ],
                          ) ,
                          //height: 100,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 35.sp,
          ),
          Text(AppLocalizations.of(context)!.transaction_history,
              style: textTheme()
                  .titleMedium
                  ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w800, height: 0)),
          Padding(
            padding: EdgeInsets.only(top: 25.sp),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                        padding: EdgeInsets.only(bottom: 20.sp, top: 52.sp),
                        width: MediaQuery.sizeOf(context).width.w,
                        decoration: BoxDecoration(
                            color: setColor(light: pureWhite, dark: darkScaffoldBackground),
                            borderRadius: BorderRadius.circular(16.sp),
                            boxShadow: [
                              BoxShadow(
                                  color: greyColor.withOpacity(0.5),
                                  blurRadius: 16,
                                  offset: const Offset(0, 0)),
                            ]),
                        child:CommonResponse(
                          responseData: value.orderListData,
                          noDataWidget: DataNotAvailable(),
                          shimmerEffect: TransactionSkeleton(length: 4),
                          child: isNotEmptyCondition(value.orderListData.data?.orderList)==false?DataNotAvailable():Column(
                            children: [
                              ListView.builder(
                                  padding: EdgeInsets.zero,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: value.orderListData.data?.orderList!.length,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final orderData = value.orderListData.data?.orderList![index];
                                    print("======value.orderListData.data?.orderList!.length");
                                    print(value.orderListData.data?.orderList!.length);
                                    return Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 16.sp),
                                      child: InkWell(
                                        key: Key('goForDetail'),
                                        onTap: () {

                                          CustomNavigation.push(InvestmentOrderDetailScreen(
                                              orderId: orderData.orderId.toString()),then: (){
                                            initApi();
                                          });
                                        },
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 8.sp, vertical: 4.sp),
                                                decoration: BoxDecoration(
                                                    color: orderStatus(orderData!.statusDetails!.systemText ?? '')["bgColor"],
                                                    borderRadius: BorderRadius.circular(120.sp)),
                                                child: Text(
                                                    orderStatus(orderData.statusDetails!.systemText ?? '')["status"].toString().toUpperCase(),
                                                    style: textTheme().bodyMedium?.copyWith(
                                                        fontWeight: FontWeight.w700,
                                                        height: 0,
                                                        fontSize: 10.sp,
                                                        color: orderStatus(orderData.statusDetails!.systemText ?? '')["textColor"]))),
                                            SizedBox(height: 6.sp),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                    orderType(orderData.orderType??"",orderData.paymentType??""),
                                                    // AppLocalizations.of(context)!.one_time,
                                                    style: textTheme().bodyMedium?.copyWith(
                                                        fontWeight: FontWeight.w600,
                                                        height: 0,
                                                        fontSize: 14.sp,
                                                        color: setColor(
                                                            light: lightBodyTextColor,
                                                            dark: darkBodyTextColor))),
                                                if(orderData.amountObject?.amount!=null)
                                                  Text("₹${commaValue(double.parse(orderData.amountObject!.amount!)) }",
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
                                                    (orderData.createdAt == null ||
                                                        orderData.createdAt == '')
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
                                                Row(children: [
                                                  if (orderData.units != null) ...[
                                                    Text('${AppLocalizations.of(context)!.unit}: ${ double.parse(orderData.units!).toPrecision(2)}',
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
                                                    Text('NAV: ${double.parse(orderData.navObject!.amount!).toPrecision(2)}',
                                                        style: textTheme().bodySmall?.copyWith(
                                                            fontSize: 12.sp,
                                                            height: 0,
                                                            color: setColor(
                                                                light: lightBodyTextColor,
                                                                dark: darkSuccessTextColor),
                                                            fontWeight: FontWeight.normal)),
                                                  ]
                                                ],)
                                              ],
                                            ),
                                            SizedBox(height: 8.sp),
                                            Divider(color: lightPrimaryDividerColor)
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                              if((value.orderListData.data?.orderList!.length??0) >= 4)...[
                                SizedBox(height: 8.sp),
                                InkWell(
                                  key: ValueKey('viewAll'),
                                  onTap: () {
                                    MixPanel.mixpanelTrack(
                                        'view all orders', true, 'Portfolio detail screen');
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => AllOrderAndTransactionHistoryScreen(
                                                appreciateId: widget.id,
                                                title: AppLocalizations.of(context)!.transaction_history,
                                                fromAllOrder: false,
                                                id: widget.id,
                                                schemeName: widget.schemeName))).then((value) {
                                                  initApi();
                                                });
                                  },
                                  child: Text(
                                      AppLocalizations.of(context)!.view_all,
                                      style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                          color: lightPrimary)),
                                ),
                              ]
                            ],
                          ),
                        )
                    ),
                    Positioned(
                      top: -10,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: <Widget>[
                          DefaultTabController(
                            length: 3,
                            child: Container(
                              height: 42.w,
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                    blurRadius: 10.0,
                                    offset: const Offset(0, 0),
                                    color: containerShadow.withOpacity(0.1))
                              ]),
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(16.0.sp),
                                    bottomRight: Radius.circular(16.0.sp)),
                                child: Material(
                                  color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                  child: tab.TabBar(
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
                                        insets: EdgeInsets.symmetric(horizontal: 40.sp)),
                                    tabs: [
                                      Padding(
                                          padding: EdgeInsets.only(left: 14.sp, right: 14.sp),
                                          child: Text(
                                              AppLocalizations.of(context)!.investment,
                                              style: textTheme().titleMedium?.copyWith(
                                                  fontWeight: value.getCurrentIndex == 0?FontWeight.w800:FontWeight.w500,
                                                  height: 0,
                                                  fontSize: 14.sp,
                                                  color: value.getCurrentIndex == 0
                                                      ? setColor(
                                                      light: lightTitleColor, dark: darkTitleColor)
                                                      : setColor(
                                                      light: lightInActiveColor,
                                                      dark: darkInActiveColor)))),
                                      IgnorePointer(
                                        child: Container(
                                            width: 5.sp,
                                            height: 5.sp,
                                            decoration:
                                            BoxDecoration(color: disabledCheck, shape: BoxShape.circle)),
                                      ),
                                      Padding(
                                          padding: EdgeInsets.only(left: 14.sp, right: 14.sp),
                                          child: Text(
                                              AppLocalizations.of(context)!.withdrawal,
                                              style: textTheme().titleMedium?.copyWith(

                                                  fontWeight: value.getCurrentIndex == 2?FontWeight.w800:FontWeight.w500,
                                                  height: 0,
                                                  fontSize: 14.sp,
                                                  color: value.getCurrentIndex == 2
                                                      ? setColor(
                                                      light: lightTitleColor, dark: darkTitleColor)
                                                      : setColor(
                                                      light: lightInActiveColor,
                                                      dark: darkInActiveColor))))
                                    ],
                                    onTap: (position) {
                                      value.updateTransactionHistoryIndex(position);
                                      if (position == 0) {
                                        MixPanel.mixpanelTrack(
                                            'View portfolio', true, 'portfolio detail screen',
                                            extraData: {'clickedOn': 'Investments'});
                                      } else {
                                        MixPanel.mixpanelTrack(
                                            'View portfolio', true, 'portfolio detail screen',
                                            extraData: {'clickedOn': 'Withdrawals'});
                                      }
                                      value.updateTransactionHistoryIndex(position);
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            left: -9.8,
                            child: SizedBox(
                              height: 10.0,
                              width: 10.0,
                              child: CustomPaint(
                                painter: TrianglePainter(),
                              ),
                            ),
                          ),
                          Positioned(
                            right: -9.8,
                            child: SizedBox(
                              height: 10.0,
                              width: 10.0,
                              child: CustomPaint(
                                painter: UpsideDownTrianglePainter(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Visibility(
            visible: !widget.fromActivity,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20, top: 30),
              child: Row(
                children: [
                  Expanded(
                      child: CommonElevatedButton(
                          height: 43.sp,
                          borderRadius: 16.sp,
                          key: const ValueKey('withdraw_button'),
                          showBorder: true,
                          text: AppLocalizations.of(context)!.withdraw,
                          onPressed: () {
                            print(widget.schemeId);
                            print(widget.id);
                            print(value);
                            value.manageClick(context, widget.schemeId, value, widget.id);
                            MixPanel.mixpanelTrack('place order', true, 'Portfolio detail screen');
                          },
                          textColor: setColor(light: lightTitleColor, dark: darkTitleColor),
                          borderColor: buttonColor,
                          backgroundColor: pureWhite)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: CommonElevatedButton(
                          height: 43.sp,
                          borderRadius: 16.sp,
                          textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                          text: AppLocalizations.of(context)!.invest_more,
                          backgroundColor: buttonColor,
                          onPressed: () {
                            print(fundDetailVM.getFundDetailOverviewModel.status.toString());
                            print(fundDetailVM.getFundDetailOverviewModel.message.toString());
                            // /fundDataResponse
                            CustomNavigation.push(OneTimeInvestmentPage(
                              data: fundDetailVM.getFundDetailOverviewModel.data!,
                              appreciateId: widget.schemeId,
                              name: widget.schemeName,
                              risk: fundDetailVM.fundDataResponse.data!.risk!,
                              type: fundDetailVM.fundDataResponse.data!.type!,
                              category: fundDetailVM.fundDataResponse.data!.cmotsCategory!,
                              mfId: widget.id,
                              index: 0,
                            ));
                            // commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                            MixPanel.mixpanelTrack('invest more', true, 'Portfolio detail screen');
                          })),
                ],
              ),
            ),
          ),
         if(!widget.fromActivity) SizedBox(height: 100,)
        ],
      ),
    );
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
