// ignore_for_file: must_be_immutable

import 'dart:ui';

import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/watch_list_like_button.dart';
import 'package:mf_flutter/presentation/common/common_divider.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mutual_fund_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommonCardView extends StatefulWidget {
  CommonCardView(this.title, this.isShowIndicator, this.data, this.navigateEnum,
      {super.key, this.isLike = true, this.isFullPage = false, this.onTap, this.otherData});
  String title;

  bool? isShowIndicator;
  List<dynamic>? data;
  NavigateEnum? navigateEnum;
  bool? isLike;
  bool? isFullPage;
  final Function(int index)? onTap;
  OtherData? otherData;

  @override
  State<CommonCardView> createState() => _CommonCardViewState();
}

class _CommonCardViewState extends State<CommonCardView> {
  MediaQueryData? mediaQuery;
  int? currentCardIndex = 0;
  //final ScrollController _scrollController = ScrollController();
  final double itemWidth = 300.0; // Adjust this width based on your item size
  int currentPage = 0;
  double scrollStartX = 0.0;
  PageController pageController = PageController(viewportFraction: 0.9);
  @override
  void initState() {
    // currentCardIndex = 0;

    if (widget.data?.length == 1) {
      widget.isFullPage = true;
    }

    super.initState();
  }

  TextTheme? _textTheme;
  @override
  Widget build(BuildContext context) {
    if (widget.data?.length == 1) {
      widget.isFullPage = true;
    }
    mediaQuery = MediaQuery.of(context);
    _textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: _textTheme?.titleMedium?.copyWith(
                  fontSize: 16.0.sp,
                  fontWeight: FontWeight.w800,
                  fontStyle: FontStyle.normal,
                  fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                ),
              ),
              InkWell(
                key: const ValueKey("common_list_view_all"),
                onTap: () {
                  MfMethodChannel().searchNativeNavigation(
                      isSearchBar: true, type: widget.title, icon: "", title: "", subTitle: "");
                  /* if (Platform.isAndroid) {
                    if (kReleaseMode) {
                      MfMethodChannel().searchNativeNavigation(isSearchBar: true,type: widget.title,icon: "",title: "",subTitle: "");
                    } else {
                      CustomNavigation.push(SearchPage(
                        key: ValueKey("mutual_fund_search"),
                        type: widget.title,
                        icon: '',
                        isSearchBar: true,
                        subTitle: '',
                        title: '',
                      ));
                    }
                  }else{
                    CustomNavigation.push(SearchPage(
                      key: ValueKey("mutual_fund_search"),
                      type: widget.title,
                      icon: '',
                      isSearchBar: true,
                      subTitle: '',
                      title: '',
                    ));
                  }*/
                },
                child: Text(
                    AppLocalizations.of(context)!.view_all,
                    style: textTheme().bodyLarge?.copyWith(
                        fontSize: 14.0.sp,
                        fontWeight: FontWeight.w400, // 400 in Flutter corresponds to FontWeight.w400
                        fontStyle: FontStyle.normal,
                        color: setColor(light: lightTitleColor, dark: darkTitleColor))),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 5,
        ),

