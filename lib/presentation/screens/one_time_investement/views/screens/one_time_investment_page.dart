import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
import 'package:mf_flutter/presentation/common/common_slider.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart' as tab;
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/return_fund_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/payment_instruction.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/submitted_detail.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/custom_container_form_field.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/quick_fund_details.dart';
import 'package:mf_flutter/presentation/screens/start_sip/widgets/frequency_chip.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_one.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/one_time_vm.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class OneTimeInvestmentPage extends StatefulWidget {
  final OverviewData data;
  final String appreciateId;
  final String name;
  final bool? isFromSuccess;
  final String risk;
  final String type;
  final String category;
  final String mfId;
  final int index;

  OneTimeInvestmentPage(
      {super.key,
      required this.data,
      required this.name,
      required this.appreciateId,
      required this.risk,
      required this.type,
      required this.category,
      required this.mfId,
      required this.index,
      this.isFromSuccess});

  @override
  State<OneTimeInvestmentPage> createState() => _OneTimeInvestmentPageState();
}

class _OneTimeInvestmentPageState extends State<OneTimeInvestmentPage> with TickerProviderStateMixin {
  late OneTimeVM oneTimeVM;
  late ReturnFundDetailVM returnFundDetailVM;
  bool _isLoading = false;
  late int _selectedTabIndex = 2;
  TabController? tabController;
  int _selectedFrequencyIndex = 0;
  FocusNode focusNode = FocusNode();

  @override
  void dispose() {
    focusNode.dispose();
    tabController?.dispose();
    super.dispose();
  }

