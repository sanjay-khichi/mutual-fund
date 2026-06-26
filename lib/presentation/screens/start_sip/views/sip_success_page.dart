import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_redirect_params.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/redirect_data_global.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

class SuccessfullyCompletedPageSip extends StatefulWidget {
  final String isFrom; //if from onetime & nominee added
  const SuccessfullyCompletedPageSip(this.isFrom, {super.key});
  @override
  State<SuccessfullyCompletedPageSip> createState() => _SuccessfullyCompletedPageSipState();
}

class _SuccessfullyCompletedPageSipState extends State<SuccessfullyCompletedPageSip> {
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
// CustomNavigation.push(NavigationScreen(navigate: {"navigate": 0}));
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: height * 0.06,
              ),
              Lottie.asset(Assets.packages_mf_flutter_icons_coin_success_json, height: 182.0, width: 179.59),
              Text(
                'SIP created successfully',
                textAlign: TextAlign.center,
                style: textTheme().titleLarge?.copyWith(fontSize: 28, letterSpacing: 0, height: 1.4),
              ),
              const SizedBox(height: 15),
              Text(
                'It will take up to 4-5 business days to get completed',
                textAlign: TextAlign.center,
                style: textTheme().bodyLarge?.copyWith(
                      height: 1.4,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                width: width * 0.9,
                padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
                decoration: ShapeDecoration(
                  color: pureWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  shadows: [
                    BoxShadow(
                      color: containerShadow,
                      blurRadius: 16,
                      offset: const Offset(0, 0),
                      spreadRadius: 0,
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    rowWidgetforMain(
                      orderNo,
                      '210892230064',
                      height,
                      width,
                    ),
                    SizedBox(
                      height: height * 0.015,
                    ),
                    rowWidgetforMain(
                      'Fund Name',
                      'Quant Small Cap Fund Direct Plan Growth',
                      height,
                      width,
                    ),
                    SizedBox(
                      height: height * 0.015,
                    ),
                    rowWidgetforMain(
                      '1st instalment date',
                      "5 July, 2023",
                      height,
                      width,
                    ),
                    SizedBox(
                      height: height * 0.015,
                    ),
                    rowWidgetforMain(
                      'Frequency',
                      'Monthly',
                      height,
                      width,
                    ),
                    SizedBox(
                      height: height * 0.015,
                    ),
                    rowWidgetforMain(
                      amount,
                      '₹5,000',
                      height,
                      width,
                    ),
                    SizedBox(
                      height: height * 0.005,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              InkWell(
                onTap: () {
                  RedirectOneTimeParam storedData = RedirectOneTimeData().data;
                  CustomNavigation.push(OneTimeInvestmentPage(
                    data: storedData.data!,
                    name: storedData.name!,
                    appreciateId: storedData.appreciateId!,
                    risk: storedData.risk!,
                    category: storedData.category!,
                    type: storedData.type!,
                    mfId: storedData.mfId!,
                    index: storedData.index ?? 2,
                  ));
//commonKycBack(key: ValueKey("back_key"),isLastScreen: true);
                },
                child: Container(
                  height: 43,
                  decoration: BoxDecoration(
                      color: setColor(light: lightTitleColor, dark: darkTitleColor),
                      borderRadius: BorderRadius.circular(16)),
                  width: MediaQuery.sizeOf(context).width,
                  child: Center(
                    child: Text(
                      'go to portfolio',
                      style: textTheme().titleMedium?.copyWith(
                          color: setColor(light: lightFillBackground, dark: darkFillBackground),
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  RedirectOneTimeParam storedData = RedirectOneTimeData().data;
                  CustomNavigation.push(OneTimeInvestmentPage(
                    data: storedData.data!,
                    name: storedData.name!,
                    appreciateId: storedData.appreciateId!,
                    risk: storedData.risk!,
                    category: storedData.category!,
                    type: storedData.type!,
                    mfId: storedData.mfId!,
                    index: storedData.index ?? 0,
                  ));
//commonKycBack(key: ValueKey("back_key"),isLastScreen: true);
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Center(
                      child: Text(
                    'make one time investment',
                    style: textTheme().titleMedium?.copyWith(
                        color: setColor(light: lightPrimary, dark: darkPrimary), fontWeight: FontWeight.w500),
                  )),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget rowWidgetforMain(
    String title,
    String subtitle,
    double h,
    double w,
  ) {
    return Column(
      children: [
        Row(
          children: [
            MyText(
              title: title,
              color: purplyblue,
              fontWeight: FontWeight.w400,
              size: 14,
            ),
            const Spacer(),
            SizedBox(
              width: w * 0.4,
              child: Align(
                alignment: Alignment.centerRight,
                child: MyText(
                  title: subtitle,
                  color: purplyblue,
                  fontWeight: FontWeight.w800,
                  textAlign: TextAlign.right,
                  size: 14,
                  maxLine: 2,
                ),
              ),
            ),
          ],
        ),
        if (!title.contains('Amount')) ...[
          SizedBox(
            height: h * 0.01,
          ),
          Divider(
              thickness: 1, color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor))
        ]
      ],
    );
  }
}