        Padding(
          padding: EdgeInsets.only(
              left: widget.isFullPage == true ? 24 : 0, right: widget.isFullPage == true ? 7 : 0),
          child: ExpandablePageView.builder(
            scrollDirection: Axis.horizontal,
            controller: pageController,
            itemCount: widget.data!.length > 3 ? 3 : widget.data!.length,
            // itemCount: widget.data!.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 10, right: 15, left: 5),
                child: InkWell(
                  key: widget.key,
                  onTap: () => widget.onTap!(index),
                  child: Container(
                    // height: 100,
                    width: widget.isFullPage == true
                        ? MediaQuery.of(context).size.width - 35
                        : MediaQuery.of(context).size.width - 50,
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
                                  commonImage(
                                      image: Uri.encodeFull(widget.navigateEnum == NavigateEnum.popularMf
                                          ? widget.data![index].sSource.image
                                          : widget.data![index].image),
                                      height: 30,
                                      width: 30),
                                  const SizedBox(
                                    width: 7,
                                  ),
                                  Flexible(
                                    child: Text(
                                      widget.navigateEnum == NavigateEnum.popularMf
                                          ? widget.data![index].sSource.name
                                          : widget.data![index].name,
                                      style: textTheme().titleSmall?.copyWith(
                                          fontSize: 14.0.sp,
                                          fontWeight: FontWeight
                                              .w500, // 500 in Flutter corresponds to FontWeight.w500
                                          fontStyle: FontStyle.normal,
                                          fontFeatures: [
                                            FontFeature.enable('clig'),
                                            FontFeature.enable('liga')
                                          ],
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                ],
                              ),
                            ),
                            WatchListButton(
                                id: widget.navigateEnum == NavigateEnum.popularMf
                                    ? widget.data![index].sSource.appreciateId
                                    : widget.data![index].appreciateId),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Divider(
                          color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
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
                                      AppLocalizations.of(context)!.three_y_return,
                                      style: textTheme().bodyMedium?.copyWith(
                                            fontSize: 12.0.sp,
                                            fontWeight: FontWeight
                                                .w400, // 400 in Flutter corresponds to FontWeight.w400
                                            fontStyle: FontStyle.normal,
                                            fontFeatures: [
                                              FontFeature.enable('clig'),
                                              FontFeature.enable('liga')
                                            ],
                                            color:
                                                setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                            height: 0,
                                          )),
                                  Text(
                                    widget.navigateEnum == NavigateEnum.popularMf
                                        ? widget.data![index].sSource.y3Return == null
                                            ? "-"
                                            : '${double.parse(widget.data![index].sSource.y3Return.toString()).toPrecision(2).toString()}%'
                                        : widget.data![index].y3Return == null
                                            ? "-"
                                            : '${double.parse(widget.data![index].y3Return.toString()).toPrecision(2).toString()} %',
                                    style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 12.0.sp,
                                          fontWeight: FontWeight
                                              .w700, // 700 in Flutter corresponds to FontWeight.w700
                                          fontStyle: FontStyle.normal,
                                          fontFeatures: [
                                            FontFeature.enable('clig'),
                                            FontFeature.enable('liga')
                                          ],
                                          height: 0,
                                        ),
                                  ),
                                  //if(value.getWatchList.data![index].y3Return!=null)
                                ],
                              ),
                            )),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                    AppLocalizations.of(context)!.expense_ratio,
                                    style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 12.0.sp,
                                          fontWeight: FontWeight
                                              .w400, // 400 in Flutter corresponds to FontWeight.w400
                                          fontStyle: FontStyle.normal,
                                          fontFeatures: [
                                            FontFeature.enable('clig'),
                                            FontFeature.enable('liga')
                                          ],
                                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                          height: 0,
                                        )),
                                Text(
                                  widget.navigateEnum == NavigateEnum.popularMf
                                      ? widget.data![index].sSource.expenseRatio == null
                                          ? "-"
                                          : '${double.parse(widget.data![index].sSource.expenseRatio.toString()).toPrecision(3).toString()} %'
                                      : widget.data![index].expenseRatio == null
                                          ? "-"
                                          : '${double.parse(widget.data![index].expenseRatio.toString()).toPrecision(3).toString()} %',
                                  style: textTheme().bodyMedium?.copyWith(
                                    fontSize: 12.0.sp,
                                    fontWeight:
                                        FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                                    fontStyle: FontStyle.normal,
                                    height: 0,
                                    fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                 AppLocalizations.of(context)!.risk,
                                  style: textTheme().bodyMedium?.copyWith(
                                        fontSize: 12.0.sp,
                                        fontWeight:
                                            FontWeight.w400, // 400 in Flutter corresponds to FontWeight.w400
                                        fontStyle: FontStyle.normal,
                                        fontFeatures: [
                                          FontFeature.enable('clig'),
                                          FontFeature.enable('liga')
                                        ],
                                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                        height: 0,
                                      ),
                                  textAlign: TextAlign.end,
                                ),
                                Text(
                                  (widget.navigateEnum == NavigateEnum.popularMf
                                      ? widget.data![index].sSource.risk.toString()
                                      : widget.data![index].risk.toString()),
                                  style: textTheme().bodyMedium?.copyWith(
                                    fontSize: 12.0.sp,
                                    fontWeight:
                                        FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                                    fontStyle: FontStyle.normal,
                                    height: 0,
                                    fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                                  ),
                                ),
                              ],
                            )),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
            onPageChanged: (i) {
              setState(() {
                currentCardIndex = i;
              });
            },
          ),
        ),
        if (widget.isShowIndicator == true) ...[
          const SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 24),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: List.generate(
                      widget.data!.length > 3 ? 3 : widget.data!.length,
                      (index) => Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: Center(
                            child: Container(
                              height: currentCardIndex == index ? 6 : 3,
                              width: currentCardIndex == index ? 6 : 3,
                              decoration: BoxDecoration(
                                  color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                  shape: BoxShape.circle),
                            ),
                          ))),
                ),
              ),
            ),
          ),
        ],

        // const SizedBox(height: 20,),
      ],
    );
  }

  @override
  void dispose() {
    // _scrollController.dispose();
    super.dispose();
  }
}

