import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';

class KycSubmittedPage extends StatefulWidget {
  const KycSubmittedPage({super.key});

  @override
  State<KycSubmittedPage> createState() => _KycSubmittedPageState();
}

class _KycSubmittedPageState extends State<KycSubmittedPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           // SizedBox(height: 100.sp),
            Lottie.asset(Assets.packages_mf_flutter_icons_coin_success_json,
                height: 182.0.sp, width: 179.59.sp),
            SizedBox(height: 40.sp),
            Padding(
              padding:  EdgeInsets.only(left: 54.sp, right: 54.sp),
              child: Text(AppLocalizations.of(context)!.kyc_submitted,
                  textAlign: TextAlign.center,
                  style: textTheme().headlineMedium?.copyWith(
                      fontSize: 28.sp,
                      height: 0,
                      fontWeight: FontWeight.w800)),
            ),
             SizedBox(
              height: 12.sp,
            ),
            Padding(
              padding:  EdgeInsets.only(left: 30.sp, right: 30.sp),
              child: Text(
                textAlign: TextAlign.center,
                AppLocalizations.of(context)!.kyc_submitted_sub_title ,
                style: textTheme()
                    .bodySmall
                    ?.copyWith(
                   fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    height: 0,
                    color: setColor(
                    light: lightBodyTextColor, dark: darkBodyTextColor)),
              ),
            ),

          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: InkWell(
                key: ValueKey("back_key"),
                onTap: () {
                  commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                  MixPanel.mixpanelTrack('Done', true, 'KYC submitted page', extraData: {'action': 'kyc submitted'});
                },
                child: Container(
                  padding:  EdgeInsets.symmetric(vertical: 12.sp),
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                    color: setColor(light: lightPrimary, dark: darkPrimary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.sp),
                    ),
                  ),
                  child: Center(
                      child: Text(
                        AppLocalizations.of(context)!.done,
                    style: textTheme().titleMedium?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        height: 0,
                        color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                  )),
                ),
              ),
            ),
             SizedBox(
              height: 32.sp,
            ),
          ],
        ),
      ),
    );
  }
}
