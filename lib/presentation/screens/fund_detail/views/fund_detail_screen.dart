// ignore_for_file: must_be_immutable
import 'dart:convert';

import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/watch_list_like_button.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart' as tab;
import 'package:mf_flutter/presentation/common/disable_scroll_glow.dart';
import 'package:mf_flutter/presentation/common/shimmer_effects/fund_detail_shimmer_effect.dart';
import 'package:mf_flutter/presentation/common/shimmer_effects/tab_bar_shimmer_effect.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fl_graph_view.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/fund_detail_news_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/fund_detail_overview_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/fund_detail_research_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/fund_detail_return_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/one_time_button.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/one_time_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/portfolio_detail_screen.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:scroll_loop_auto_scroll/scroll_loop_auto_scroll.dart';

import '../../../../assets.dart';
import '../../../../mixpanel.dart';
import '../../../utils/navigation.dart';

class FundDetailScreen extends StatefulWidget {
  final String appreciateId;
  bool? isLastScreen;

  FundDetailScreen({super.key, required this.appreciateId, required this.isLastScreen});

  @override
  State<FundDetailScreen> createState() => _FundDetailScreenState();
}

class _FundDetailScreenState extends State<FundDetailScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  bool isShownActivityTab = false;
  late FundDetailVM fundDetailVM;
  bool fundDetailLoading = true;
  String fundName = '';

  @override
  void initState() {
    fundDetailVM = FundDetailVM();
    fundDetailApisCall();
    super.initState();
  }

  Future<void> _initializeTabController() async {
    try {
      final value = await fundDetailVM.getActivityData(appreciateId: widget.appreciateId);
      final tabLength = (value.data != null && value.data!.basicDetails != null) ? 5 : 4;
      isShownActivityTab = (value.data != null && value.data!.basicDetails != null) ? true : false;
      _tabController = TabController(length: tabLength, vsync: this);
    } catch (error) {
      _tabController = TabController(length: 4, vsync: this);
    }
    if (mounted) {
      setState(() {});
    }
  }

  void fundDetailApisCall() async {
    try {
      Provider.of<OneTimeVM>(context, listen: false).getFundDetailsForMinMax(widget.appreciateId);
      Provider.of<NomineeListVM>(context, listen: false).getNominee(widget.appreciateId);
      await fundDetailVM.getFundData(appreciateId: widget.appreciateId, companyType: 'appreciate_id');
      await _initializeTabController();
      await fundDetailVM.getFundGraphData(
          period: 'W', periodVal: '1', appreciateId: widget.appreciateId, companyIdType: 'appreciate_id');
      await fundDetailVM.fetchFundDetailOverviewData(
          appreciateId: widget.appreciateId, companyType: 'appreciate_id');
      if (mounted) {
        fundDetailLoading = false;
        setState(() {});
      }
    } on Exception {
      if (mounted) {
        fundDetailLoading = false;
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    _tabController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    return ChangeNotifierProvider<FundDetailVM>(
      create: (_) => fundDetailVM,
      child: Consumer<FundDetailVM>(builder: (context, value, child) {
        return Consumer<OneTimeVM>(builder: (context, OneTimeVM onTimeVm, child) {
          bool amcActive = false;
          try {
            amcActive = onTimeVm.fundDetailResponse.data?.fundSchemeData?.first.amcActive ?? false;
            print('FE amcActive: $amcActive');
          } catch (e) {
            print('amc assign error: $e');
          }
          try {
            fundName = value.fundDataResponse.data!.schemeName!.length > 35
                ? '${value.fundDataResponse.data!.schemeName!.substring(0, 35)}...'
                : value.fundDataResponse.data!.schemeName!;
          } catch (e) {
            print('error assigning name: $e');
          }
          return Scaffold(
            bottomNavigationBar: CommonResponse(
              responseData: value.fundDetailOverviewModel,
              noDataWidget: SizedBox.shrink(),
              shimmerEffect: SizedBox.shrink(),
              child: Container(
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: OneTimeButton(
                    amcActive: amcActive,
                    fundDetailOverviewModel: value.fundDetailOverviewModel,
                    getActivityDataResponse: value.getActivityDataResponse,
                    fundDataResponse: value.fundDataResponse),
              ),
            ),
            body: fundDetailLoading
                ? ShimmerFundDetail()
                : GestureDetector(
                    onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
                    child: SafeArea(
                      top: false,
                      child: DisableOverscrollGlow(
                        child: CustomScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: <Widget>[
                            ExtendedSliverAppbar(
                                toolBarColor:
                                    setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
                                title: value.fundDataResponse.data == null
                                    ? SizedBox()
                                    : Text(
                                        value.fundDataResponse.data!.schemeName!.length > 35
                                            ? '${value.fundDataResponse.data!.schemeName!.substring(0, 35)}...'
                                            : value.fundDataResponse.data!.schemeName!,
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
                                    isLastScreen: widget.isLastScreen!,
                                  ),
                                ),
                                background: Stack(
                                  children: <Widget>[
                                    Container(
                                      color: setColor(
                                          light: lightScaffoldBackground, dark: darkScaffoldBackground),
                                      padding: EdgeInsets.only(
                                        top: kToolbarHeight + statusBarHeight,
                                        bottom: 10,
                                      ),
                                      child: SizedBox(
                                        width: double.infinity,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: <Widget>[
                                            amcActive
                                                ? SizedBox()
                                                : Container(
                                                    margin: EdgeInsets.only(bottom: 20.h),
                                                    width: MediaQuery.of(context).size.width + 100,
                                                    height: 39.h,
                                                    child: ScrollLoopAutoScroll(
                                                      scrollDirection: Axis.horizontal,
                                                      child: Row(
                                                        children: [
                                                          SizedBox(
                                                            width: 24.w,
                                                          ),
                                                          bannerStarRow(),
                                                          Text(
                                                            AppLocalizations.of(context)!.coming_soon,
                                                            style: bannerTextStyle(),
                                                          ),
                                                          SizedBox(
                                                            width: 32.w,
                                                          ),
                                                          bannerStarRow(),
                                                          Text(
                                                            AppLocalizations.of(context)!
                                                                .investing_will_be_available,
                                                            style: bannerTextStyle(),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: setColor(
                                                          light: pillBackgroundLight, dark: pillBackgroundDark),
                                                    ),
                                                  ),
                                            Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 24),
                                                child: Row(children: [
                                                  Expanded(
                                                      flex: 9,
                                                      child: value.fundDataResponse.data == null
                                                          ? SizedBox()
                                                          : Text(
                                                              value.fundDataResponse.data!.schemeName ?? '',
                                                              style: textTheme()
                                                                  .titleMedium
                                                                  ?.copyWith(fontSize: 18))),
                                                  const SizedBox(width: 5),
                                                  Expanded(
                                                      flex: 1,
                                                      child: value.fundDataResponse.data == null
                                                          ? SizedBox()
                                                          : commonImage(
                                                              image: Uri.encodeFull(
                                                                  value.fundDataResponse.data?.image ?? ''),
                                                              height: 50,
                                                              width: 50))
                                                ])),

                                            value.fundDataResponse.data == null
                                                ? SizedBox()
                                                : Padding(
                                                    padding: const EdgeInsets.only(
                                                        left: 24, top: 0, bottom: 10, right: 10),
                                                    child: Align(
                                                      alignment: Alignment.topLeft,
                                                      child: SingleChildScrollView(
                                                        scrollDirection: Axis.horizontal,
                                                        child: Row(children: [
                                                          if (value.fundDataResponse.data?.risk?.isNotEmpty ??
                                                              false)
                                                            _buildTextWithDot(
                                                                "${value.fundDataResponse.data?.risk} Risk"),
                                                          if (value.fundDataResponse.data!.cmotsCategory
                                                                  ?.isNotEmpty ??
                                                              false)
                                                            _buildTextWithDot(
                                                                value.fundDataResponse.data!.cmotsCategory ??
                                                                    ''),
                                                          if (value.fundDataResponse.data?.type?.isNotEmpty ??
                                                              false)
                                                            _buildTextWithDot(
                                                                value.fundDataResponse.data!.type ?? '',
                                                                isLast: true),
                                                        ]),
                                                      ),
                                                    )),
                                            //FundDetailVM
                                            Consumer<FundDetailVM>(
                                              builder: (context, value, child) {
                                                return Container(
                                                  width: double.infinity,
                                                  margin: const EdgeInsets.symmetric(
                                                      vertical: 20, horizontal: 20),
                                                  decoration: BoxDecoration(
                                                      color: setColor(
                                                          light: lightFillBackground,
                                                          dark: darkFillBackground),
                                                      borderRadius: BorderRadius.circular(16.0)),
                                                  child: value.isLoading
                                                      ? AspectRatio(
                                                          aspectRatio: 1.5,
                                                          child: Padding(
                                                              padding: const EdgeInsets.all(25),
                                                              child: Center(
                                                                  child: CircularProgressIndicator.adaptive(
                                                                      backgroundColor: setColor(
                                                                          light: lightPrimary,
                                                                          dark: darkPrimary)))),
                                                        )
                                                      : (value.fundDetailGraphResponse.data == null ||
                                                              value.fundDetailGraphResponse.data!.graphData ==
                                                                  null ||
                                                              value.fundDetailGraphResponse.data!.graphData!
                                                                  .isEmpty)
                                                          ? Center(
                                                              child: Padding(
                                                                padding: const EdgeInsets.all(25),
                                                                child: Text(
                                                                  graphNotAvailableForThisFund,
                                                                  style: textTheme().bodyMedium?.copyWith(
                                                                      fontWeight: FontWeight.w600,
                                                                      fontSize: 14.0.sp,
                                                                      color: setColor(
                                                                          light: lightTextColor,
                                                                          dark: darkTextColor)),
                                                                ),
                                                              ),
                                                            )
                                                          : FundDetailLineGraph(
                                                              value.fundDetailGraphResponse,
                                                              isLoading: value.isLoading,
                                                              callBackFunction:
                                                                  (String period, String periodVal) {
                                                                value.getFundGraphData(
                                                                    appreciateId: widget.appreciateId,
                                                                    companyIdType: 'appreciate_id',
                                                                    period: period,
                                                                    periodVal: periodVal);
                                                              },
                                                            ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                actions: Row(children: <Widget>[
                                  WatchListButton(id: widget.appreciateId),
                                  const SizedBox(width: 20)
                                ])),
                            SliverPinnedToBoxAdapter(
                                child: _tabController == null
                                    ? TabBarShimmer()
                                    : Stack(
                                        children: [
                                          Container(
                                            height: 40,
                                            margin: const EdgeInsets.only(top: 11),
                                            decoration: BoxDecoration(
                                                color: setColor(
                                                    light: lightScaffoldBackground,
                                                    dark: darkScaffoldBackground),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: setColor(
                                                          light: lightShadowDividerColor,
                                                          dark: darkShadowDividerColor),
                                                      offset: const Offset(5, 0),
                                                      blurRadius: 5,
                                                      spreadRadius: 3),
                                                ],
                                                borderRadius: const BorderRadius.only(
                                                    topRight: Radius.circular(20.0),
                                                    topLeft: Radius.circular(20.0))),
                                          ),
                                          Container(
                                            height: 40,
                                            margin: const EdgeInsets.only(top: 17),
                                            decoration: BoxDecoration(
                                              color: setColor(
                                                  light: lightScaffoldBackground,
                                                  dark: darkScaffoldBackground),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 20),
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                    height: 10.0,
                                                    width: 10.0,
                                                    child: CustomPaint(painter: TrianglePainter())),
                                                Expanded(
                                                  child: Container(
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                        boxShadow: [
                                                          BoxShadow(
                                                              color: const Color(0xff061058).withOpacity(0.1),
                                                              offset: const Offset(0, 2),
                                                              blurRadius: 16,
                                                              spreadRadius: 1)
                                                        ],
                                                        color: setColor(
                                                            light: lightFillBackground,
                                                            dark: darkFillBackground),
                                                        borderRadius: const BorderRadius.only(
                                                            bottomRight: Radius.circular(15),
                                                            bottomLeft: Radius.circular(15))),
                                                    child: Padding(
                                                      padding: const EdgeInsets.only(left: 10),
                                                      child: tab.TabBar(
                                                        key: const ValueKey('tabKey'),
                                                        padding: EdgeInsets.zero,
                                                        controller: _tabController,
                                                        isScrollable: true,
                                                        onTap: (index) => value.setTabIndex(index),
                                                        tabs: [
                                                          tabData(
                                                              title: overviewTab,
                                                              index: 0,
                                                              selectedIndex: value.selectedTabIndex),
                                                          tabData(
                                                              title: returnTab,
                                                              index: 1,
                                                              selectedIndex: value.selectedTabIndex),
                                                          tabData(
                                                              title: researchTab,
                                                              index: 2,
                                                              selectedIndex: value.selectedTabIndex),
                                                          tabData(
                                                              title: newsTab,
                                                              index: 3,
                                                              selectedIndex: value.selectedTabIndex,
                                                              isShownActivityTab: isShownActivityTab),
                                                          if (isShownActivityTab)
                                                            tabData(
                                                                title: activityTab,
                                                                index: 4,
                                                                selectedIndex: value.selectedTabIndex,
                                                                isShownActivityTab: false)

                                                          // _individualTab(title: overviewTab),
                                                          // _individualTab(title: returnTab),
                                                          // _individualTab(title: researchTab),
                                                          // _individualTab(title: newsTab, isVisible: isShownActivityTab),
                                                          // if (isShownActivityTab)
                                                          //   _individualTab(title: activityTab, isVisible: false),
                                                        ],
                                                        labelStyle: textTheme().titleMedium?.copyWith(
                                                            fontWeight: FontWeight.w500, fontSize: 14),
                                                        unselectedLabelStyle: textTheme()
                                                            .titleMedium
                                                            ?.copyWith(
                                                                fontWeight: FontWeight.w500, fontSize: 14),
                                                        labelColor: setColor(
                                                            light: lightTitleColor, dark: darkTitleColor),
                                                        unselectedLabelColor: setColor(
                                                            light: lightPrimaryIconColor,
                                                            dark: darkPrimaryIconColor),
                                                        indicator: UnderlineTabIndicator(
                                                            borderSide: BorderSide(
                                                                width: 1.5, color: setColor(light: buttonColor, dark: buttonColorDark)),
                                                            insets: EdgeInsets.only(left: 20, right: 28)),
                                                        indicatorSize: TabBarIndicatorSize.tab,
                                                        labelPadding: const EdgeInsets.all(0),
                                                        indicatorPadding: const EdgeInsets.all(0),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 10.0,
                                                  width: 10.0,
                                                  child: CustomPaint(
                                                    painter: UpsideDownTrianglePainter(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      )),
                            SliverList(
                              delegate: SliverChildBuilderDelegate(
                                (BuildContext context, int index) {
                                  if (value.selectedTabIndex == 0) {
                                    // return OverVIewShimmerEffect();
                                    return CommonResponse(
                                      responseData: value.fundDetailOverviewModel,
                                      padding: EdgeInsets.only(top: 100),
                                      child: FundDetailOverViewScreen(
                                          appreciateId: widget.appreciateId,
                                          fundDetailOverviewModel: value.fundDetailOverviewModel,
                                          fundDataResponse: value.fundDataResponse,
                                          getActivityDataResponse: value.getActivityDataResponse),
                                    );
                                  } else if (value.selectedTabIndex == 1) {
                                    return FundDetailReturnScreen(
                                        appreciateId: widget.appreciateId,
                                        fundDetailOverviewModel: value.fundDetailOverviewModel,
                                        fundDataResponse: value.fundDataResponse,
                                        getActivityDataResponse: value.getActivityDataResponse);
                                  } else if (value.selectedTabIndex == 2) {
                                    return FundDetailResearchScreen(
                                        appreciateId: widget.appreciateId,
                                        fundDetailOverviewModel: value.fundDetailOverviewModel,
                                        fundDataResponse: value.fundDataResponse,
                                        getActivityDataResponse: value.getActivityDataResponse);
                                  } else if (value.selectedTabIndex == 3) {
                                    return FundDetailNewsScreen(appreciateId: widget.appreciateId);
                                  } else if (value.selectedTabIndex == 4) {
                                    if (isShownActivityTab) {
                                      return Column(
                                        children: [
                                          PortfolioDetailScreen(
                                            appreciateId: widget.appreciateId,
                                          schemeId:
                                              value.getActivityDataResponse.data!.basicDetails!.schemeId!,
                                          id: value.getActivityDataResponse.data!.basicDetails!.id!,
                                          schemeName:
                                              value.getActivityDataResponse.data!.basicDetails!.schemeName ??
                                                  '',
                                          fromActivity: true,
                                        ),
                                        const SizedBox(height: 5),
                                        /*OneTimeButton(
                                            fundDetailOverviewModel: value.fundDetailOverviewModel,
                                            getActivityDataResponse: value.getActivityDataResponse,
                                            fundDataResponse: value.fundDataResponse)*/
                                        ],
                                      );
                                    }
                                  } else {
                                    return SizedBox.shrink();
                                  }
                                  return null;
                                },
                                childCount: 1,
                              ),
                            )
                            /*SliverToBoxAdapter(
                      child: value.isLoading
                          ? SizedBox()
                          : Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.4,
                                    height: 45,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: buttonColor),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(15.0),
                                      ),
                                    ),
                                    margin: const EdgeInsets.only(bottom: 10.0),
                                    child: CupertinoButton(
                                        padding: const EdgeInsets.all(0),
                                        disabledColor: disabledCheck,
                                        color: pureWhite,
                                        onPressed: () {},
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(15.0),
                                        ),
                                        child: MyText(
                                          title: 'one time',
                                          textAlign: TextAlign.center,
                                          size: 14,
                                          fontWeight: FontWeight.w500,
                                          color: buttonColor,
                                        )),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 10.0),
                                    child: SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.4,
                                      height: 45,
                                      child: CupertinoButton(
                                          padding: const EdgeInsets.all(0),
                                          disabledColor: disabledCheck,
                                          color: buttonColor,
                                          onPressed: () {
                                            CustomNavigation.push(
                                                OneTimeInvestmentPage(
                                              fundName: widget.fundName,
                                            ));
                                          },
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(15.0)),
                                          child: MyText(
                                            title: 'start SIP',
                                            textAlign: TextAlign.center,
                                            size: 14,
                                            fontWeight: FontWeight.w500,
                                            color: pureWhite,
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),*/
                          ],
                        ),
                      ),
                    ),
                  ),
          );
        });
      }),
    );
  }

  Widget bannerStarRow() => Row(
        children: [
          Image.asset(Assets.ic_banner_star, width: 16.h, height: 16.h),
          SizedBox(
            width: 8.0.w,
          ),
        ],
      );

  TextStyle bannerTextStyle() => TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor));

  Widget tabData(
      {required String title,
      required int index,
      bool isShownActivityTab = true,
      required int selectedIndex}) {
    return Row(children: [
      Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Text(
            title,
            style: textTheme().titleMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: index == selectedIndex ? FontWeight.w800 : FontWeight.w500,
                color: index == selectedIndex
                    ? setColor(light: lightPrimary, dark: darkPrimary)
                    : setColor(light: lightInActiveColor, dark: darkInActiveColor)),
          )),
      if (isShownActivityTab)
        Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
                color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                shape: BoxShape.circle))
    ]);
  }

  Widget _buildTextWithDot(String text, {bool isLast = false}) {
    return Row(
      children: [
        Text(
          text,
          style: textTheme().bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: setColor(
                  light: lightCaptionTextColor,
                  dark: darkCaptionTextColor,
                ),
              ),
        ),
        if (!isLast) const SizedBox(width: 10),
        if (!isLast) const Dot(),
        if (!isLast) const SizedBox(width: 10),
      ],
    );
  }
}
