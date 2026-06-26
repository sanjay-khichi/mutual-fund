import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/common_card.dart';
import 'package:mf_flutter/presentation/common/common_divider.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart'
    as tab;
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/common/top_indicator.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/kyc_check_view.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/bank_list.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/fund_category_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mutual_fund_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/popular_funds_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/investment_calculator.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_oneday_daily_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/portfolio_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:table_calendar/table_calendar.dart';

class MutualFunds extends StatefulWidget {
  const MutualFunds({super.key});

  @override
  State<MutualFunds> createState() => _MutualFundsState();
}

class _MutualFundsState extends State<MutualFunds> {
  final searchController = TextEditingController();
  MediaQueryData? mediaQuery;

  double volume = 1;

  //TextTheme? _textTheme ;
  final mutualVM = Provider.of<MutualFundsVM>(
      NavigationService.navigatorKey.currentState!.context,
      listen: false);
  final popularFundsVM = Provider.of<PopularFundsVM>(
      NavigationService.navigatorKey.currentState!.context,
      listen: false);
  final watchListVM = Provider.of<WatchListVM>(
      NavigationService.navigatorKey.currentState!.context,
      listen: false);

  @override
  void initState() {
    // NativeMedium().getAccessToken();
    super.initState();
  }
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  TextEditingController fromController = TextEditingController();
  TextEditingController toController = TextEditingController();
  void commonDateFilter(Function(DateTime value)? callBack,BuildContext context) {
    commonMutualFundsBottomSheet(
      bgColor: setColor(light: lightCardColor, dark: darkCardColor),
      showTitle: false,
      context,
      child: StatefulBuilder(builder: (context, setState) {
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
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    height: 0,
                    fontSize: 14.51.sp,
                    fontWeight: FontWeight.w500
                ),
                weekendStyle: textTheme().bodyMedium!.copyWith(
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    height: 0,
                    fontSize: 14.51.sp,
                    fontWeight: FontWeight.w500
                ),
                dowTextFormatter: (date, locale) => commonWeekName(date.weekday),),
              headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: textTheme().bodyMedium!.
                  copyWith(
                    color: setColor(light: lightTextColor, dark: darkTextColor),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    height: 0,
                  ),
                  leftChevronIcon: Container(
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: setColor(light: lightInActiveColor, dark: darkInActiveColor), width: 1.33.sp),
                        shape: BoxShape.circle),
                    padding:  EdgeInsets.all(4.sp),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      size: 10.sp,
                      color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                    ),
                  ),
                  rightChevronIcon: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: setColor(light: lightInActiveColor, dark: darkInActiveColor), width: 1.33.sp),
                      shape: BoxShape.circle,
                    ),
                    padding:  EdgeInsets.all(4.sp),
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                      color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                    ),
                  )),
              calendarStyle: CalendarStyle(
                  outsideDaysVisible: false,
                  tablePadding:  EdgeInsets.only(bottom: 0, left: 24.sp, right: 24.sp,top: 0),
                  todayDecoration: BoxDecoration(
                      color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                      border: Border.all(color: buttonColor),
                      borderRadius: BorderRadius.circular(12.sp)),
                  todayTextStyle: textTheme().bodyMedium!.copyWith(
                      fontSize: 14.51.sp,
                      fontWeight: FontWeight.w500,
                      height: 0,
                      color: setColor(light: lightPrimary, dark: darkPrimary)),
                  disabledTextStyle: textTheme().bodyMedium!.copyWith(
                      fontSize: 14.51.sp,
                      fontWeight: FontWeight.w500,
                      height: 0,
                      color: setColor(light: lightInActiveColor, dark: darkInActiveColor)
                  ),
                  selectedTextStyle: textTheme().bodyMedium!.copyWith(
                      fontSize: 14.51.sp,
                      fontWeight: FontWeight.w500,
                      height: 0,
                      color: setColor(light: lightPrimary, dark: darkPrimary)),
                  defaultDecoration: BoxDecoration(
                      borderRadius: BorderRadius.zero
                  ),
                  //cellMargin: EdgeInsets.symmetric(vertical:  0.sp,horizontal: 0.sp),
                  selectedDecoration: BoxDecoration(
                      color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                      border: Border.all(color: buttonColor),
                      borderRadius: BorderRadius.circular(12.sp)),
                  isTodayHighlighted: false,
                  weekendTextStyle: textTheme().bodyMedium!.copyWith(
                      fontSize: 14.51.sp,
                      fontWeight: FontWeight.w500,
                      height: 0,
                      color: setColor(light: lightInActiveColor, dark: darkInActiveColor)
                  )),
              weekendDays: const [6, 7],
              firstDay: DateTime.utc(2024,3),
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
                if(![6,7].contains(selectedDay.weekday)){
                  setState(() {
                    _selectedDay = selectedDay;
                  },);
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
              padding:  EdgeInsets.all(16.sp),
              child: tradeButton(
                  onPressed: () {
                    setState(() {
                      callBack!(_selectedDay!);
                      Provider.of<PortfolioDetailVM>(NavigationService.navigatorKey.currentContext!,listen: false).setSingleSelectionFilter=1;
                      print("========date====");
                      print( Provider.of<PortfolioDetailVM>(NavigationService.navigatorKey.currentContext!,listen: false).getSingleSelectionFilter);
                      CustomNavigation.pop();
                    },);

                  },
                  title: AppLocalizations.of(context)!.confirm,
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
        );
      },),
    );
  }
  @override
  Widget build(BuildContext context) {
    print("==============mutual_build==>");

    mediaQuery = MediaQuery.of(context);
    // return Text(AppLocalizations.of(context)!.helloWorld);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Consumer<MutualFundsVM>(
        builder: (context, value, child) {
          print("=======value.getIsDashBoarLoaded==========");
          print(value.getIsDashBoarLoaded);
          if (value.getIsDashBoarLoaded == false) {
            return Center(
                child: CircularProgressIndicator.adaptive(
              backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
            ));
          } else {
            return SingleChildScrollView(
              key: const ValueKey("dashboard_scroll"),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 16),
                  searchBar(),
                  KycCheckView(),
                  Consumer<MutualFundsVM>(
                    builder: (context, value, child) {
                      return CommonResponse(
                          responseData: value.portfolioTotalDailyPLResponse,
                          child:
                              portFolio(value.portfolioTotalDailyPLResponse));
                    },
                  ),
                  Consumer<WatchListVM>(
                    builder: (context, value, child) {
                      return CommonResponse(
                        noDataTitle: "",
                        responseData: value.getWatchList,
                        child: WatchListCardView(
                          key: const ValueKey("watch_list_card"),
                          otherData: value.getWatchList.otherData,
                          onTap: (int index) {
                            MfMethodChannel().fundDetailsNativeNavigation(
                                Source(
                                    risk: value.getWatchList.data![index].risk!,
                                    type: value.getWatchList.data![index].type!,
                                    cmotsCategory: value
                                        .getWatchList.data![index].cmotsCategory
                                        .toString(),
                                    name: value.getWatchList.data![index].name!,
                                    image:
                                        value.getWatchList.data![index].image!,
                                    appreciateId: value.getWatchList
                                        .data![index].appreciateId!));

                          },
                        ),
                      );
                    },
                  ),
                  investmentList(),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.only(left: 24, right: 24),
                    child: grayDivider(),
                  ),
                  const SizedBox(height: 24),
                  InvestmentCalculator(),
                  SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.only(left: 24, right: 24),
                    child: grayDivider(),
                  ),
                  SizedBox(height: 24),
                  Consumer<PopularFundsVM>(
                    builder: (context, value, child) => CommonResponse(
                        responseData: value.getPopularFundsList,
                        child: CommonCardView(
                            key: const ValueKey("common_list_card"),
                            AppLocalizations.of(context)!.popular_funds,
                            otherData: value.getPopularFundsList.otherData,
                            true,
                            value.getPopularFundsList.data?.hits?.listOfHits,
                            NavigateEnum.popularMf, onTap: (int index) {
                          MfMethodChannel().fundDetailsNativeNavigation(Source(
                              risk: value.getPopularFundsList.data?.hits
                                      ?.listOfHits![index].sSource!.risk ??
                                  '',
                              type: value.getPopularFundsList.data?.hits
                                      ?.listOfHits![index].sSource!.type ??
                                  '',
                              cmotsCategory: value
                                  .getPopularFundsList
                                  .data!
                                  .hits!
                                  .listOfHits![index]
                                  .sSource!
                                  .cmotsCategory!,
                              name:
                                  value.getPopularFundsList.data?.hits?.listOfHits![index].sSource!.name ??
                                      '',
                              image: value.getPopularFundsList.data?.hits
                                      ?.listOfHits![index].sSource!.image ??
                                  '',
                              appreciateId: value
                                      .getPopularFundsList
                                      .data
                                      ?.hits
                                      ?.listOfHits![index]
                                      .sSource!
                                      .appreciateId ??
                                  ''));
                        })),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          CustomNavigation.push(BankListScreen());
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Widget searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24.0,
      ),
      child: Center(
        child: InkWell(
          key: const ValueKey("search_key"),
          onTap: () {
            MfMethodChannel().searchNativeNavigation(
                isSearchBar: true, type: "", icon: "", title: "", subTitle: "");

          },
          child: Container(
            //width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.only(
              top: 14,
              left: 16,
              right: 20,
              bottom: 14,
            ),
            decoration: BoxDecoration(
              color: setColor(
                  dark: darkFillBackground, light: lightFillBackground),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  Assets.packages_mf_flutter_icons_search_png,
                  color: setColor(
                      light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                  width: 15,
                  height: 15,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: IgnorePointer(
                    child: TextFormField(
                      readOnly: true,
                      controller: searchController,
                      cursorColor:
                          setColor(light: lightPrimary, dark: darkPrimary),
                      style: textTheme().bodyLarge?.copyWith(
                            fontSize: 14.0.sp,
                            fontWeight: FontWeight.w400,
                          ),
                      decoration: InputDecoration(
                        hintText:
                            AppLocalizations.of(context)!.search_mutual_funds,
                        hintStyle: TextStyle(
                          fontSize: 14.0.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget investmentList() {
    return Consumer<MutualFundsVM>(builder: (context, value, child) {
      return CommonResponse(
        responseData: value.getFundCategoryList,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 0),
                child: Text(
                  AppLocalizations.of(context)!.make_an_investment_today,
                  style: textTheme().titleLarge?.copyWith(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w800,
                      // 800 in Flutter corresponds to FontWeight.w800
                      fontStyle: FontStyle.normal,
                      //fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                      height: 0,
                      letterSpacing: 0.5),
                ),
              ),
              SizedBox(
                height: 18,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0),
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: categoryList(value.getFundCategoryList),
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 18.0,
                    mainAxisSpacing: 18.0,
                  ),
                  itemBuilder: (context, index) {
                    if (index + 1 == categoryList(value.getFundCategoryList)) {
                      return InkWell(
                          key: const ValueKey("see_more"),
                          onTap: () {
                            commonBottomSheet(
                                bgColor: setColor(
                                    light: lightCardColor, dark: darkCardColor),
                                context,
                                showTitle: false,
                                title: AppLocalizations.of(context)!
                                    .make_your_investment_today,
                                titleTextSize: 16.sp, child:
                                    Consumer<MutualFundsVM>(
                                        builder: (context, value, child) {
                              return CommonResponse(
                                responseData: value.getFundCategoryList,
                                child: Expanded(
                                    child: GridView.builder(
                                  physics: BouncingScrollPhysics(),
                                  shrinkWrap: true,
                                  padding: EdgeInsets.only(bottom: 16),
                                  itemCount:
                                      value.getFundCategoryList.data!.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 18.0,
                                    mainAxisSpacing: 18.0,
                                  ),
                                  itemBuilder: (context, index) {
                                    List<String> splitValues = value
                                        .getFundCategoryList
                                        .data![index]
                                        .displayText!
                                        .split(' ');
                                    return InkWell(
                                      key: const ValueKey("fund_bottom_sheet"),
                                      onTap: () {
                                        CustomNavigation.pop();
                                        MfMethodChannel()
                                            .searchNativeNavigation(
                                                type: value.getFundCategoryList
                                                    .data![index].displayText!,
                                                icon: '',
                                                isSearchBar: true,
                                                subTitle: '',
                                                title: '');

                                        /*if (Platform.isAndroid) {
                                              if (kReleaseMode) {
                                                MfMethodChannel().searchNativeNavigation(
                                                    type: value.getFundCategoryList.data![index].displayText!,
                                                    icon: '',
                                                    isSearchBar: true,
                                                    subTitle: '',
                                                    title: '');
                                              } else {
                                                CustomNavigation.push(
                                                  SearchPage(
                                                    type: value.getFundCategoryList.data![index].displayText!,
                                                    icon: '',
                                                    isSearchBar: true,
                                                    subTitle: '',
                                                    title: '',
                                                  ),
                                                );
                                              }
                                            }else{
                                              CustomNavigation.push(
                                                SearchPage(
                                                  type: value.getFundCategoryList.data![index].displayText!,
                                                  icon: '',
                                                  isSearchBar: true,
                                                  subTitle: '',
                                                  title: '',
                                                ),
                                              );
                                            }*/
                                      },
                                      child: Column(
                                        children: [
                                          Expanded(
                                            child: commonImage(
                                                image: Uri.encodeFull(value
                                                    .getFundCategoryList
                                                    .data![index]
                                                    .fundImage!),
                                                height: 0,
                                                width: 50),
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          if (splitValues.length == 2) ...[
                                            //'${splitValues.first}\n${splitValues.skip(1).join(' ')}';
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5, right: 5),
                                              child: Text(
                                                '${splitValues.first}\n${splitValues.skip(1).join(' ')}',
                                                style: textTheme()
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      fontSize: 14.0.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      height: 0,
                                                    ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ] else ...[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 5, right: 5),
                                              child: Text(
                                                value
                                                        .getFundCategoryList
                                                        .data![index]
                                                        .displayText!
                                                        .toString()[0]
                                                        .toUpperCase() +
                                                    value
                                                        .getFundCategoryList
                                                        .data![index]
                                                        .displayText!
                                                        .substring(1),
                                                style: textTheme()
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      fontSize: 14.0.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      height: 0,
                                                    ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    );
                                  },
                                )),
                              );
                            }));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Image.asset(
                                Assets
                                    .packages_mf_flutter_icons_mutual_funds_see_more_png,
                                height: 50,
                                width: 50,
                              )),
                              const SizedBox(
                                height: 5,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Text(
                                  AppLocalizations.of(context)!.see_more,
                                  style: textTheme().bodyLarge?.copyWith(
                                        fontSize: 14.0.sp,
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ));
                    } else {
                      List<String> splitValues = value
                          .getFundCategoryList.data![index].displayText!
                          .split(' ');
                      return InkWell(
                        key: const ValueKey("fund_search"),
                        onTap: () {
                          MfMethodChannel().searchNativeNavigation(
                              type: value.getFundCategoryList.data![index]
                                  .displayText!,
                              icon: '',
                              isSearchBar: true,
                              subTitle: '',
                              title: '');
                          /* if (Platform.isAndroid) {
                            if (kReleaseMode) {
                              MfMethodChannel().searchNativeNavigation(
                                type: value.getFundCategoryList.data![index].displayText!,
                                icon: '',
                                isSearchBar: true,
                                subTitle: '',
                                title: '');
                            } else {
                              CustomNavigation.push(
                                SearchPage(
                                  type: value.getFundCategoryList.data![index].displayText!,
                                  icon: '',
                                  isSearchBar: true,
                                  subTitle: '',
                                  title: '',
                                ),
                              );
                            }
                          }
                          else{
                            CustomNavigation.push(
                              SearchPage(
                                type: value.getFundCategoryList.data![index].displayText!,
                                icon: '',
                                isSearchBar: true,
                                subTitle: '',
                                title: '',
                              ),
                            );
                          }*/
                        },
                        child: Column(
                          children: [
                            Expanded(
                              child: commonImage(
                                  image: Uri.encodeFull(value
                                      .getFundCategoryList
                                      .data![index]
                                      .fundImage!),
                                  height: 50,
                                  width: 50),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            if (splitValues.length == 2) ...[
                              //'${splitValues.first}\n${splitValues.skip(1).join(' ')}';
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Text(
                                  '${splitValues.first}\n${splitValues.skip(1).join(' ')}',
                                  style: textTheme().bodyLarge?.copyWith(
                                        fontSize: 14.0.sp,
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ] else ...[
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Text(
                                  value.getFundCategoryList.data![index]
                                          .displayText!
                                          .toString()[0]
                                          .toUpperCase() +
                                      value.getFundCategoryList.data![index]
                                          .displayText!
                                          .substring(1),
                                  style: textTheme().bodyLarge?.copyWith(
                                        fontSize: 14.0.sp,
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                      ),
                                  textAlign: TextAlign.center,
                                  maxLines: 4, // Display a maximum of 2 lines
                                ),
                              ),
                            ]
                          ],
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  int categoryList(FundCategoryModel val) {
    if (val.data == null) {
      return 0;
    } else if (val.data!.length > 5) {
      return 6;
    } else {
      return val.data!.length + 1;
    }
  }

  Widget portFolio(PortfolioOneDayDailyResponse portfolioTotalDailyPLResponse) {
    final data = portfolioTotalDailyPLResponse;

    return (data.data == null ||
        data.data!.totalInvested == null ||
        data.data!.totalInvested == 0.0)
        ? SizedBox.shrink()
        : Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0.sp)
          .copyWith(bottom: 0.h),
      child: Column(
        children: [
          SizedBox(height: 16.sp),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context)!.portfolio,
                  style: textTheme().titleMedium?.copyWith(
                      height: 0,
                      fontWeight: FontWeight.w800,
                      fontSize: 16.sp)),
              InkWell(
                key: ValueKey('view investments'),
                onTap: () {
                  MfMethodChannel().portfolioNativeNavigation();
                },
                child: Text(
                    AppLocalizations.of(context)!.view_investments,
                    style: textTheme().titleSmall?.copyWith(
                        color: setColor(
                            light: lightTitleColor, dark: darkTitleColor),
                        height: 0,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp)),
              )
            ],
          ),
          SizedBox(height: 16.sp),
          InkWell(
            key: ValueKey('view investments'),
            onTap: (){
              MfMethodChannel().portfolioNativeNavigation();
            },
            child: Center(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    height: 150.h,
                    decoration: BoxDecoration(
                      color:portfolioBg(val: (
                          mutualVM.getCurrentIndex == 0?double.parse((data.data!.pnl!.total!.value )
                          .toString()):double.parse((data.data!.pnl!.daily!.value )
                          .toString())),failOpacity: 0.1,successOpacity: 0.1,neutralOpacity: 0.05),
                      border: Border.all(
                        color: mutualVM.getCurrentIndex == 0
                            ? portfolioBg(val: (double.parse((data.data!.pnl!.total!.value )
                            .toString())),failOpacity: 0.6,successOpacity: 0.6,neutralOpacity: 0.6)
                        : mutualVM.getCurrentIndex == 2
                          ?portfolioBg(val: (double.parse((data.data!.pnl!.daily!.value ?? 0)
                          .toString())),failOpacity: 0.6,successOpacity: 0.6,neutralOpacity: 0.6)
                          :Colors.white ,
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
                              mutualVM.getCurrentIndex == 0
                                  ? "₹${commaValue(double.parse(data.data!.pnl!.total!.value!.toStringAsFixed(2)))}"
                                  : mutualVM.getCurrentIndex == 2
                                  ? "₹${commaValue(double.parse(data.data!.pnl!.daily!.value!.toString()).toPrecision(2))}"
                                  : '',
                              style: textTheme().titleLarge?.copyWith(
                                  color:
                                  mutualVM.getCurrentIndex == 0
                                      ?  portfolioBg(val: (double.parse((data.data!.pnl!.total!.value ?? 0)
                                      .toString())),failOpacity: 1,successOpacity: 1,neutralOpacity: 1)
                                      : mutualVM.getCurrentIndex == 2
                                      ? portfolioBg(val: (double.parse((data.data!.pnl!.daily!.value ?? 0)
                                      .toString())),failOpacity: 1,successOpacity: 1,neutralOpacity: 1)
                                      : Colors.white,
                                  height: 0,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 24.sp),
                            ),
                            SizedBox(width: 12.sp),
                            if((mutualVM.getCurrentIndex == 0 && data.data!.pnl!.total!.value!=0) || (mutualVM.getCurrentIndex == 2 && data.data!.pnl!.daily!.value!=0))...[
                              Container(
                                padding: EdgeInsets.all(3.sp),
                                decoration: BoxDecoration(
                                    color:mutualVM.getCurrentIndex == 0
                                        ?  portfolioBg(val: (double.parse((data.data!.pnl!.total!.value ?? 0)
                                        .toString())),failOpacity: 1,successOpacity: 1,neutralOpacity: 1)
                                        : mutualVM.getCurrentIndex == 2
                                        ? portfolioBg(val: (double.parse((data.data!.pnl!.daily!.value ?? 0)
                                        .toString())),failOpacity: 1,successOpacity: 1,neutralOpacity: 1)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(5.sp)),
                                child: Icon(
                                    mutualVM.getCurrentIndex == 0
                                        ? (double.parse(
                                        (data.data!.pnl!.total!.value ??
                                            0)
                                            .toString()) >
                                        0)
                                        ? Icons.arrow_upward
                                        : Icons.arrow_downward
                                        : mutualVM.getCurrentIndex == 2
                                        ? (double.parse((data.data!.pnl!.daily!
                                        .value ??
                                        0)
                                        .toString()) >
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
                                mutualVM.getCurrentIndex == 0
                                    ? "${data.data!.pnl!.total!.absoluteReturn.toStringAsFixed(2) ?? ''}%"
                                    : mutualVM.getCurrentIndex == 2
                                    ? "${data.data!.pnl!.daily!.absoluteReturn.toStringAsFixed(2) ?? ''}%"
                                    : '',
                                style: textTheme().bodyLarge?.copyWith(
                                  height: 0,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: mutualVM.getCurrentIndex == 0
                                      ? (double.parse((data.data!.pnl!.total!
                                      .value ??
                                      0)
                                      .toString()) >
                                      0)
                                      ? setColor(
                                      light: lightSuccessTextColor,
                                      dark: darkSuccessTextColor)
                                      : setColor(
                                      light: lightWarningTextColor,
                                      dark: darkWarningTextColor)
                                      : mutualVM.getCurrentIndex == 2
                                      ? (double.parse((data.data!.pnl!
                                      .daily!.value ??
                                      0)
                                      .toString()) >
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
                        SizedBox(height: 30.sp,)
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
                                            fontWeight: mutualVM.getCurrentIndex == 0
                                                ? FontWeight.w700
                                                : FontWeight.w400,
                                            color: mutualVM.getCurrentIndex == 0
                                                ? setColor(
                                                light:
                                                lightCaptionTextColor,
                                                dark:
                                                darkCaptionTextColor)
                                                : setColor(
                                                light: lightInActiveColor,
                                                dark: darkInActiveColor)),
                                      )),
                                  IgnorePointer(
                                    child: Container(
                                      width: 5.sp,
                                      height: 5.sp,
                                      decoration: BoxDecoration(
                                          color: setColor(
                                              light: lightFillIndigoBackground,
                                              dark: darkFillIndigoBackground),
                                          shape: BoxShape.circle),
                                    ),
                                  ),
                                  Padding(
                                      padding: EdgeInsets.only(
                                          left: 14.sp, right: 14.sp),
                                      child: Text(
                                        "Day’s P&L",
                                        style: textTheme().labelMedium?.copyWith(
                                            height: 0,
                                            fontSize: 12.sp,
                                            fontWeight: mutualVM.getCurrentIndex == 2
                                                ? FontWeight.w700
                                                : FontWeight.w400,
                                            color: mutualVM.getCurrentIndex == 2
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
                                  setState(() {
                                    mutualVM.setCurrentIndex = position;
                                  });if (position == 0) {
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
                      child:Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.of(context)!.invested,
                                style: textTheme().bodyMedium?.copyWith(
                                    height: 0,
                                    color: setColor(
                                        light: lightBodyTextColor,
                                        dark: darkBodyTextColor),
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(height: 4.sp),

                              Text(
                                data.data?.totalInvested != null
                                    ? "₹${commaValue(double.parse(data.data?.totalInvested!.toStringAsFixed(2)))}"
                                    : "",
                                style: textTheme().titleLarge?.copyWith(
                                    height: 0,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14.sp),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                AppLocalizations.of(context)!.current,
                                style: textTheme().bodyMedium?.copyWith(
                                    fontSize: 14.sp,
                                    height: 0,
                                    color: setColor(
                                        light: lightBodyTextColor,
                                        dark: darkBodyTextColor),
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(height: 4.sp),
                              Text(
                                data.data?.currentValue != null
                                    ? "₹${commaValue(double.parse(data.data?.currentValue!.toStringAsFixed(2)))}"
                                    : "₹-",
                                style: textTheme().titleLarge?.copyWith(
                                    height: 0,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14.sp),
                              ),
                            ],
                          ),
                        ],
                      ) ,
                      //height: 100,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 24,),
            child: grayDivider(),
          ),
        ],
      ),
    );

  }
}

Widget commonText(String title, bool isCurrentIndex) {
  return Text(
    title,
    style: textTheme().labelMedium?.copyWith(
        height: 0,
        fontSize: 12.sp,
        fontWeight: isCurrentIndex == true ? FontWeight.w700 : FontWeight.w400,
        color: isCurrentIndex == true
            ? setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor)
            : setColor(light: lightInActiveColor, dark: darkInActiveColor)),
  );
}