  final TextEditingController sipDobController = TextEditingController();
  List<String> frequencyList = ['Monthly', 'Weekly', 'Daily'];
  final nomineeVM =
      Provider.of<NomineeListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);

  @override
  void initState() {
    _isLoading = true;
    oneTimeVM = OneTimeVM();

    tabController = TabController(length: 3, vsync: this);
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((timeStamp) {
      Future.delayed(Duration(milliseconds:1000),() {
        setState(() {
          FocusScope.of(context).requestFocus(focusNode);
        });

      },);

      returnFundDetailVM = ReturnFundDetailVM();
      returnFundDetailVM.appreciateId = widget.appreciateId;
      fetchData();
      setState(() {
        _selectedTabIndex = widget.index;
        tabController?.index = _selectedTabIndex;
      });
    });
    super.initState();
  }

  Future<void> fetchData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await nomineeVM.getNominee(widget.mfId);
      (widget.mfId == "") ? oneTimeVM.isFirstInvestment = true : oneTimeVM.isFirstInvestment = false;
      await oneTimeVM.getFundDetailsForMinMax(
          widget.appreciateId); // will work with this id b7b9788e-37f8-4e64-8692-04170da072ed
      await oneTimeVM.getYearWiseReturn(widget.appreciateId, "appreciate_id");
      _isLoading = false;
      oneTimeVM.setQuickFundDetail(widget.data, widget.risk, widget.type, widget.category);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        if (widget.isFromSuccess ?? false) {
          CustomNavigation.pushAndRemoveUntil(
            NavigationScreen(
              navigate: {"navigate": 0},
            ),
          );
        } else {
          Navigator.pop(context);
        }
      },
      child: Consumer<NomineeListVM>(
        builder: (context, value, child) {
          return Scaffold(
            body: Scaffold(
              appBar: commonAppBar(
                  title: _selectedTabIndex == 0
                      ? AppLocalizations.of(context)!.one_time_investment
                      : 'Start SIP',
                  context: context,
                  textStyle: textTheme().titleMedium?.copyWith(
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                      fontWeight: FontWeight.w500,
                      height: 0.sp,
                      fontSize: 16.sp),
                  onTap: () {
                    if (widget.isFromSuccess ?? false) {
                      CustomNavigation.pushAndRemoveUntil(
                        NavigationScreen(
                          navigate: {"navigate": 0},
                        ),
                      );
                    } else {
                      Navigator.pop(context);
                    }
                  }),
             // resizeToAvoidBottomInset: false,
              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0.sp),
                child: ChangeNotifierProvider<OneTimeVM>(
                  create: (_) => oneTimeVM,
                  builder: (context, child) => Consumer<OneTimeVM>(builder: (context, value, child) {
                    if (_isLoading) {
                      print('loading true');
                      return Column(
                        children: [
                          Shimmer.fromColors(
                            baseColor: shimmerBgColor,
                            highlightColor: shimmerHighlightColor,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 10,
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: setColor(light: pureWhite, dark: blackColor), borderRadius: BorderRadius.circular(12.0)),
                                    height: 50,
                                  ),
                                ),
                                const Spacer(),
                                Expanded(
                                  child: Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                        color: setColor(light: pureWhite, dark: blackColor), borderRadius: BorderRadius.circular(12.0)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 28),
                          Shimmer.fromColors(
                            baseColor: shimmerBgColor,
                            highlightColor: shimmerHighlightColor,
                            child: Container(
                              padding: const EdgeInsets.only(bottom: 20),
                              width: size.width,
                              decoration: BoxDecoration(
                                color: setColor(light: lightCardColor, dark: darkCardColor),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(16),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 200,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 16),
                                    Row(
                                      children: [
                                        Container(
                                          width: 50,
                                          height: 30,
                                          color: setColor(light: pureWhite, dark: blackColor),
                                        ),
                                        const SizedBox(width: 15),
                                        Container(
                                          width: 50,
                                          height: 30,
                                          color: setColor(light: pureWhite, dark: blackColor),
                                        ),
                                        const SizedBox(width: 15),
                                        Container(
                                          width: 50,
                                          height: 30,
                                          color: setColor(light: pureWhite, dark: blackColor),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Shimmer.fromColors(
                            baseColor: shimmerBgColor,
                            highlightColor: shimmerHighlightColor,
                            child: Container(
                              width: MediaQuery.sizeOf(context).width - 100,
                              height: 20,
                              decoration: BoxDecoration(
                                  color: setColor(light: pureWhite, dark: blackColor), borderRadius: BorderRadius.circular(12.0)),
                            ),
                          ),
                        ],
                      );
                    } else {
                      print('not loading');
                      return SingleChildScrollView(
                        key: ValueKey('SingleChildScrollView'),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 12,
                                  child: Text(
                                    widget.name,
                                    style: textTheme().titleLarge?.copyWith(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w800,
                                          height: 0,
                                        ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    key: ValueKey('quick_fund_bottomsheet'),
                                    onTap: () {

                                      if (oneTimeVM.model.fundSize != null) {
                                        commonMutualFundsBottomSheet(
                                          showTitle: false,
                                          context,
                                          bottomSheetBoxConstraints: BoxConstraints(
                                              maxHeight: MediaQuery.sizeOf(context).height * 0.55.sp),
                                          bgColor: setColor(light: lightCardColor, dark: darkCardColor),
                                          //padding: EdgeInsets.all(32.sp),
                                          titleTextSize: 18.sp,
                                          titleTextStyle: textTheme()
                                              .titleMedium
                                              ?.copyWith(fontWeight: FontWeight.w800, fontSize: 18.sp),
                                          child: QuickFundDetailsInfoWidget(oneTimeVM.model, widget.name),
                                        );
                                      }
                                    },
                                    child: SvgPicture.asset(
                                      Assets.packages_mf_flutter_icons_mutual_funds_filter_svg,
                                      colorFilter: ColorFilter.mode(
                                          setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                          BlendMode.srcIn),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 30.sp,
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.topCenter,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                  child: Container(
                                    padding:
                                        EdgeInsets.only(bottom: 20.sp, top: 20.sp, left: 16.sp, right: 16.sp),
                                    width: size.width,
                                    decoration: BoxDecoration(
                                        color: setColor(light: lightCardColor, dark: darkCardColor),
                                        borderRadius: BorderRadius.circular(16.sp),
                                        boxShadow: [
                                          BoxShadow(
                                            color: greyColor.withOpacity(0.3.sp),
                                            blurRadius: 16,
                                            offset: const Offset(0, 0),
                                            blurStyle: BlurStyle.outer,
                                          ),
                                        ]),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 10.sp),
                                        CustomContainerTestField(
                                          oneTime: true,
                                          focus: focusNode,title: AppLocalizations.of(context)!.investment_amount,
                                          controller: oneTimeVM.textEditingController,
                                          isError: oneTimeVM.isValidation(context),
                                          prefixBoxConstraints: BoxConstraints(),
                                          isOpen: focusNode.hasFocus,
                                          callback: () {
                                            setState(() {
                                              oneTimeVM.isError = true;
                                            });
                                          },

                                          prefix: Text(
                                            "₹",
                                            style: textTheme().bodyLarge?.copyWith(
                                                height: 0, fontWeight: FontWeight.w500, fontSize: 16.sp),
                                          ),
                                        ),
                                        SizedBox(height: 12.sp),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              InkWell(
                                                  onTap: () {
                                                    setAmt('1,000');
                                                  },
                                                  child: amtChip(context, "+1,000")),
                                              const SizedBox(width: 10),
                                              InkWell(
                                                  onTap: () {
                                                    setAmt('2,000');
                                                  },
                                                  child: amtChip(context, "+2,000")),
                                              const SizedBox(width: 10),
                                              InkWell(
                                                  onTap: () {
                                                    setAmt('5,000');
                                                  },
                                                  child: amtChip(context, "+5,000")),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: _selectedTabIndex == 2 ? 25.sp : 3),
                                        if (_selectedTabIndex == 2)
                                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                            MyText(
                                              title: ' Select frequency',
                                              size: 16.sp,
                                              color: setColor(light: lightTextColor, dark: darkTextColor),
                                              fontWeight: FontWeight.w500,
                                            ),
                                            const SizedBox(
                                              height: 15,
                                            ),
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context).width,
                                              height: 38.sp,
                                              child: ListView.builder(
                                                  padding: const EdgeInsets.only(top: 0),
                                                  shrinkWrap: true,
                                                  scrollDirection: Axis.horizontal,
                                                  physics: const NeverScrollableScrollPhysics(),
                                                  itemCount: frequencyList.length,
                                                  itemBuilder: (BuildContext context, int index) {
                                                    return InkWell(
                                                        onTap: () {
                                                          // if (index == 1) {
                                                          // }
                                                          // // format = DateFormat(
                                                          // //     'dd MMMM, yyyy - EEEE');
                                                          // else {
                                                          //   final format =
                                                          //       DateFormat(
                                                          //           'dd MMMM, yyyy');
                                                          //   sipDobController.text =
                                                          //       format
                                                          //           .format(
                                                          //               sipDobController
                                                          //                   .text)
                                                          //           .toString();
                                                          // }

                                                          _selectedFrequencyIndex = index;
                                                          setState(() {});
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.only(left: index == 0 ? 0 : 8.0),
                                                          child: frequencyChip(
                                                              context,
                                                              frequencyList[index],
                                                              _selectedFrequencyIndex == index
                                                                  ? true
                                                                  : false),
                                                        ));
                                                  }),
                                            ),
                                            const SizedBox(height: 13),
                                            InkWell(
                                              onTap: () {
                                                commonDateFilter((String val) {
                                                  setState(() {
                                                    sipDobController.text = val;
                                                  });
                                                }, context, _selectedFrequencyIndex == 1);
                                              },
                                              child: Stack(
                                                children: [
                                                  CustomContainerTestField(
                                                    oneTime: true,
                                                    title: "SIP date",
                                                    isEnable: false,
                                                    controller: sipDobController,
                                                    isError: ErrorModel(isError: false),
                                                    isWeek: sipDobController.text.length >= 27,
                                                  ),
                                                  Positioned(
                                                    right: 20,
                                                    top: 28.sp,
                                                    child: SvgPicture.asset(
                                                      Assets
                                                          .packages_mf_flutter_icons_mutual_funds_calendar_svg,
                                                      colorFilter: ColorFilter.mode(
                                                          setColor(
                                                              light: lightPrimaryIconColor,
                                                              dark: darkPrimaryIconColor),
                                                          BlendMode.srcIn),
                                                      height: 23.sp,
                                                      width: 26.sp,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ]),
                                        SizedBox(
                                          height: 5,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                //tabs
                                Visibility(
                                  visible: false,
                                  child: Positioned(
                                    top: -10,
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      alignment: Alignment.topCenter,
                                      children: <Widget>[
                                        DefaultTabController(
                                          length: 3,
                                          child: Container(
                                            height: 40.sp,
                                            decoration: BoxDecoration(boxShadow: [
                                              BoxShadow(
                                                  blurRadius: 16.0,
                                                  offset: const Offset(0, 2),
                                                  color: containerShadow.withOpacity(0.1)),
                                            ]),
                                            child: ClipRRect(
                                              borderRadius: const BorderRadius.only(
                                                  bottomLeft: Radius.circular(12.0),
                                                  bottomRight: Radius.circular(12.0)),
                                              child: Material(
                                                color: setColor(
                                                    light: lightFillBackground, dark: darkFillBackground),
                                                child: tab.TabBar(
                                                  controller: tabController,
                                                  isScrollable: true,
                                                  unselectedLabelColor: setColor(light: hintInfotextColorLight, dark: hintInfotextColorDark),
                                                  labelColor: setColor(light: buttonColor, dark: buttonColorDark),
                                                  indicatorSize: TabBarIndicatorSize.label,
                                                  indicator: UnderlineTabIndicator(
                                                    borderSide: BorderSide(
                                                        width: 2,
                                                        color:
                                                            setColor(light: lightPrimary, dark: darkPrimary)),
                                                    insets: EdgeInsets.only(
                                                        left: _selectedTabIndex == 0 ? 25 : 10,
                                                        right: _selectedTabIndex == 0 ? 10 : 25),
                                                  ),
                                                  tabs: [
                                                    Padding(
                                                      padding: const EdgeInsets.only(
                                                          top: 5, left: 25, right: 10, bottom: 5),
                                                      child: Text(
                                                        'One Time',
                                                        style: _selectedTabIndex == 0
                                                            ? textTheme().titleMedium?.copyWith(
                                                                color: setColor(
                                                                    light: lightPrimary, dark: darkPrimary))
                                                            : textTheme().titleSmall?.copyWith(
                                                                  color: setColor(
                                                                      light: lightInActiveColor,
                                                                      dark: darkInActiveColor),
                                                                ),
                                                      ),
                                                    ),
                                                    Container(
                                                        width: 5,
                                                        height: 5,
                                                        decoration: BoxDecoration(
                                                            color: setColor(light: disabledCheck, dark: disabledCheckDark), shape: BoxShape.circle)),
                                                    Padding(
                                                      padding: const EdgeInsets.only(
                                                          top: 5, left: 10, right: 25, bottom: 5),
                                                      child: Text(
                                                        sip,
                                                        style: _selectedTabIndex == 2
                                                            ? textTheme().titleMedium?.copyWith(
                                                                color: setColor(
                                                                    light: lightPrimary, dark: darkPrimary))
                                                            : textTheme().titleSmall?.copyWith(
                                                                color: setColor(
                                                                    light: lightInActiveColor,
                                                                    dark: darkInActiveColor)),
                                                      ),
                                                    )
                                                  ],
                                                  onTap: (position) {
                                                    print('clicked $position');
                                                    setState(() {
                                                      _selectedTabIndex = position;
                                                      // tabController?.index = position;
                                                      // position == 2 ? 1 : 0;
                                                    });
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
                                ),
                              ],
                            ),
                            SizedBox(height: 25),
                            customRichText(),
                          ],
                        ),
                      );
                    }
                  }),
                ),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
              floatingActionButton: _isLoading
                  ? Padding(
                      padding: EdgeInsets.all(24.0.sp),
                      child: Shimmer.fromColors(
                        baseColor: shimmerBgColor,
                        highlightColor: shimmerHighlightColor,
                        child: CommonElevatedButton(
                          key: const ValueKey('invest'),
                          text: 'loading',
                          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                          showBorder: false,
                          textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                          onPressed: () {},
                        ),
                      ),
                    )
                  : Consumer<NomineeListVM>(
                      builder: (context, value, child) {
                        return value.isNomineeInvested ? investButton() : addNomineeButton(value);
                      },
                    ),
            ),
          );
        },
      ),
    );
  }

  Widget investButton() {
    return Padding(
      padding: EdgeInsets.all(focusNode.hasFocus ? 0 : 24.0.sp),
      child: CommonElevatedButton(
          borderRadius: focusNode.hasFocus ? 0 : 16.sp,
          key: const ValueKey('invest'),
          text: AppLocalizations.of(context)!.invest,
          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
          showBorder: false,
          textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
          onPressed: () {
            validateAmount(true);
            MixPanel.mixpanelTrack('Invest', true, 'one time investment screen');
          }),
    );
  }

  void validateAmount(bool isOneTime) {
    print(widget.appreciateId);
    setState(() {
      if (oneTimeVM.textEditingController.text == "") {
        oneTimeVM.isError = true;
        return;
      } else if (int.parse(oneTimeVM.textEditingController.text.replaceAll(',', '')) <
          oneTimeVM.minValueToCompare) {
        oneTimeVM.isError = true;
        return;
      } else if (int.parse(oneTimeVM.textEditingController.text.replaceAll(',', '')) >
          oneTimeVM.maxValueToCompare) {
        oneTimeVM.isError = true;
        return;
      } else {
        if (isOneTime)
        // oneTimeVM.checkValidation('b7b9788e-37f8-4e64-8692-04170da072ed', widget.data);
        {
          //oneTimeVM.checkValidation(widget.appreciateId, widget.data);
          oneTimeVM.checkValidation(widget.appreciateId, widget.data, widget.mfId);
        } else {
          oneTimeVM.validateSIP(widget.appreciateId, widget.data);
        }
      }
    });
  }

  void setAmt(String amt) {
    oneTimeVM.textEditingController.text = amt;
    setState(() {});
  }

  Widget addNomineeButton(NomineeListVM nomineeVM) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 18),
      child: CommonElevatedButton(
        key: const ValueKey("add_nominee"),
        text: 'add nominee',
        backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
        showBorder: false,
        textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
        onPressed: () {
          nomineeVM.currentFlowSet = _selectedTabIndex == 0 ? OTPPageEnum.oneTimeNominee : OTPPageEnum.sip;
          CustomNavigation.push(
            AddUpdateNomineeScreenOne(
              isOnBoarding: false,
              action: AddUpdateEnum.add,
              list: nomineeVM.newNomineeDetailsList,
              onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                setState(
                  () {
                    nomineeVM.baseNomineeDetailsList =
                        updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget customRichText() {
    return RichText(
      key: ValueKey('try_return_calculator'),
      text: TextSpan(
        text: AppLocalizations.of(context)!.still_confused,
        style: textTheme().bodyLarge?.copyWith(
            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
            fontWeight: FontWeight.w400,
            height: 0,
            fontSize: 14.sp),
        children: [
          //#0461E5
          TextSpan(
              text: AppLocalizations.of(context)!.try_returns_calculator,
              style: textTheme().titleSmall?.copyWith(
                  height: 0,
                  fontSize: 14.sp,
                  color: setColor(light: lightTitleColor, dark: darkTitleColor),
                  fontWeight: FontWeight.w500),
              recognizer: TapGestureRecognizer()
                ..onTap = () {

                  commonMutualFundsBottomSheet(
                    context,
                    child: calculator(oneTimeVM),
                    showTitle: false,
                    bgColor: setColor(light: lightCardColor, dark: darkCardColor),
                    padding: EdgeInsets.symmetric(horizontal: 24.sp, vertical: 10.sp),
                  );
                })
        ],
      ),
    );
  }

  void commonDateFilter(Function(String index)? callBack, BuildContext context, bool isWeek) {
    final DateTime nextMonth =
        DateTime(DateTime.now().year, DateTime.now().month + 1, DateTime.now().day + 1);
    commonMutualFundsBottomSheet(
      showTitle: false,
      context,
      child: CalendarDatePicker(
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: nextMonth,
        onDateChanged: (a) {
          DateFormat format;
          if (isWeek) {
            format = DateFormat('dd MMMM, yyyy - EEEE');
          } else {
            format = DateFormat('dd MMMM, yyyy');
            final String output = format.format(a);
            callBack!(output);
            CustomNavigation.pop();
          }
        },
      ),
    );
  }

  Widget calculator(OneTimeVM oneTimeVM) {
    return ChangeNotifierProvider(
      create: (_) => ReturnFundDetailVM(),
      builder: (context, child) {
        return StatefulBuilder(builder: (context, setState) {

          return Consumer2<ReturnFundDetailVM,OneTimeVM>(
            builder: (context, value, value2, child) {
              if(oneTimeVM.textEditingController.text.isNotEmpty) {
                value.investmentAmountController.text =
                    oneTimeVM.textEditingController.text.replaceAll(",", "");
              }
             // value.investmentAmountController.text= value2.textEditingController.text;
              value.appreciateId ??= widget.appreciateId;
              if (value.returnCalculatorResponse.data == null) {
                if (value.investmentAmountController.text.isEmpty) {
                  value.setInvestmentAmountController = value2.textEditingController.text == ""
                      ? oneTimeVM.minValueToCompare.toString()
                      : value2.textEditingController.text;
                }
                if (!value.isReturnYearListApiCalled) {
                  value
                      .fetchReturnYearListApi(companyId: widget.appreciateId, companyIdType: 'appreciate_id')
                      .then((apiResponse) {
                    if (apiResponse.isNotEmpty) {
                      value.isReturnYearListApiCalled = true;
                      value.setChipValue(0, widget.appreciateId);
                      print("herr");
                      setState(() {});
                    }
                  });
                }
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: textTheme()
                        .titleMedium
                        ?.copyWith(height: 0, fontWeight: FontWeight.w800, fontSize: 18.sp),
                  ),
                  SizedBox(
                    height: 12.sp,
                  ),
                  Text(
                    AppLocalizations.of(context)!.return_calculator_note,
                    style: textTheme().bodyMedium?.copyWith(
                        height: 0,
                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 24.0.sp),
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          width: MediaQuery.sizeOf(context).width,
                          decoration: BoxDecoration(
                              color: setColor(light: lightCardColor, dark: darkCardColor),
                              borderRadius: BorderRadius.circular(16.sp),
                              boxShadow: [
                                BoxShadow(
                                  color: greyColor.withOpacity(0.3.sp),
                                  blurRadius: 16,
                                  offset: const Offset(0, 0),
                                  blurStyle: BlurStyle.outer,
                                ),
                              ]),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: 16.sp, right: 16.sp, top: 20.sp),
                                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                      Expanded(
                                        child: Text(
                                          AppLocalizations.of(context)!.investment_amount,
                                          style: textTheme().titleMedium?.copyWith(
                                              height: 0,
                                              color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.sp),
                                        ),
                                      ),
                                      IntrinsicWidth(
                                          child: TextFormField(
                                        cursorColor: setColor(light: lightPrimary, dark: darkPrimary),
                                        keyboardType: TextInputType.number,
                                        controller: value.investmentAmountController,
                                        style: textTheme().headlineSmall?.copyWith(
                                              fontSize: 14.0.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                        decoration: InputDecoration(
                                            hintText: "0",
                                            errorMaxLines: 1,
                                            prefix: Text(
                                              "₹",
                                              style: textTheme().bodyMedium?.copyWith(
                                                  height: 0,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14.sp),
                                            ),
                                            errorStyle: const TextStyle(height: 0.0),
                                            border: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: setColor(light: blackColor, dark: pureWhite), // Border color (#E1ECFC)
                                                width: 1.0.sp, // Border width
                                              ),

                                              borderRadius: BorderRadius.circular(8.0.sp), // Border radius
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: setColor(
                                                    light: lightBorderMuteColor,
                                                    dark: darkBorderMuteColor), // Border color (#E1ECFC)
                                                width: 1.0.sp, // Border width
                                              ),
                                              borderRadius: BorderRadius.circular(8.0.sp), // Border radius
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: setColor(
                                                    light: lightBorderMuteColor, dark: darkBorderMuteColor),
                                                width: 1.0.sp, // Border width
                                              ),
                                              borderRadius: BorderRadius.circular(8.0.sp), // Border radius
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: setColor(
                                                    light: lightWarningTextColor, dark: darkWarningTextColor),
                                                width: 1.0.sp, // Border width
                                              ),
                                              borderRadius: BorderRadius.circular(8.0.sp), // Border radius
                                            ),
                                            focusedErrorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: setColor(
                                                    light: lightWarningTextColor, dark: darkWarningTextColor),
                                                width: 1.0.sp, // Border width
                                              ),
                                              borderRadius: BorderRadius.circular(8.0.sp), // Border radius
                                            ),
                                            contentPadding: EdgeInsets.only(
                                                left: 12.sp, right: 12.sp, bottom: 8.sp, top: 8.sp)),
                                        onChanged: (val) {
                                          if (isNotEmptyCondition(val)) {
                                            value.setInvestmentAmountController =
                                                val.toString().replaceAll(",", "");
                                            value.investmentAmountController.selection =
                                                TextSelection.collapsed(
                                                    offset: value.investmentAmountController.text.length);
                                          }
                                        },
                                        inputFormatters: <TextInputFormatter>[
                                          FilteringTextInputFormatter.digitsOnly,
                                          TextInputFormatter.withFunction((oldValue, newValue) {
                                            try {
                                              num intValue;
                                              intValue =
                                                  newValue.text.isNotEmpty ? double.parse(newValue.text) : 0;
                                              if (intValue > 100000) {
                                                final newText = 100000.toString();
                                                final newTextSelection =
                                                    TextSelection.collapsed(offset: newText.length);
                                                return TextEditingValue(
                                                  text: newText,
                                                  selection: newTextSelection,
                                                );
                                              } else {
                                                return newValue;
                                              }
                                            } catch (e) {
                                              return oldValue;
                                            }
                                          })
                                        ],
                                        textAlign: TextAlign.end,
                                        validator: (val) {
                                          if (isNotEmptyCondition(val)) {
                                            if (double.tryParse(val!.replaceAll(",", ""))! < 500) {
                                              return "";
                                            } else {
                                              return null;
                                            }
                                          } else {
                                            return "";
                                          }
                                        },
                                        //autovalidateMode: AutovalidateMode.onUserInteraction,
                                      )),
                                    ]),
                                  ),
                                  commonSlider(
                                      sliderKey: ValueKey('slider'),
                                      value: value.currentValue(value.investmentAmountController.text, 5000),
                                      max: double.tryParse(100000.toString()),
                                      min: double.tryParse(500.toString()),
                                      onSlide: (val) {
                                        value.setInvestmentAmountController =
                                            val.toString().replaceAll(".0", "");
                                      }),
                                  Padding(
                                    padding: EdgeInsets.only(left: 16.sp),
                                    child: SizedBox(
                                      height: 50,
                                      child: Row(
                                        children: [
                                          Text(
                                            AppLocalizations.of(context)!.over_the_past,
                                            style: textTheme().bodyMedium?.copyWith(
                                                fontSize: 14.sp,
                                                height: 0,
                                                fontWeight: FontWeight.w500,
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor)),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: ListView.builder(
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
                              Container(
                                padding: const EdgeInsets.only(top: 20),
                                decoration: BoxDecoration(
                                  color: setColor(light: lightCardColor, dark: darkCardColor),
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(16.sp),
                                      bottomRight: Radius.circular(16.sp)),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                                  width: MediaQuery.sizeOf(context).width - 30,
                                  decoration: BoxDecoration(
                                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(AppLocalizations.of(context)!.invested_amount,
                                                  style: textTheme().titleMedium?.copyWith(
                                                      height: 0,
                                                      color: setColor(
                                                          light: lightBodyColor, dark: darkBodyColor),
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w500)),
                                              SizedBox(height: 4.0.sp),
                                              if (value.returnCalculatorResponse.data != null)
                                                Text(
                                                    "₹${value.returnCalculatorResponse.data?.investedAmount?.value ?? ''}",
                                                    style: textTheme().titleLarge?.copyWith(
                                                        height: 0,
                                                        color: setColor(
                                                            light: lightTextColor, dark: darkTextColor),
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w800)),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(AppLocalizations.of(context)!.would_have_become,
                                                  style: textTheme().titleMedium?.copyWith(
                                                      height: 0,
                                                      color: setColor(
                                                          light: lightBodyColor, dark: darkBodyColor),
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w500)),
                                              SizedBox(height: 4.sp),
                                              Row(
                                                children: [
                                                  Text(
                                                      "₹${value.returnCalculatorResponse.data?.returnedAmount?.value?.toStringAsFixed(2) ?? ''}",
                                                      style: textTheme().titleLarge?.copyWith(
                                                          height: 0,
                                                          color: setColor(
                                                              light: lightTextColor, dark: darkTextColor),
                                                          fontSize: 14.sp,
                                                          fontWeight: FontWeight.w800)),
                                                  Text(
                                                      " ${value.returnCalculatorResponse.data?.returnInPercentage?.value?.toStringAsFixed(2) ?? ''}% ",
                                                      style: textTheme().titleMedium?.copyWith(
                                                          height: 0,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 14.sp,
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
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    AppLocalizations.of(context)!.return_calculator_note_one,
                    style: textTheme().bodyMedium?.copyWith(
                        color: setColor(light: lightBodyColor, dark: darkBodyColor),
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          );
        });
      },
    );
  }

// Widget sIPBottomWidget(double h, double w, bool show) {
//   return Container(
//     decoration: BoxDecoration(
//       color: setColor(light: pureWhite, dark: purplyblue),
//       borderRadius:
//           const BorderRadius.only(topLeft: Radius.circular(25.0), topRight: Radius.circular(25.0)),
//     ),
//     height: 135.sp,
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.end,
//       children: [
//         Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Image.asset(
//                 Assets.packages_mf_flutter_icons_start_sip_flower_png,
//                 height: 26,
//                 width: 22,
//               ),
//               const SizedBox(width: 6),
//               SizedBox(
//                 width: MediaQuery.sizeOf(context).width - 70,
//                 child: Text(
//                   _selectedFrequencyIndex == 0
//                       ? 'Your SIP of ₹${oneTimeVM.textEditingController.text.isEmpty ? '0' : oneTimeVM.textEditingController.text} would be processed on ${sipDobController.text.isEmpty ? '16th' : sipDobController.text} of every month'
//                       : _selectedFrequencyIndex == 1
//                           ? 'Your SIP of ₹${oneTimeVM.textEditingController.text.isEmpty ? '0' : oneTimeVM.textEditingController.text} would be processed on every ${sipDobController.text.isEmpty ? 'Monday starting 16th ${DateFormat('MMMM, yyyy').format(DateTime.now())}' : sipDobController.text}'
//                           : 'Your SIP of ₹${oneTimeVM.textEditingController.text.isEmpty ? '0' : oneTimeVM.textEditingController.text} would be processed daily (weekdays only) starting ${sipDobController.text.isEmpty ? '16th July 2023' : sipDobController.text}',
//                   maxLines: 2,
//                   textAlign: TextAlign.start,
//                   style: textTheme().titleMedium?.copyWith(
//                       color: setColor(light: lightTextColor, dark: darkTextColor),
//                       fontWeight: FontWeight.w500,
//                       fontSize: _selectedFrequencyIndex == 2 ? 13.sp : 14.sp),
//                 ),
//               ),
//             ]),
//         SizedBox(height: 18),
//         InkWell(
//           onTap: () {
//             if (show) {
//               if (sipDobController.text.isEmpty) {
//                 commonSnackBar('No date selected.');
//               } else {
//                 validateAmount(false);
//               }
//             } else {
//               CustomNavigation.push(
//                 AddUpdateNomineeScreenOne(
//                   action: AddUpdateEnum.add,
//                   list: nomineeVM.newNomineeDetailsList,
//                   onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
//                     setState(
//                       () {
//                         nomineeVM.baseNomineeDetailsList =
//                             updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
//                       },
//                     );
//                   },
//                 ),
//               );
//             }
//           },
//           child: Padding(
//             padding: const EdgeInsets.only(left: 22, right: 22, bottom: 18),
//             child: Container(
//               height: 55,
//               decoration: BoxDecoration(
//                   color: setColor(light: lightTitleColor, dark: darkTitleColor),
//                   borderRadius: BorderRadius.circular(16)),
//               width: MediaQuery.sizeOf(context).width,
//               //padding: EdgeInsets.only(top: 12,bottom: 12),
//               child: Center(
//                   child: Text(
//                 show ? 'start SIP' : 'add nominee',
//                 style: textTheme().titleMedium?.copyWith(
//                     color: setColor(light: lightFillBackground, dark: darkFillBackground),
//                     fontWeight: FontWeight.w500,
//                     fontSize: 14.sp),
//               )),
//             ),
//           ),
//         ),
//         // const SizedBox(height: 5),
//       ],
//     ),
//   );
// }
}


