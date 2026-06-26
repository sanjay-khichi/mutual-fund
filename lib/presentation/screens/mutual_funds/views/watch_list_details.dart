// ignore_for_file: must_be_immutable

import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/watch_list_like_button.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/common_radio.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_checkbox.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/watch_list_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/screens/search/model/search_filter_response.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WatchListDetails extends StatefulWidget {
  WatchListDetails({
    super.key,
    this.otherData,
  });

  OtherData? otherData;

  @override
  State<WatchListDetails> createState() => _WatchListDetailsState();
}

class _WatchListDetailsState extends State<WatchListDetails> {
  final title = "Watchlist";
  RefreshController? _refreshController;
  final watchListVM =
      Provider.of<WatchListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);

  void _onRefresh() async {
    // monitor network

    _refreshController!.refreshCompleted();
  }

  void _onLoading() async {
    // monitor network fetch

    _refreshController!.loadComplete();
  }

  @override
  void initState() {
    watchListVM.fetchWatchFilterList();
    watchListVM.fetchWatchList();
    _refreshController = RefreshController(
      initialRefresh: false,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appBar(),
          const SizedBox(
            height: 10,
          ),
          commonList()
        ],
      ),
    );
  }

  Widget appBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 50, left: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              commonBack(key: ValueKey("back_key"), isLastScreen: true),
              const SizedBox(
                height: 14,
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width / 2,
                child: Text(
                  title,
                  style: textTheme().headlineSmall?.copyWith(
                        fontSize: 18.sp,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w800,
                        height: 1.0, // Adjust based on your design
                      ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              SizedBox(
                  width: MediaQuery.sizeOf(context).width / 1.6,
                  child: Text(
                    widget.otherData!.description!,
                    style: textTheme().bodyLarge?.copyWith(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),

                          fontSize: 14.0.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          height: 1.0, // Adjust based on your design
                        ),
                  )),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: 80,
              height: MediaQuery.of(context).size.width / 2.5,
              decoration: BoxDecoration(
                  color: setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor),
                  borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30))),
            ),
            Positioned(
              right: MediaQuery.of(context).size.width / 8,
              child: commonImage(image: Uri.encodeFull(widget.otherData!.icon!), height: 60, width: 60),
            )
          ],
        )
      ],
    );
  }

  Widget commonCard(Data? data, {bool isLike = true, final void Function()? onTap}) {
    return InkWell(
      key: ValueKey("watch_fund_detail"),
      onTap: onTap,
      child: Container(
        // height: 100,
        width: MediaQuery.of(context).size.width - 75 + 24,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: ShapeDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadows: [
            BoxShadow(
              color: Color(0x19061058),
              blurRadius: 6,
              offset: Offset(0, 0),
              spreadRadius: 0,
            )
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      commonImage(image: Uri.encodeFull(data!.image!)),
                      const SizedBox(
                        width: 7,
                      ),
                      Flexible(
                        child: Text(
                          data.name!,
                          style: textTheme().titleSmall?.copyWith(
                              fontSize: 14.0.sp,
                              fontWeight: FontWeight.w500, // 500 in Flutter corresponds to FontWeight.w500
                              fontStyle: FontStyle.normal,
                              fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                              color: setColor(light: lightTextColor, dark: darkTextColor)),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                    ],
                  ),
                ),
                WatchListButton(key: const ValueKey("watch_like"), id: data.appreciateId!)
              ],
            ),
            const SizedBox(height: 10),
            Divider(
              color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
              thickness: 1,
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.y3Return == null ? "-" : '${data.y3Return!.toPrecision(3).toString()}%',
                        style: textTheme().bodyMedium?.copyWith(
                              fontSize: 12.0.sp,
                              fontWeight: FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                              fontStyle: FontStyle.normal,
                              fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                              height: 0,
                            ),
                      ),
                      Text("3Y Return",
                          style: textTheme().bodyMedium?.copyWith(
                                fontSize: 12.0.sp,
                                fontWeight: FontWeight.w400, // 400 in Flutter corresponds to FontWeight.w400
                                fontStyle: FontStyle.normal,
                                fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                height: 0,
                              )),
                    ],
                  ),
                )),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      data.expenseRatio == null
                          ? "-"
                          : '${double.parse(data.expenseRatio.toString()).toPrecision(2).toString()}%',
                      style: textTheme().bodyMedium?.copyWith(
                        fontSize: 12.0.sp,
                        fontWeight: FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                        fontStyle: FontStyle.normal,
                        height: 0,
                        fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                      ),
                    ),
                    Text("Expense Ratio",
                        style: textTheme().bodyMedium?.copyWith(
                              fontSize: 12.0.sp,
                              fontWeight: FontWeight.w400, // 400 in Flutter corresponds to FontWeight.w400
                              fontStyle: FontStyle.normal,
                              fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                              height: 0,
                            )),
                  ],
                ),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      (data.risk.toString()),
                      style: textTheme().bodyMedium?.copyWith(
                        fontSize: 12.0.sp,
                        fontWeight: FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                        fontStyle: FontStyle.normal,
                        height: 0,
                        fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                      ),
                    ),
                    Text(
                      "Risk",
                      style: textTheme().bodyMedium?.copyWith(
                            fontSize: 12.0.sp,
                            fontWeight: FontWeight.w400, // 400 in Flutter corresponds to FontWeight.w400
                            fontStyle: FontStyle.normal,
                            fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                            height: 0,
                          ),
                      textAlign: TextAlign.end,
                    ),
                  ],
                )),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget customListViewTitle(String title, VoidCallback onTap, BuildContext context, WatchListVM value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("Mutual funds(${value.getWatchList.data == null ? 0 : value.getWatchList.data?.length})",
            style: textTheme().titleLarge?.copyWith(
                fontStyle: FontStyle.normal,
                color: setColor(light: lightTextColor, dark: darkTextColor),
                fontSize: 14.0.sp,
                height: 0,
                fontWeight: FontWeight.w800)),
        const Spacer(),
        InkWell(
          key: ValueKey("watch_filter"),
          onTap: () {
            if (value.searchFilterResponse.data != null) {
              value.setCurrentLeftIndex = value.searchFilterResponse.data!
                  .indexWhere((element) => element.title!.toLowerCase().contains("category"));

              commonFilter(context, value);
            }
          },
          child: Row(
            children: [
              Text(
                  AppLocalizations.of(context)!.filter,
                  style: textTheme().bodyLarge?.copyWith(
                        fontSize: 14.0.sp,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,
                        height: 1.0, // This would depend on your design
                        color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor),
                      )),
              const SizedBox(width: 5),
              SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_filter_svg,
                  colorFilter: ColorFilter.mode(
                      setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor), BlendMode.srcIn))
            ],
          ),
        ),
        const SizedBox(width: 12),
        InkWell(
          key: ValueKey("watch_sort"),
          onTap: () {
            if (value.searchFilterResponse.data != null) {
              value.setCurrentLeftIndex = value.searchFilterResponse.data!
                  .indexWhere((element) => element.title!.toLowerCase().contains("sort"));
              commonFilter(context, value);
            }
          },
          child: Row(
            children: [
              Text(
                  AppLocalizations.of(context)!.sort,
                  style: textTheme().bodyLarge?.copyWith(
                        fontSize: 14.0.sp,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,
                        height: 1.0, // This would depend on your design
                        color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor),
                      )),
              const SizedBox(width: 5),
              SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_filter_svg,
                  colorFilter: ColorFilter.mode(
                      setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor), BlendMode.srcIn))
            ],
          ),
        ),
      ],
    );
  }

  Widget commonList() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer<WatchListVM>(
              builder: (context, value, child) =>
                  customListViewTitle(title != '' ? title : 'Mutual Funds', () {}, context, value),
            ),
            const SizedBox(height: 24),
            Expanded(
                child: Consumer<WatchListVM>(
              builder: (context, value, child) => CommonResponse(
                responseData: value.getWatchList,
                child: SmartRefresher(
                  enablePullDown: false,
                  enablePullUp: true,
                  scrollDirection: Axis.vertical,
                  footer: CustomFooter(
                    builder: (BuildContext? context, LoadStatus? mode) {
                      Widget body;
                      if (mode == LoadStatus.idle) {
                        body = const Text(
                          "",
                          style: TextStyle(fontSize: 16),
                        );
                      } else if (mode == LoadStatus.loading) {
                        body = const CupertinoActivityIndicator();
                      } else if (mode == LoadStatus.failed) {
                        body = const Text("");
                      } else if (mode == LoadStatus.canLoading) {
                        body = const Text("");
                      } else {
                        body = const Text(
                          "",
                          style: TextStyle(fontSize: 16),
                        );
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
                      height: 16,
                    ),
                    padding: EdgeInsets.zero,
                    itemCount:
                        isNotEmptyCondition(value.getWatchList.data) ? value.getWatchList.data!.length : 0,
                    itemBuilder: (context, index) => commonCard(value.getWatchList.data![index],
                        isLike: true,
                        onTap: () => CustomNavigation.push(FundDetailScreen(
                            isLastScreen: false,
                            appreciateId: value.getWatchList.data![index].appreciateId ?? ''))),
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  void commonFilter(BuildContext context, WatchListVM value) {
    commonMutualFundsBottomSheet(
      showTitle: false,
      context,
      bgColor: setColor(light: lightFillBackground, dark: darkFillBackground),
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height - 150,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: StatefulBuilder(builder: (context, setState) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Filter - Sort",
                          style: textTheme().titleLarge?.copyWith(
                                fontSize: 18.sp,
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.w800,
                                height: 1.0, // Adjust based on your design
                                color: setColor(light: lightTextColor, dark: darkTextColor),
                              )),
                      InkWell(
                        key: ValueKey("clear_all"),
                        onTap: () {
                          value.clearAll();
                          watchListVM.fetchWatchList();
                          setState(() {});
                        },
                        child: Text(
                          AppLocalizations.of(context)!.clear_all,
                          style: textTheme().bodyLarge?.copyWith(
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w500,
                              height: 1.0,
                              fontSize: 14.0.sp,
                              color: setColor(light: lightPrimary, dark: darkPrimary)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                    height: 1,
                    color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 3.3,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: value.searchFilterResponse.data?.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              key: const ValueKey("parent_category"),
                              onTap: () {
                                value.setCurrentLeftIndex = index;
                                setState(() {});
                              },
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.only(left: 22, top: 24, bottom: 24),
                                    decoration: BoxDecoration(
                                        color: value.getCurrentFilterIndex == index
                                            ? setColor(light: lightTertiary, dark: darkTertiary)
                                            : setColor(light: lightFillBackground, dark: darkFillBackground)),
                                    child: Text(
                                      '${value.searchFilterResponse.data?[index].title}',
                                      maxLines: 1,
                                      overflow: TextOverflow.visible,
                                      style: textTheme().titleLarge?.copyWith(
                                          fontSize: 14.0.sp,
                                          fontStyle: FontStyle.normal,
                                          height: 1.0,
                                          color: value.getCurrentFilterIndex == index
                                              ? setColor(light: lightPrimary, dark: darkPrimary)
                                              : setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                          fontWeight: value.getCurrentFilterIndex == index
                                              ? FontWeight.w800
                                              : FontWeight.w500),
                                    ),
                                  ),
                                  if (value.getCurrentFilterIndex == index)
                                    Positioned(
                                        left: 0.5,
                                        child: Container(
                                            height: 30,
                                            width: 2,
                                            color: setColor(light: lightPrimary, dark: darkPrimary)))
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Container(
                          width: 1,
                          color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                      Flexible(
                          child: ListView.separated(
                        shrinkWrap: true,
                        itemCount:
                            value.searchFilterResponse.data![value.getCurrentFilterIndex].items?.length ?? 0,
                        itemBuilder: (context, index) {
                          FilterItems? item =
                              value.searchFilterResponse.data![value.getCurrentFilterIndex].items?[index];
                          return Container(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                if (value.searchFilterResponse.data![value.getCurrentFilterIndex].type ==
                                    "multi") ...[
                                  InkWell(
                                    key: const ValueKey("watch_multi_option"),
                                    onTap: () {
                                      value.returnMultipleValue(index);
                                      setState(() {});
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item?.title ?? '',
                                            style: textTheme().bodyLarge?.copyWith(
                                                fontStyle: FontStyle.normal,
                                                height: 1.0,
                                                fontSize: 14.0.sp,
                                                color: value.getMultipleValue.contains(item?.id ?? '')
                                                    ? setColor(light: lightPrimary, dark: darkPrimary)
                                                    : setColor(light: lightBodyColor, dark: darkBodyColor),
                                                fontWeight: value.getMultipleValue.contains(item?.id ?? '')
                                                    ? FontWeight.w800
                                                    : FontWeight.normal),
                                          ),
                                        ),
                                        CustomCheckBox(
                                          key: ValueKey("watch_multi_option_checkbox"),
                                          borderColor: value.getMultipleValue.contains(item?.id ?? '')
                                              ? setColor(light: lightPrimary, dark: darkPrimary)
                                              : setColor(light: lightBodyColor, dark: darkBodyColor),
                                          checkedIconColor: value.getMultipleValue.contains(item?.id ?? '')
                                              ? setColor(light: lightPrimary, dark: darkPrimary)
                                              : setColor(
                                                  light: lightFillBackground, dark: darkFillBackground),
                                          value: value.getMultipleValue.contains(item?.id ?? ''),
                                          onChanged: (bool val) {
                                            value.returnMultipleValue(index);
                                            setState(() {});
                                          },
                                        )
                                      ],
                                    ),
                                  )
                                ] else if (value
                                        .searchFilterResponse.data![value.getCurrentFilterIndex].type ==
                                    "single") ...[
                                  Column(
                                    children: [
                                      InkWell(
                                        key: const ValueKey("watch_single_option"),
                                        onTap: () {
                                          value.returnValue(index);
                                          value.isSelected(
                                              item.title!,
                                              value.searchFilterResponse.data![value.getCurrentFilterIndex]
                                                  .title!);
                                          setState(() {});
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                item!.title!,
                                                style: textTheme().bodyLarge?.copyWith(
                                                    fontStyle: FontStyle.normal,
                                                    height: 1.0,
                                                    fontSize: 14.0.sp,
                                                    color: value.isSelected(
                                                            item.title!,
                                                            value.searchFilterResponse
                                                                .data![value.getCurrentFilterIndex].title!)
                                                        ? setColor(light: lightPrimary, dark: darkPrimary)
                                                        : setColor(
                                                            light: lightBodyColor, dark: darkBodyColor),
                                                    fontWeight: value.isSelected(
                                                            item.title!,
                                                            value.searchFilterResponse
                                                                .data![value.getCurrentFilterIndex].title!)
                                                        ? FontWeight.w800
                                                        : FontWeight.normal),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(10.0),
                                              child: CommonRadioWidget(
                                                  key: const ValueKey("watch_single_option_radio"),
                                                  title: "",
                                                  currentValue: value.isSelected(
                                                      item.title!,
                                                      value.searchFilterResponse
                                                          .data![value.getCurrentFilterIndex].title!),
                                                  onTap: (val) {
                                                    value.returnValue(index);
                                                    value.isSelected(
                                                        item.title!,
                                                        value.searchFilterResponse
                                                            .data![value.getCurrentFilterIndex].title!);
                                                    setState(() {});
                                                  },
                                                  value: true),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (item.isSubList == true &&
                                          value.isSelected(
                                              item.title!,
                                              value.searchFilterResponse.data![value.getCurrentFilterIndex]
                                                  .title!)) ...[
                                        const SizedBox(height: 10),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: List.generate(
                                                item.subList!.length,
                                                (i) => Padding(
                                                      padding: const EdgeInsets.only(right: 10),
                                                      child: InkWell(
                                                        key: const ValueKey("watch_single_sublist_option"),
                                                        onTap: () {
                                                          value.subListValue(
                                                              item.subList![i].subItemTitle!,
                                                              item.subList![i].id!,
                                                              item.subList![i].sortOrder!);
                                                          setState(() {});
                                                        },
                                                        child: Container(
                                                          padding: const EdgeInsets.only(
                                                              left: 15, right: 15, top: 5, bottom: 5),
                                                          decoration: BoxDecoration(
                                                              color: value.getPeriod ==
                                                                      item.subList![i].subItemTitle
                                                                  ? setColor(
                                                                      light: lightTertiary,
                                                                      dark: darkTertiary)
                                                                  : setColor(
                                                                      light: lightFillBackground,
                                                                      dark: darkFillBackground),
                                                              border: Border.all(
                                                                  color: value.getPeriod ==
                                                                          item.subList![i].subItemTitle
                                                                      ? setColor(
                                                                          light: lightPrimary,
                                                                          dark: darkPrimary)
                                                                      : setColor(
                                                                          light: lightTertiary,
                                                                          dark: darkTertiary)),
                                                              borderRadius: BorderRadius.circular(15)),
                                                          child: Text(
                                                            item.subList![i].subItemTitle!,
                                                            style: textTheme().titleLarge?.copyWith(
                                                                fontStyle: FontStyle.normal,
                                                                height: 1.0,
                                                                fontSize: 14.0.sp,
                                                                color: value.getPeriod ==
                                                                        item.subList![i].subItemTitle
                                                                    ? setColor(
                                                                        light: lightPrimary,
                                                                        dark: darkPrimary)
                                                                    : setColor(
                                                                        light: lightTextColor,
                                                                        dark: darkTextColor),
                                                                fontWeight: FontWeight.w500),
                                                          ),
                                                        ),
                                                      ),
                                                    )),
                                          ),
                                        )
                                      ]
                                    ],
                                  )
                                ]
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.only(left: 10, right: 20),
                            child: Container(
                                height: 1,
                                color:
                                    setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                          );
                        },
                      )),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, bottom: 20),
                  child: CommonElevatedButton(
                      text: AppLocalizations.of(context)!.apply,
                      onPressed: () {
                        if (value.getMultipleValue.isEmpty && value.getSelectedFilterList.isEmpty) {
                          value.clearAll();
                          commonSnackBar('Please select a filter to apply');
                        } else {
                          value.filterApply(context);
                        }
                      },
                      borderRadius: 16,
                      showBorder: false,
                      textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                      backgroundColor: setColor(light: lightTitleColor, dark: darkTitleColor)),
                )
              ],
            );
          }),
        ),
      ),
    );
  }
}
