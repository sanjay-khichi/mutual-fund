import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/investment_calculator_vm.dart';
import 'package:provider/provider.dart';
import 'package:mf_flutter/presentation/common/common_radio.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart' as tab;
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/textfields.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'mutual_funds.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class InvestmentCalculator extends StatefulWidget {
  const InvestmentCalculator({super.key});

  @override
  State<InvestmentCalculator> createState() => _InvestmentCalculatorState();
}

class _InvestmentCalculatorState extends State<InvestmentCalculator> with TickerProviderStateMixin {
  TabController? tabController;
  final GlobalKey<FormState> _form1Key = GlobalKey();

  late MediaQueryData mediaQuery;
  @override
  void initState() {
    // TODO: implement initState
    tabController = TabController(length: 3, vsync: this);
    Provider.of<InvestmentCalculatorVM>(context, listen: false).init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.of(context);
    return investCalculatorTool();
  }

  Widget investCalculatorTool() {
    return Consumer<InvestmentCalculatorVM>(
      builder: (context, value, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 0),
          child: Column(
            children: [
              investCalculator(),
              const SizedBox(
                height: 20,
              ),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    padding: const EdgeInsets.only(bottom: 20, top: 20),
                    width: mediaQuery.size.width,
                    decoration: ShapeDecoration(
                      color: setColor(light: lightCardColor, dark: darkCardColor),
                      shape: RoundedRectangleBorder(
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16), topRight: Radius.circular(16))),
                    ),
                    child: Form(
                      key: _form1Key,
                      child: Column(
                        children: [
                          if (value.getSelectedOption == InvestmentOption.knowInvestmentAmount)
                            const Visibility(
                              visible: false,
                              child: SizedBox(
                                height: 70,
                              ),
                            ),
                          const SizedBox(
                            height: 10,
                          ),
                          if (value.getSelectedOption == InvestmentOption.knowInvestmentAmount) ...[
                            /*if(value.getCurrentIndex==0)...[
                            MutualFundsTextField(
                                sliderKey: ValueKey("monthlyInvestmentSlider"),
                                key: ValueKey("monthlyInvestment"),
                                controller: value.getMonthlyInvestmentController,
                                width: 100,
                                keyboardType: TextInputType.number,
                                prefix: Text("₹",
                                  style: textTheme().headlineSmall?.copyWith(

                                    fontSize: 14.0.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                isShowPrefix: true,
                                onChange: (val){
                                  if(isNotEmptyCondition(val)){
                                    value.setMonthlyInvestmentController = val.toString().replaceAll(",", "");
                                    value.monthlyInvestmentController.selection = TextSelection.collapsed(offset: value.monthlyInvestmentController.text.length);
                                  }

                                },
                                max: 100000,
                                min: 500,
                                text: monthlyInvestment,
                                sliderValue: currentValue(value.getMonthlyInvestmentController.text,500),
                                onSlide: (val){
                                  value.setMonthlyInvestmentController = val.toString().replaceAll(".0", "");

                                }

                            ),
                          ]
                          else...[*/
                            MutualFundsTextField(
                                sliderKey: ValueKey("totalInvestmentSlider"),
                                key: ValueKey("totalInvestment"),
                                controller: value.getTotalInvestmentController,
                                keyboardType: TextInputType.number,
                                prefix: Text(
                                  "₹",
                                  style: textTheme().headlineSmall?.copyWith(
                                        fontSize: 14.0.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                isShowPrefix: true,
                                onChange: (val) {
                                  if (isNotEmptyCondition(val)) {
                                    final oldValue = value.getTotalInvestmentController.value.text;
                                    final oldSelection = value.getTotalInvestmentController.selection.baseOffset;

                                    final oldValueWithoutCommas = oldValue.replaceAll(",", "");

                                    final newValue = int.parse(val.replaceAll(RegExp(r'\D'), ''));

                                    final formattedNewValue = newValue.toString().replaceAllMapped(
                                      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                          (Match match) => '${match[1]},',
                                    );

                                    final diff = oldValueWithoutCommas.length - formattedNewValue.length;

                                    final newSelection = oldSelection - diff;

                                    value.getTotalInvestmentController.value = TextEditingValue(
                                      text: formattedNewValue,
                                      selection: TextSelection.collapsed(offset: newSelection.toInt()),
                                    );
                                  }
                                },
                                /*onChange: (val) {
                                  if (isNotEmptyCondition(val)) {
                                    value.setTotalInvestmentController = val.toString().replaceAll(",", "");
                                    value.totalInvestmentController.selection = TextSelection.collapsed(
                                      offset: value.totalInvestmentController.text.length,
                                    );
                                  }
                                },*/
                                max: 100000,
                                min: 500,
                                color: hintInfotextColorLight,
                                text: AppLocalizations.of(context)!.investment_amount,
                                sliderValue: currentValue(value.getTotalInvestmentController.text, 500),
                                onSlide: (val) {
                                  value.setTotalInvestmentController = val.toString().replaceAll(".0", "");
                                }),
                            // ],
                          ] else ...[
                            MutualFundsTextField(
                              sliderKey: ValueKey("targetInvestmentSlider"),
                              key: ValueKey("targetInvestment"),
                              controller: value.getTargetInvestmentController,
                              keyboardType: TextInputType.number,
                              prefix: Text(
                                "₹",
                                style: textTheme().headlineSmall?.copyWith(
                                      fontSize: 14.0.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              isShowPrefix: true,
                              onChange: (val) {
                                if (isNotEmptyCondition(val)) {
                                  value.setTargetInvestmentController = val.toString().replaceAll(",", "");
                                  value.targetInvestmentController.selection = TextSelection.collapsed(
                                      offset: value.targetInvestmentController.text.length);
                                }
                              },
                              max: 100000,
                              min: 500,
                              onSlide: (val) {
                                value.setTargetInvestmentController = val.toString().replaceAll(".0", "");
                              },
                              sliderValue: currentValue(value.getTargetInvestmentController.text, 500),
                              text: AppLocalizations.of(context)!.target_amount,
                              color: hintInfotextColorLight,
                            ),
                          ],
                          MutualFundsTextField(
                              sliderKey: ValueKey("timePeriodInvestmentSlider"),
                              key: ValueKey("timePeriodInvestment"),
                              controller: value.getTimePeriodInvestmentController,
                              width: 80,
                              keyboardType: TextInputType.number,
                              suffix: Text(
                                AppLocalizations.of(context)!.year,
                                style: textTheme().headlineSmall?.copyWith(
                                    color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                    fontSize: 14.0.sp,
                                    fontWeight: FontWeight.w500,
                                    height: 0),
                              ),
                              isShowSuffix: true,
                              max: 50,
                              min: 1,
                              onChange: (val) {
                                if (isNotEmptyCondition(val)) {
                                  value.setTimePeriodInvestmentController = val.toString();
                                }
                              },
                              color: hintInfotextColorLight,
                              text: AppLocalizations.of(context)!.time_period,
                              sliderValue: currentValue(value.getTimePeriodInvestmentController.text, 1),
                              onSlide: (val) {
                                value.setTimePeriodInvestmentController = val.toString().replaceAll(".0", "");
                              }),
                          MutualFundsTextField(
                            sliderKey: ValueKey("rateInvestmentSlider"),
                            key: ValueKey("rateInvestment"),
                            controller: value.getRateInvestmentController,
                            width: 65,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: false),
                            suffix: Text(
                              " %",
                              style: textTheme().headlineSmall?.copyWith(
                                  color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                  fontSize: 14.0.sp,
                                  fontWeight: FontWeight.w500,
                                  height: 0),
                            ),
                            isShowSuffix: true,
                            onChange: (val) {
                              if (isNotEmptyCondition(val)) {
                                value.setRateInvestmentController = val.toString();
                              }
                            },
                            min: 1,
                            max: 30,
                            isDecimal: true,
                            text: AppLocalizations.of(context)!.expected_return_rate_p_a,
                            color: hintInfotextColorLight,
                            onSlide: (val) {
                              value.setRateInvestmentController = val.toString().replaceAll(".0", "");
                            },
                            sliderValue: currentValue(value.getRateInvestmentController.text, 1),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Consumer<InvestmentCalculatorVM>(
                              builder: (context, value, child) => Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    value.riskLevel(double.tryParse(
                                        isNotEmptyCondition(value.getRateInvestmentController.text)
                                            ? value.getRateInvestmentController.text
                                            : "1")!,context),
                                    style: textTheme().bodyLarge?.copyWith(
                                        fontSize: 14.0.sp, fontWeight: FontWeight.normal, height: 0),
                                  )),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  if (value.getSelectedOption == InvestmentOption.knowInvestmentAmount)
                    Visibility(
                      visible: false,
                      child: Positioned(
                        top: -10,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.topCenter,
                          // crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            DefaultTabController(
                              length: 3,
                              child: SizedBox(
                                height: 60,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    bottomLeft: Radius.circular(20.0),
                                    bottomRight: Radius.circular(20.0),
                                  ),
                                  child: Material(
                                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                    child: tab.TabBar(
                                      controller: tabController,
                                      isScrollable: true,
                                      unselectedLabelColor:
                                          hintInfotextColorLight, // Set the unselected tab text color to black
                                      labelColor: buttonColor,
                                      indicatorSize: TabBarIndicatorSize.tab,
                                      indicator: UnderlineTabIndicator(
                                        borderSide: BorderSide(
                                            width: 2,
                                            color: setColor(
                                                light: lightPrimary,
                                                dark: darkPrimary)), // Customize the indicator
                                        insets: const EdgeInsets.symmetric(
                                            horizontal: 30), // Adjust the insets as needed
                                      ),
                                      tabs: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 15),
                                          child: commonText(
                                              AppLocalizations.of(context)!.monthly_SIP,
                                              value.getCurrentIndex == 0 ? true : false),
                                        ),
                                        Container(
                                          width: 5,
                                          height: 5,
                                          decoration:
                                              BoxDecoration(color: disabledCheck, shape: BoxShape.circle),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 15),
                                          child:
                                              commonText(
                                                  AppLocalizations.of(context)!.lumpsum,
                                                  value.getCurrentIndex == 2 ? true : false),
                                        )
                                      ],
                                      onTap: (position) {
                                        value.setCurrentIndex = position;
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
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: setColor(light: lightCardColor, dark: darkCardColor),
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      width: mediaQuery.size.width - 30,
                      decoration: BoxDecoration(
                        color: setColor(light: lightFillBackground, dark: darkFillBackground),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            if (value.getSelectedOption == InvestmentOption.knowTargetAmount)
                              const Visibility(
                                visible: false,
                                child: SizedBox(
                                  height: 50,
                                ),
                              ),
                            if (value.getSelectedOption == InvestmentOption.knowInvestmentAmount) ...[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)!.invested_amount,
                                        style: textTheme().titleLarge?.copyWith(
                                              fontSize: 14.0.sp,
                                              fontWeight: FontWeight.w500,
                                              height: 0,
                                              color: setColor(
                                                  light: lightBodyTextColor, dark: darkBodyTextColor),
                                            ),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        "₹${value.investedAmount(value.getCurrentIndex, value.getSelectedOption)}",
                                        style: textTheme().titleLarge?.copyWith(
                                            fontSize: 14.0.sp, fontWeight: FontWeight.w800, height: 0),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                          AppLocalizations.of(context)!.total_value,
                                          style: textTheme().titleLarge?.copyWith(
                                                fontSize: 14.0.sp,
                                                fontWeight: FontWeight.w500,
                                                height: 0,
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor),
                                              )),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Consumer<InvestmentCalculatorVM>(
                                        builder: (context, value, child) {
                                          return Text(
                                            "₹${value.calculateFormula(value.getCurrentIndex, value.getSelectedOption)}",
                                            style: textTheme().titleLarge?.copyWith(
                                                fontSize: 14.0.sp, fontWeight: FontWeight.w800, height: 0),
                                          );
                                        },
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ] else ...[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(value.getCurrentIndex == 0 ? AppLocalizations.of(context)!.invest_monthly : AppLocalizations.of(context)!.invest_today,
                                          style: textTheme().titleLarge?.copyWith(
                                                fontSize: 14.0.sp,
                                                fontWeight: FontWeight.w500,
                                                height: 0,
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor),
                                              )),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        "₹${value.investedAmount(value.getCurrentIndex, value.getSelectedOption)}",
                                        style: textTheme().titleLarge?.copyWith(
                                            fontSize: 14.0.sp, fontWeight: FontWeight.w800, height: 0),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                          AppLocalizations.of(context)!.total_value,
                                          style: textTheme().titleLarge?.copyWith(
                                                fontSize: 14.0.sp,
                                                fontWeight: FontWeight.w500,
                                                height: 0,
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor),
                                              )),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Consumer<InvestmentCalculatorVM>(
                                        builder: (context, value, child) {
                                          return Text(
                                            "₹${value.calculateFormula(value.getCurrentIndex, value.getSelectedOption)}",
                                            style: textTheme().titleLarge?.copyWith(
                                                fontSize: 14.0.sp, fontWeight: FontWeight.w800, height: 0),
                                          );
                                        },
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        AppLocalizations.of(context)!.estimated_returns,
                                        style: textTheme().titleLarge?.copyWith(
                                              fontSize: 14.0.sp,
                                              fontWeight: FontWeight.w500,
                                              height: 0,
                                              color: setColor(
                                                  light: lightBodyTextColor, dark: darkBodyTextColor),
                                            )),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      "₹${value.estimatedReturnsAmount(value.getCurrentIndex, value.getSelectedOption)}",
                                      style: textTheme().titleLarge?.copyWith(
                                          fontSize: 14.0.sp, fontWeight: FontWeight.w800, height: 0),
                                    ),
                                  ],
                                ),
                                InkWell(
                                  key: ValueKey("mf_ic_search"),
                                  onTap: () {
                                    value.viewFund(value.riskLevel(double.tryParse(
                                        isNotEmptyCondition(value.getRateInvestmentController.text)
                                            ? value.getRateInvestmentController.text
                                            : "1")!,context));
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(left: 30, right: 30, top: 8, bottom: 8),
                                    clipBehavior: Clip.antiAlias,
                                    decoration: ShapeDecoration(
                                      color: setColor(light: lightPrimary, dark: darkPrimary),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: Text(
                                      AppLocalizations.of(context)!.view_funds,
                                      style: textTheme().bodyLarge?.copyWith(
                                            color: setColor(
                                                light: lightFillBackground, dark: darkFillCTA),
                                            fontSize: 12.0.sp,
                                            fontWeight: FontWeight.normal,
                                            fontStyle: FontStyle.normal,
                                            letterSpacing: 0,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (value.getSelectedOption == InvestmentOption.knowTargetAmount)
                    Visibility(
                      visible: false,
                      child: Positioned(
                        top: -10,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.topCenter,
                          // crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            DefaultTabController(
                              length: 3,
                              child: Container(
                                height: 60,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(20.0),
                                    bottomRight: Radius.circular(20.0),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    bottomLeft: Radius.circular(20.0),
                                    bottomRight: Radius.circular(20.0),
                                  ),
                                  child: Material(
                                    color: setColor(light: lightCardColor, dark: darkCardColor),
                                    child: tab.TabBar(
                                      controller: tabController,
                                      isScrollable: true,
                                      unselectedLabelColor:
                                          hintInfotextColorLight, // Set the unselected tab text color to black
                                      labelColor: buttonColor,
                                      indicatorSize: TabBarIndicatorSize.tab,
                                      indicator: UnderlineTabIndicator(
                                        borderSide: BorderSide(
                                            width: 2, color: buttonColor), // Customize the indicator
                                        insets: const EdgeInsets.symmetric(
                                            horizontal: 30), // Adjust the insets as needed
                                      ),
                                      tabs: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 15),
                                          child: commonText(
                                              AppLocalizations.of(context)!.monthly_SIP,
                                              value.getCurrentIndex == 0 ? true : false),
                                        ),
                                        Container(
                                          width: 5,
                                          height: 5,
                                          decoration:
                                              BoxDecoration(color: disabledCheck, shape: BoxShape.circle),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 15),
                                          child:
                                              commonText(
                                                  AppLocalizations.of(context)!.lumpsum,
                                                  value.getCurrentIndex == 2 ? true : false),
                                        )
                                      ],
                                      onTap: (position) {
                                        value.setCurrentIndex = position;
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
            ],
          ),
        );
      },
    );
  }

  Widget investCalculator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.my_investment_calculator,
          style:
              textTheme().headlineSmall?.copyWith(fontSize: 16.0.sp, fontWeight: FontWeight.w800, height: 0),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          AppLocalizations.of(context)!.my_investment_calculator_sub_title,
          style: textTheme().bodyLarge?.copyWith(
              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
              fontSize: 14.0.sp,
              fontWeight: FontWeight.normal,
              height: 0),
        ),
        const SizedBox(
          height: 8,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer<InvestmentCalculatorVM>(
              builder: (context, value, child) => CommonRadioWidget(
                key: ValueKey("knowInvestmentAmount"),
                title: AppLocalizations.of(context)!.i_know_investment_amount,
                value: InvestmentOption.knowInvestmentAmount,
                currentValue: value.getSelectedOption,
                onTap: (val) {
                  value.setSelectionOption = val;
                },
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Consumer<InvestmentCalculatorVM>(
              builder: (context, value, child) => CommonRadioWidget(
                key: ValueKey("knowTargetAmount"),
                title: AppLocalizations.of(context)!.i_know_target_amount,
                value: InvestmentOption.knowTargetAmount,
                currentValue: value.getSelectedOption,
                onTap: (val) {
                  value.setSelectionOption = val;
                },
              ),
            )
          ],
        )
      ],
    );
  }
}

double currentValue(String value, double min) {
  if (isNotEmptyCondition(value)) {
    final result = value.replaceAll(",", "");
    if (double.tryParse(result)! < min) {
      return min;
    } else {
      return double.tryParse(result)!;
    }
  } else {
    return min;
  }
}