class WatchListCardView extends StatefulWidget {
  final Function(int index) onTap;
  WatchListCardView({super.key, this.otherData, required this.onTap});
  OtherData? otherData;
  @override
  State<WatchListCardView> createState() => _WatchListCardViewState();
}

class _WatchListCardViewState extends State<WatchListCardView> {
  ScrollController scrollController = ScrollController();

  //PageController pageController = PageController(viewportFraction: 0.9);

  final value = Provider.of<WatchListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    super.dispose();
  }

  int currentIndex = 0;
  void _scrollListener() {
    final currentScroll = scrollController.position.pixels;
    final screenWidth = MediaQuery.of(context).size.width;

    // Calculate the approximate index based on the current scroll position and screen width
    setState(() {
      currentIndex = (currentScroll / screenWidth).round();
    });
  }

  int length = 0;
  @override
  Widget build(BuildContext context) {
    if (value.getWatchList.data != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 24,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppLocalizations.of(context)!.watchlist,
                  style: textTheme().titleMedium?.copyWith(
                    fontSize: 16.0.sp,
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.normal,
                    fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                  ),
                ),
                InkWell(
                  key: const ValueKey("watch_list_view_all"),
                  onTap: () {
                    MfMethodChannel().watchListNativeNavigation(widget.otherData);
                    /*if(Platform.isAndroid){
                      if(kReleaseMode){
                        MfMethodChannel().watchListNativeNavigation(widget.otherData);
                      }else{
                        CustomNavigation.push(WatchListDetails(
                          otherData: widget.otherData,
                        ));
                      }
                    }else{
                      CustomNavigation.push(WatchListDetails(
                        otherData: widget.otherData,
                      ));
                    }*/
                  },
                  child: Text(
                    AppLocalizations.of(context)!.view_all,
                    style: textTheme().bodyLarge?.copyWith(
                        fontSize: 14.0.sp,
                        fontWeight: FontWeight.w400, // 400 in Flutter corresponds to FontWeight.w400
                        fontStyle: FontStyle.normal,
                        color: setColor(light: lightTitleColor, dark: darkTitleColor)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          SingleChildScrollView(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                  value.getWatchList.data!.length > 3 ? 3 : value.getWatchList.data!.length, (index) {
                return Padding(
                  padding: EdgeInsets.only(
                      left: value.getWatchList.data!.length == 1
                          ? 20
                          : (currentIndex ==
                                  ((value.getWatchList.data!.length > 3
                                          ? 3
                                          : value.getWatchList.data!.length) -
                                      1))
                              ? 0
                              : 24,
                      top: 10,
                      bottom: 10,
                      right: value.getWatchList.data!.length == 1
                          ? 0
                          : (currentIndex ==
                                  ((value.getWatchList.data!.length > 3
                                          ? 3
                                          : value.getWatchList.data!.length) -
                                      1)
                              ? 24
                              : 0)),
                  child: InkWell(
                    key: widget.key,
                    onTap: () => widget.onTap(index),
                    child: Container(
                      // height: 100,
                      width: value.getWatchList.data!.length == 1
                          ? MediaQuery.of(context).size.width - 75 + 24
                          : MediaQuery.of(context).size.width - 75,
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
                                    commonImage(
                                        image: Uri.encodeFull(value.getWatchList.data![index].image!)),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    Flexible(
                                      child: Text(
                                        value.getWatchList.data![index].name!,
                                        style: textTheme().titleSmall?.copyWith(
                                            fontSize: 14.0.sp,
                                            fontWeight: FontWeight
                                                .w500, // 500 in Flutter corresponds to FontWeight.w500
                                            fontStyle: FontStyle.normal,
                                            fontFeatures: [
                                              FontFeature.enable('clig'),
                                              FontFeature.enable('liga')
                                            ],
                                            color: setColor(light: lightTextColor, dark: darkTextColor)),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                  ],
                                ),
                              ),
                              WatchListButton(
                                  key: const ValueKey("watch_like"),
                                  id: value.getWatchList.data![index].appreciateId!),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Divider(
                            color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                            thickness: 1,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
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
                                      '${value.getWatchList.data![index].y3Return == null ? "-" : double.parse(value.getWatchList.data![index].y3Return.toString()).toPrecision(2).toString()}%',
                                      style: textTheme().bodyMedium?.copyWith(
                                            fontSize: 12.0.sp,
                                            fontWeight: FontWeight
                                                .w700, // 700 in Flutter corresponds to FontWeight.w700
                                            fontStyle: FontStyle.normal,
                                            fontFeatures: [
                                              FontFeature.enable('clig'),
                                              FontFeature.enable('liga')
                                            ],
                                            height: 0,
                                          ),
                                    ),
                                    Text(
                                        AppLocalizations.of(context)!.three_y_return,
                                        style: textTheme().bodyMedium?.copyWith(
                                              //
                                              fontSize: 12.0.sp,
                                              fontWeight: FontWeight
                                                  .w400, // 400 in Flutter corresponds to FontWeight.w400
                                              fontStyle: FontStyle.normal,
                                              fontFeatures: [
                                                FontFeature.enable('clig'),
                                                FontFeature.enable('liga')
                                              ],
                                              color: setColor(
                                                  light: lightBodyTextColor, dark: darkBodyTextColor),
                                              height: 0,
                                            )),
                                  ],
                                ),
                              )),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    value.getWatchList.data![index].expenseRatio == null
                                        ? "-"
                                        : '${double.parse(value.getWatchList.data![index].expenseRatio.toString()).toPrecision(3).toString()}%',
                                    style: textTheme().bodyMedium?.copyWith(
                                      fontSize: 12.0.sp,
                                      fontWeight:
                                          FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                                      fontStyle: FontStyle.normal,
                                      height: 0,
                                      fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                                    ),
                                  ),
                                  Text(
                                     AppLocalizations.of(context)!.expense_ratio,
                                      style: textTheme().bodyMedium?.copyWith(
                                            fontSize: 12.0.sp,
                                            fontWeight: FontWeight
                                                .w400, // 400 in Flutter corresponds to FontWeight.w400
                                            fontStyle: FontStyle.normal,
                                            fontFeatures: [
                                              FontFeature.enable('clig'),
                                              FontFeature.enable('liga')
                                            ],
                                            color:
                                                setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                            height: 0,
                                          )),
                                ],
                              ),
                              Expanded(
                                  child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    value.getWatchList.data![index].risk == null
                                        ? "-"
                                        : (value.getWatchList.data![index].risk.toString()),
                                    style: textTheme().bodyMedium?.copyWith(
                                      fontSize: 12.0.sp,
                                      fontWeight:
                                          FontWeight.w700, // 700 in Flutter corresponds to FontWeight.w700
                                      fontStyle: FontStyle.normal,
                                      height: 0,
                                      fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                                    ),
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!.risk,
                                    style: textTheme().bodyMedium?.copyWith(
                                          fontSize: 12.0.sp,
                                          fontWeight: FontWeight
                                              .w400, // 400 in Flutter corresponds to FontWeight.w400
                                          fontStyle: FontStyle.normal,
                                          fontFeatures: [
                                            FontFeature.enable('clig'),
                                            FontFeature.enable('liga')
                                          ],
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
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 24),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: List.generate(
                      value.getWatchList.data!.length > 3 ? 3 : value.getWatchList.data!.length,
                      (index) => Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: Center(
                            child: Container(
                              height: currentIndex == index ? 6 : 3,
                              width: currentIndex == index ? 6 : 3,
                              decoration: BoxDecoration(
                                  color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                  shape: BoxShape.circle),
                            ),
                          ))),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 16,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: grayDivider(),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      );
    } else {
      return const SizedBox();
    }
  }
}
