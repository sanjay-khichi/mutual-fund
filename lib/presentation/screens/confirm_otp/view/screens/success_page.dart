import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/redirect_data_global.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

import '../../../../../mixpanel.dart';

class SuccessfullyCompletedPage extends StatefulWidget {
  final String title;
  final String description;
  final String isFrom; //if from onetime & nominee added
  const SuccessfullyCompletedPage(this.title, this.description, this.isFrom, {super.key});

  @override
  State<SuccessfullyCompletedPage> createState() => _SuccessfullyCompletedPageState();
}

class _SuccessfullyCompletedPageState extends State<SuccessfullyCompletedPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 190.sp,
              ),
              Lottie.asset(Assets.packages_mf_flutter_icons_coin_success_json,
                  height: 182.0.sp, width: 179.sp),
              SizedBox(
                height: 40.sp,
              ),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: textTheme().titleLarge?.copyWith(
                      fontSize: 28.sp,
                      letterSpacing: 0,
                      height: 1.4,
                    ),
              ),
              SizedBox(
                height: 15.sp,
              ),
              Text(
                widget.description,
                textAlign: TextAlign.center,
                style: textTheme().bodyLarge?.copyWith(
                      fontSize: 14.sp,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    ),
              ),
              SizedBox(
                height: 110.sp,
              ),
              InkWell(
                key: const ValueKey('done'),
                onTap: () {
                  print(widget.isFrom);
                  if (widget.isFrom == "oneTimeNominee") {
                    CustomNavigation.pushAndRemoveUntil(OneTimeInvestmentPage(
                      data: RedirectOneTimeData().data.data!,
                      appreciateId: RedirectOneTimeData().data.appreciateId!,
                      name: RedirectOneTimeData().data.name!,
                      risk: RedirectOneTimeData().data.risk!,
                      type: RedirectOneTimeData().data.type!,
                      category: RedirectOneTimeData().data.category!,
                      mfId: RedirectOneTimeData().data.mfId ?? "",
                      isFromSuccess: true,
                      index: 0,
                    ));
                  } else {
                    commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                  }
                  MixPanel.mixpanelTrack('Done', true, 'success page',
                      extraData: {'action': 'goto one time investment page', 'from': "one time nominee"});
                },
                child: Container(
                  height: 43,
                  decoration: BoxDecoration(
                      color: setColor(light: lightTitleColor, dark: darkTitleColor),
                      borderRadius: BorderRadius.circular(16)),
                  width: MediaQuery.sizeOf(context).width,
                  child: Center(
                    child: Text(
                      doneSmall,
                      style: textTheme().titleMedium?.copyWith(
                            color: setColor(light: lightFillBackground, dark: darkFillBackground),
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
