import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_graph_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_vm.dart';
import 'package:provider/provider.dart';

class FundDetailLineGraph extends StatefulWidget {
  final FundDetailGraphResponse? fundDetailGraphResponse;
  final void Function(String period, String periodVal) callBackFunction;
  final bool isLoading;

  const FundDetailLineGraph(this.fundDetailGraphResponse,
      {super.key, required this.callBackFunction, required this.isLoading});

  @override
  State<StatefulWidget> createState() => FundDetailLineGraphState();
}

class FundDetailLineGraphState extends State<FundDetailLineGraph> {
  bool isTouchActive = false;

  List<LineChartBarData> get lineBarsData1 => [
        LineChartBarData(
            spots: [
              for (int i = 0; i < (widget.fundDetailGraphResponse!.data?.graphData?.length ?? 0); i++)
                FlSpot(i.toDouble(), widget.fundDetailGraphResponse?.data?.graphData![i].navrs?.value ?? 0)
            ],
            isCurved: true,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(colors: [
                  setColor(light: lightPrimary.withOpacity(0.3), dark: darkPrimary.withOpacity(0.3)),
                  setColor(light: lightPrimary.withOpacity(0), dark: darkPrimary.withOpacity(0))
                ], stops: const [
                  0.35,
                  1
                ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
            //dashArray: [3, 6],
            color: setColor(light: lightPrimary, dark: darkPrimary),
            barWidth: 1),
        //   lineChartBarData1_2
      ];

  double? getMaxY(FundDetailVM value) {
    if (widget.fundDetailGraphResponse != null &&
        widget.fundDetailGraphResponse!.data != null &&
        widget.fundDetailGraphResponse!.data!.graphData!.isNotEmpty) {
      double maxValue = (widget.fundDetailGraphResponse!.data!.graphData!
          .map((item) => item.navrs?.value)
          .cast<double>()
          .reduce((value, element) => value > element ? value : element));
      int selectedIndex = value.timeLineData.indexWhere((element) => element['isEnabled'] == true);
      String title = value.timeLineData[selectedIndex]['title'];
      if (title == '1 W') {
        return maxValue + 2;
      } else if (title == '1 M') {
        return maxValue + 5;
      } else if (title == '3 M') {
        return maxValue + 10;
      } else if (title == '1 Y') {
        return maxValue + 20;
      } else if (title == '5 Y') {
        return maxValue + 50;
      } else if (title == 'ALL') {
        return maxValue + 100;
      } else {
        return 0;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FundDetailVM>(
      builder: (context, value, child) => Column(
        children: [
          AspectRatio(
            aspectRatio: 1.7,
            child: value.isLoading
                ? const CupertinoActivityIndicator()
                : LineChart(
                    LineChartData(
                        lineTouchData: LineTouchData(
                            touchTooltipData: LineTouchTooltipData(
                              tooltipBgColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                              tooltipRoundedRadius: 8,
                              tooltipMargin: 40,
                              tooltipBorder: BorderSide(
                                  width: 1,
                                  color: setColor(
                                      light: lightFillIndigoBackground, dark: darkFillIndigoBackground)),
                              fitInsideHorizontally: true,
                              fitInsideVertically: true,
                              maxContentWidth: MediaQuery.of(context).size.width * 0.7,
                              getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                                return [
                                  for (int i = 0; i < touchedBarSpots.length; i++)
                                    LineTooltipItem(
                                        '',
                                        //   'This fund NAV : ₹${touchedBarSpots[i].y}\n${DateFormat('dd MMM yyyy').format(DateTime.parse(widget.fundDetailGraphResponse?.data!.graphData![touchedBarSpots[i].x.toInt()].navdate?.value ?? ""))}',
                                        //  'Benchmark: ${value.fundDetailGraphResponse.data?.benchmarkName?.value ?? ''}\nThis fund NAV : ₹${touchedBarSpots[i].y}\n${DateFormat('dd MMM yyyy').format(DateTime.parse(widget.fundDetailGraphResponse?.data!.graphData![touchedBarSpots[i].x.toInt()].navdate?.value ?? ""))}',
                                        textTheme().bodyMedium!.copyWith(
                                            color: Colors.black,
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w700),
                                        children: [
                                          TextSpan(
                                              text:
                                                  'Benchmark: ${widget.fundDetailGraphResponse?.data!.benchmarkName?.value ?? ''}\n',
                                              style: textTheme().bodySmall!.copyWith(
                                                  color: setColor(light: lightPrimary, dark: darkPrimary),
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.w700)),
                                          TextSpan(
                                              text: 'This fund NAV : ₹${touchedBarSpots[i].y}\n',
                                              style: textTheme().bodyLarge!.copyWith(
                                                  color: setColor(
                                                      light: lightFillSuccessBackground,
                                                      dark: darkFillSuccessBackground),
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.w700)),
                                          TextSpan(
                                              text: DateFormat('dd MMM yyyy').format(DateTime.parse(widget
                                                      .fundDetailGraphResponse
                                                      ?.data!
                                                      .graphData![touchedBarSpots[i].x.toInt()]
                                                      .navdate
                                                      ?.value ??
                                                  "")),
                                              style: textTheme().bodyMedium!.copyWith(
                                                  color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.w400)),
                                        ]),
                                ];
                              },
                            ),
                            getTouchedSpotIndicator: (LineChartBarData barData, List<int> spotIndexes) {
                              if (!isTouchActive) {
                                return const []; // Empty list when touch is not active
                              }
                              return spotIndexes.map((spotIndex) {
                                final spot = barData.spots[spotIndex];
                                if (spot.x == 0 || spot.x == 6) {
                                  return null;
                                }
                                return TouchedSpotIndicatorData(
                                  FlLine(color: disabledCheck, strokeWidth: 1),
                                  FlDotData(
                                    getDotPainter: (spot, percent, barData, index) {
                                      return FlDotCirclePainter(
                                          radius: 4,
                                          color: Colors.white,
                                          strokeWidth: 2,
                                          strokeColor: setColor(
                                              light: lightFillSuccessBackground,
                                              dark: darkFillSuccessBackground));
                                      // if (index.isEven) {
                                      //   return FlDotCirclePainter(
                                      //       radius: 4,
                                      //       color: Colors.white,
                                      //       strokeWidth: 2,
                                      //       strokeColor: setColor(
                                      //           light: lightFillSuccessBackground,
                                      //           dark: darkFillSuccessBackground));
                                      // } else {
                                      //   return FlDotSquarePainter(
                                      //       size: 4,
                                      //       color: Colors.white,
                                      //       strokeWidth: 2,
                                      //       strokeColor: setColor(
                                      //           light: lightFillSuccessBackground,
                                      //           dark: darkFillSuccessBackground));
                                      // }
                                    },
                                  ),
                                );
                              }).toList();
                            },
                            handleBuiltInTouches: true,
                            touchCallback: (FlTouchEvent p0, LineTouchResponse? p1) {
                              p1?.lineBarSpots?.forEach((element) {
                                if (element.x == 0 || element.x == 6) {
                                  isTouchActive = false;
                                } else {
                                  isTouchActive = true;
                                }
                              });
                              setState(() {});
                            }),
                        gridData:
                            const FlGridData(show: true, drawVerticalLine: false, drawHorizontalLine: false),
                        titlesData: const FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(
                            show: false, border: Border(bottom: BorderSide(color: disabledCheck, width: 1))),
                        maxY: getMaxY(value),
                        lineBarsData: lineBarsData1),
                    duration: const Duration(milliseconds: 250),
                  ),
          ),
          Container(
            height: 40,
            margin: const EdgeInsets.only(top: 15, bottom: 15),
            child: SingleChildScrollView(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: value.timeLineData.asMap().entries.map((entry) {
                  int index = entry.key;
                  bool isEnabled = entry.value['isEnabled'];
                  String title = entry.value['title'];
                  return InkWell(
                      key: ValueKey('${entry.value['title']}'),
                      onTap: () {
                        widget.callBackFunction(entry.value['period'], entry.value['periodValue']);
                        value.updateTimeLine(index);
                      },
                      child: timeLineWidget(title, isEnabled));
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  Container timeLineWidget(String title, bool isEnabled) {
    return Container(
      key: ValueKey('interval_button_$title'), // Use ValueKey for unique identification
      decoration: BoxDecoration(
        color: isEnabled
            ? setColor(light: lightPrimary, dark: darkPrimary)
            : setColor(light: lightBorderMuteBackground, dark: darkBorderMuteBackground),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
        child: Text(title,
            style: textTheme().bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: isEnabled
                    ? setColor(light: lightFillBackground, dark: darkFillBackground)
                    : setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                fontSize: 10.sp)),
      ),
    );
  }
}

class AppColors {
  static const Color primary = contentColorCyan;
  static const Color menuBackground = Color(0xFF090912);
  static const Color itemsBackground = Color(0xFF1B2339);
  static const Color pageBackground = Color(0xFF282E45);
  static const Color mainTextColor1 = Colors.white;
  static const Color mainTextColor2 = Colors.white70;
  static const Color mainTextColor3 = Colors.white38;
  static const Color mainGridLineColor = Colors.white10;
  static const Color borderColor = Colors.white54;
  static const Color gridLinesColor = Color(0x11FFFFFF);

  static const Color contentColorBlack = Colors.black;
  static const Color contentColorWhite = Colors.white;
  static const Color contentColorBlue = Color(0xFF2196F3);
  static const Color contentColorYellow = Color(0xFFFFC300);
  static const Color contentColorOrange = Color(0xFFFF683B);
  static const Color contentColorGreen = Color(0xFF3BFF49);
  static const Color contentColorPurple = Color(0xFF6E1BFF);
  static const Color contentColorPink = Color(0xFFFF3AF2);
  static const Color contentColorRed = Color(0xFFE80054);
  static const Color contentColorCyan = Color(0xFF50E4FF);
}
