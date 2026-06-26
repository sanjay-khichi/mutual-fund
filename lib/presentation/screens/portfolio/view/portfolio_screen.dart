import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart'
    as tab;
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/common/top_indicator.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/data_not_available_widget.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/mutual_funds.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/portfolio_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/widgets/my_mutual_fund_skeleton.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/porfolio_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  late PortfolioProvider portfolioProvider;
  RefreshController? _refreshController;

  void _onRefresh() async {
    setState(() {
      portfolioProvider.pageNo = 1;
      portfolioProvider.mutualFundList.clear();
    });
    _onLoading();
    _refreshController!.refreshCompleted();
  }

  void _onLoading() async {
    await portfolioProvider.getPortfolioMutualFundNextData();
    _refreshController!.loadComplete();
  }

  @override
  void initState() {
    portfolioProvider = PortfolioProvider();
    portfolioProvider.getPortfolioData();
    _refreshController = RefreshController(initialRefresh: false);
    // portfolioProvider.getMyMutualFundData(nextPage: 1);
    portfolioProvider.getPortfolioMutualFundData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return ChangeNotifierProvider<PortfolioProvider>(
      create: (context) => portfolioProvider,
      child: Consumer<PortfolioProvider>(
        builder: (context, value, child) => Scaffold(
          appBar: AppBar(
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
                child:
                    commonBack(key: ValueKey("back_key"), isLastScreen: true),
              )),
          body: SmartRefresher(
            enablePullDown: true,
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
            child: SingleChildScrollView(
              key: const ValueKey('portfolioScroll'),
              child: Padding(
                padding: EdgeInsets.zero,
                // EdgeInsets.symmetric(horizontal: 24.sp, ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 6.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.sp,
                      ),
                      child: Text(AppLocalizations.of(context)!.portfolio,
                          style: textTheme().headlineMedium?.copyWith(
                              height: 0,
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w800)),
                    ),
                    value.isLoading
                        ? headerShimmer()
                        : value.portfolioTotalDailyPLResponse.data == null
                            ? const DataNotAvailable(
                                margin: EdgeInsets.symmetric(vertical: 10))
                            : Padding(
                                padding: EdgeInsets.only(
                                    bottom: 28.h,
                                    top: 20.h,
                                    left: 24.w,
                                    right: 24.w),
                                child: Center(
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    alignment: Alignment.topCenter,
                                    children: <Widget>[
                                      Container(
                                        width: double.infinity,
                                        height: 150.h,
                                        decoration: BoxDecoration(
                                          color: value.currentIndex == 0
                                              ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),neutralOpacity: 0.05,successOpacity: 0.1,failOpacity: 0.1)
                                              : value.currentIndex == 2
                                                  ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),neutralOpacity: 0.05,successOpacity: 0.1,failOpacity: 0.1)
                                                  : Colors.white,
                                          border: Border.all(
                                            color: value.currentIndex == 0
                                                ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),neutralOpacity: 0.6,successOpacity: 0.6,failOpacity: 0.6)
                                                : value.currentIndex == 2
                                                    ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),neutralOpacity: 0.6,successOpacity: 0.6,failOpacity: 0.6)
                                                    : Colors.white,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(16.sp),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  value.currentIndex == 0
                                                      ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value!.toStringAsFixed(2)))}"
                                                      : value.currentIndex == 2
                                                          ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value!.toString()).toPrecision(2))}"
                                                          : '',
                                                  style: textTheme()
                                                      .titleLarge
                                                      ?.copyWith(
                                                          color: value.currentIndex ==
                                                                  0
                                                              ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),neutralOpacity: 1,successOpacity: 1,failOpacity: 1)
                                                              : value.currentIndex ==
                                                                      2
                                                                  ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),neutralOpacity: 0.6,successOpacity: 0.6,failOpacity: 0.6)
                                                                  : Colors
                                                                      .white,
                                                          height: 0,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          fontSize: 24.sp),
                                                ),
                                                if((value.currentIndex == 0 && value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value!=0)||(value.currentIndex == 2 && value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value!=0))...
                                                [
                                                SizedBox(width: 12.sp),
                                                Container(
                                                  padding: EdgeInsets.all(3.sp),
                                                  decoration: BoxDecoration(
                                                      color: value.currentIndex == 0
                                                          ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value.toString()),neutralOpacity: 1,successOpacity: 1,failOpacity: 1)
                                                          : value.currentIndex ==
                                                                  2
                                                              ? portfolioBg(val: double.parse(value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value.toString()),neutralOpacity: 1,successOpacity: 1,failOpacity: 1)
                                                              : Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5.sp)),
                                                  child: Icon(
                                                      value.currentIndex == 0
                                                          ? double.parse((value
                                                                              .portfolioTotalDailyPLResponse
                                                                              .data!
                                                                              .pnl!
                                                                              .total!
                                                                              .value ??
                                                                          0)
                                                                      .toString()) >=
                                                                  0
                                                              ? Icons
                                                                  .arrow_upward
                                                              : Icons
                                                                  .arrow_downward
                                                          : value.currentIndex ==
                                                                  2
                                                              ? double.parse((value
                                                                                  .portfolioTotalDailyPLResponse.data!.pnl!.daily!.value ??
                                                                              0)
                                                                          .toString()) >=
                                                                      0
                                                                  ? Icons
                                                                      .arrow_upward
                                                                  : Icons
                                                                      .arrow_downward
                                                              : null,
                                                      color: setColor(
                                                          light:
                                                              lightFillBackground,
                                                          dark:
                                                              darkFillBackground),
                                                      size: 10.sp),
                                                ),
                                                SizedBox(width: 4.sp),
                                                Text(
                                                  value.currentIndex == 0
                                                      ? "${value.portfolioTotalDailyPLResponse.data!.pnl!.total!.absoluteReturn.toStringAsFixed(2) ?? ''}%"
                                                      : value.currentIndex == 2
                                                          ? "${value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.absoluteReturn.toStringAsFixed(2) ?? ''}%"
                                                          : '',
                                                  style:
                                                      textTheme()
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            height: 0,
                                                            fontSize: 12.sp,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            color: value.currentIndex ==
                                                                    0
                                                                ? double.parse((value.portfolioTotalDailyPLResponse.data!.pnl!.total!.value ?? 0)
                                                                            .toString()) >=
                                                                        0
                                                                    ? setColor(
                                                                        light:
                                                                            lightSuccessTextColor,
                                                                        dark:
                                                                            darkSuccessTextColor)
                                                                    : setColor(
                                                                        light:
                                                                            lightWarningTextColor,
                                                                        dark:
                                                                            darkWarningTextColor)
                                                                : value.currentIndex ==
                                                                        2
                                                                    ? double.parse((value.portfolioTotalDailyPLResponse.data!.pnl!.daily!.value ?? 0).toString()) >=
                                                                            0
                                                                        ? setColor(
                                                                            light:
                                                                                lightSuccessTextColor,
                                                                            dark:
                                                                                darkSuccessTextColor)
                                                                        : setColor(
                                                                            light:
                                                                                lightWarningTextColor,
                                                                            dark:
                                                                                darkWarningTextColor)
                                                                    : Colors
                                                                        .white,
                                                          ),
                                                ),],

                                              ],
                                            ),
                                            SizedBox(
                                              height: 30.sp,
                                            )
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
                                                    bottomLeft: Radius.circular(
                                                        12.0.sp),
                                                    bottomRight:
                                                        Radius.circular(
                                                            12.0.sp)),
                                                child: Material(
                                                  color: setColor(
                                                      light:
                                                          lightFillBackground,
                                                      dark: darkFillBackground),
                                                  child: tab.TabBar(
                                                    unselectedLabelColor:
                                                        Colors.red,
                                                    isScrollable: true,
                                                    indicatorSize:
                                                        TabBarIndicatorSize.tab,
                                                    indicator: TopIndicator(),
                                                    tabs: [
                                                      Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 14.sp,
                                                                  right: 14.sp),
                                                          child: Text(
                                                            "Total P&L",
                                                            style: textTheme().labelMedium?.copyWith(
                                                                height: 0,
                                                                fontSize: 12.sp,
                                                                fontWeight: value
                                                                            .currentIndex ==
                                                                        0
                                                                    ? FontWeight
                                                                        .w700
                                                                    : FontWeight
                                                                        .w400,
                                                                color: value.currentIndex ==
                                                                        0
                                                                    ? setColor(
                                                                        light:
                                                                            lightCaptionTextColor,
                                                                        dark:
                                                                            darkCaptionTextColor)
                                                                    : setColor(
                                                                        light:
                                                                            lightInActiveColor,
                                                                        dark:
                                                                            darkInActiveColor)),
                                                          )),
                                                      IgnorePointer(
                                                        child: Container(
                                                          width: 5.sp,
                                                          height: 5.sp,
                                                          decoration: BoxDecoration(
                                                              color: setColor(
                                                                  light:
                                                                      lightFillIndigoBackground,
                                                                  dark:
                                                                      darkFillIndigoBackground),
                                                              shape: BoxShape
                                                                  .circle),
                                                        ),
                                                      ),
                                                      Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                  left: 14.sp,
                                                                  right: 14.sp),
                                                          child: Text(
                                                            "Day’s P&L",
                                                            style: textTheme().labelMedium?.copyWith(
                                                                height: 0,
                                                                fontSize: 12.sp,
                                                                fontWeight: value
                                                                            .currentIndex ==
                                                                        2
                                                                    ? FontWeight
                                                                        .w700
                                                                    : FontWeight
                                                                        .w400,
                                                                color: value.currentIndex ==
                                                                        2
                                                                    ? setColor(
                                                                        light:
                                                                            lightCaptionTextColor,
                                                                        dark:
                                                                            darkCaptionTextColor)
                                                                    : setColor(
                                                                        light:
                                                                            lightInActiveColor,
                                                                        dark:
                                                                            darkInActiveColor)),
                                                          ))
                                                    ],
                                                    onTap: (position) {
                                                      if (position == 0) {
                                                        MixPanel.mixpanelTrack(
                                                            'P&L click',
                                                            true,
                                                            'Mutual Fund home screen',
                                                            extraData: {
                                                              'clickedOn':
                                                                  'Total P&L'
                                                            });
                                                      } else {
                                                        MixPanel.mixpanelTrack(
                                                            'P&L click',
                                                            true,
                                                            'Mutual Fund home screen',
                                                            extraData: {
                                                              'clickedOn':
                                                                  'Day\'s P&L'
                                                            });
                                                      }
                                                      setState(() {
                                                        value.updateTabValue(
                                                            position);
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
                                        bottom: -5
                                            .h, // This positions the child widget to overlap 25 pixels from the bottom of the parent.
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
                                            borderRadius:
                                                BorderRadius.circular(16.sp),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    AppLocalizations.of(
                                                            context)!
                                                        .invested,
                                                    style: textTheme()
                                                        .bodyMedium
                                                        ?.copyWith(
                                                            height: 0,
                                                            color: setColor(
                                                                light:
                                                                    lightBodyTextColor,
                                                                dark:
                                                                    darkBodyTextColor),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  SizedBox(height: 4.sp),
                                                  Text(
                                                    value.portfolioTotalDailyPLResponse.data
                                                                ?.totalInvested !=
                                                            null
                                                        ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data?.totalInvested!.toStringAsFixed(2)))}"
                                                        : "₹-",
                                                    style: textTheme()
                                                        .titleLarge
                                                        ?.copyWith(
                                                            height: 0,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                            fontSize: 14.sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    AppLocalizations.of(
                                                            context)!
                                                        .current,
                                                    style: textTheme()
                                                        .bodyMedium
                                                        ?.copyWith(
                                                            fontSize: 14.sp,
                                                            height: 0,
                                                            color: setColor(
                                                                light:
                                                                    lightBodyTextColor,
                                                                dark:
                                                                    darkBodyTextColor),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  SizedBox(height: 4.sp),
                                                  Text(
                                                    value.portfolioTotalDailyPLResponse.data
                                                                ?.currentValue !=
                                                            null
                                                        ? "₹${commaValue(double.parse(value.portfolioTotalDailyPLResponse.data?.currentValue!.toStringAsFixed(2)))}"
                                                        : "₹-",
                                                    style: textTheme()
                                                        .titleLarge
                                                        ?.copyWith(
                                                            height: 0,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                            fontSize: 14.sp),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          //height: 100,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                    (value.listOfMyMutualFundResponse.data == null ||
                            value.listOfMyMutualFundResponse.data!
                                    .mutualFundList ==
                                null)
                        ? SizedBox.shrink()
                        : Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 24.sp,
                            ),
                            child: Text(
                                '${AppLocalizations.of(context)!.your_mutual_funds} (${value.portfolioMyMutualFundResponse.data?.totalCount ?? 0})',
                                style: textTheme().titleLarge?.copyWith(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w800,
                                      height: 0,
                                    )),
                          ),
                    SizedBox(height: 16.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.sp,
                      ),
                      child: CommonResponse(
                        responseData: value.portfolioMyMutualFundResponse,
                        shimmerEffect: MutualFundListSkeleton(),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 20.sp, horizontal: 16.sp),
                          decoration: BoxDecoration(
                              color: setColor(
                                  light: lightFillBackground,
                                  dark: darkFillBackground),
                              borderRadius: BorderRadius.circular(16.sp)),
                          child: ListView.separated(
                              itemCount: value.mutualFundList.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                print(
                                    "=========value.portfolioMyMutualFundResponse");
                                print(value.portfolioMyMutualFundResponse.type);
                                print(value.portfolioMyMutualFundResponse.data
                                    ?.totalCount);
                                print(value.portfolioMyMutualFundResponse.data
                                    ?.mutualFundList?.length);
                                final data = value.mutualFundList[index];
                                return InkWell(
                                  key: const ValueKey('myMutualFundItemTap'),
                                  onTap: () {
                                    debugPrint('enter----------------');
                                    debugPrint(data.schemeId);

                                    debugPrint(data.id);
                                    CustomNavigation.push(PortfolioDetailScreen(
                                      appreciateId: data.schemeId,
                                      schemeId: data.schemeId!,
                                      fromActivity: false,
                                      id: data.id!,
                                      schemeName: data.schemeName ?? '',
                                    ));
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      //SizedBox(height: 8.sp,),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Text(data.schemeName ?? '',
                                                style: textTheme()
                                                    .bodyMedium
                                                    ?.copyWith(
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 0,
                                                        color: setColor(
                                                            light:
                                                                lightTextColor,
                                                            dark:
                                                                darkTextColor))),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child:
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [

                                                Text(
                                                    '₹${commaValue(double.parse(data.currentValue.toString()))}',
                                                    style: textTheme()
                                                        .titleSmall
                                                        ?.copyWith(
                                                          fontSize: 14.sp,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          height: 0,
                                                          color: (double.parse(data
                                                                      .absoluteReturn
                                                                      .toString()) >
                                                                  0)
                                                              ?setColor(
                                                              light:
                                                              lightSuccessTextColor,
                                                              dark:
                                                              darkSuccessTextColor):
                                                          double.parse(data
                                                              .absoluteReturn
                                                              .toString())< 0?
                                                          setColor(
                                                                  light:
                                                                      lightWarningTextColor,
                                                                  dark:
                                                                      darkWarningTextColor):setColor(
                                                              light:
                                                              lightPrimary,
                                                              dark:
                                                              lightPrimary)
                                                              ,
                                                        )),
                                                SizedBox(width: 4.sp),
                                                if(double.parse(data.absoluteReturn.toString()) != 0 )
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                        '${double.parse(data.absoluteReturn.toString()).abs()}%',
                                                        style: textTheme()
                                                            .titleSmall
                                                            ?.copyWith(
                                                              fontSize: 12.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              height: 0,
                                                              color: (double.parse(data.absoluteReturn.toString()) >=
                                                                      0)
                                                                  ? setColor(
                                                                      light:
                                                                          lightSuccessTextColor,
                                                                      dark:
                                                                          darkSuccessTextColor)
                                                                  : setColor(
                                                                      light:
                                                                          lightWarningTextColor,
                                                                      dark:
                                                                          darkWarningTextColor),
                                                            )),

                                                    Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                                2),
                                                        margin: EdgeInsets.only(
                                                            left: 2.sp),
                                                        decoration: BoxDecoration(
                                                            color: double.parse(data.absoluteReturn.toString()) >= 0
                                                                ? setColor(
                                                                light:
                                                                lightSuccessTextColor,
                                                                dark:
                                                                darkSuccessTextColor):setColor(
                                                                    light:
                                                                        lightWarningTextColor,
                                                                    dark:
                                                                        darkWarningTextColor)
                                                                ,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                    5.sp)),
                                                        child: Icon(
                                                            (double.parse(data.absoluteReturn.toString()) >= 0)
                                                                ? Icons
                                                                    .arrow_upward
                                                                : Icons.arrow_downward,
                                                            color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                                            size: 10))
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      // SizedBox(height: 8.sp,)
                                    ],
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.sp),
                                  child: Divider(
                                      color: setColor(
                                          light: lightFillIndigoBackground,
                                          dark: darkFillIndigoBackground),
                                      thickness: 1),
                                );
                              }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget headerShimmer() {
    return Shimmer.fromColors(
      baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
      highlightColor:
          setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(left: 24.w, right: 24.w),
            height: 164,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0.r)),
            width: double.maxFinite,
          ),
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
