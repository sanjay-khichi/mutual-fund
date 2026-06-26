import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/camera_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';

class CaptureSelfieView extends StatelessWidget {
  const CaptureSelfieView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        backAlert(context);
      },
      child: Scaffold(
        body: Scaffold(
          appBar: AppBar(
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
                child: InkWell(
                  key: ValueKey("back_key"),
                  onTap: () {
                    Navigator.maybePop(NavigationService.navigatorKey.currentState!.context);
                  },
                  child: Image.asset(
                    height: 24,
                    width: 24,
                    Assets.packages_mf_flutter_icons_mutual_funds_back_button_png,
                    color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                  ),
                ),
              )),
          body: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.take_selfie,
                  style: textTheme().displaySmall?.copyWith(
                    fontSize: 28,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w800,
                    fontFeatures: [
                      FontFeature.disable('clig'),
                      FontFeature.disable('liga'),
                    ],
                  ),
                ),
                Text(
                    AppLocalizations.of(context)!.upload_picture,
                  style: textTheme().bodyMedium?.copyWith(
                      fontSize: 14,
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.w400,
                      fontFeatures: [
                        FontFeature.disable('clig'),
                        FontFeature.disable('liga'),
                      ],
                      color: setColor(light: lightBodyTextColor, dark: darkFillCTA)),
                ),
                const SizedBox(
                  height: 32,
                ),
                Center(
                  child: InkWell(
                    key: ValueKey("camera_view"),
                    onTap: () {
                      CustomNavigation.push(CameraView());
                      MixPanel.mixpanelTrack('submit doc', true, 'Capture selfie view', extraData: {
                        "click_on": "click a selfie"
                      });
                    },
                    child: DottedBorder(
                      color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                      dashPattern: const [10],
                      padding: const EdgeInsets.all(25),
                      child: SizedBox(
                        width: MediaQuery.sizeOf(context).width,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 25, top: 25),
                          child: Column(
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Image.asset(
                                    Assets.packages_mf_flutter_icons_ckyc_selfie_png,
                                  ),
                                  Positioned(
                                    bottom: -10,
                                    right: -25,
                                    child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: setColor(
                                                light: lightFillBackground, dark: darkFillBackground)),
                                        child: SvgPicture.asset(
                                            Assets.packages_mf_flutter_icons_activate_mf_upload_svg)),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                AppLocalizations.of(context)!.click_selfie,
                                style: textTheme().bodySmall?.copyWith(
                                  fontSize: 14,
                                  fontStyle: FontStyle.normal,
                                  fontWeight: FontWeight.w500,
                                  fontFeatures: [
                                    FontFeature.disable('clig'),
                                    FontFeature.disable('liga'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: IntrinsicHeight(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 15),
              decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                  color: setColor(light: lightFillBackground, dark: darkFillBackground)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  //const SizedBox(height: 16,),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                            color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                            shape: BoxShape.circle),
                        child: Icon(
                          Icons.check_rounded,
                          size: 15,
                          color: setColor(light: lightFillBackground, dark: darkFillBackground),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Text(
                            AppLocalizations.of(context)!.selfie_screen_desc,
                        style: textTheme().bodyLarge?.copyWith(
                          fontSize: 12.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          fontFeatures: [
                            FontFeature.disable('clig'),
                            FontFeature.disable('liga'),
                          ],
                        ),
                      )),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: tradeButton(
                        onPressed: () {
                          CustomNavigation.push(CameraView());
                        },
                        title: AppLocalizations.of(context)!.proceed,
                        borderColor: setColor(light: lightPrimary, dark: darkPrimary),
                        buttonColor: setColor(light: lightPrimary, dark: darkPrimary),
                        textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                        padding: const EdgeInsets.all(15)),
                  ),
                ],
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        ),
      ),
    );
  }
}

void backAlert(BuildContext context) {
  commonMutualFundsBottomSheet(
      showTitle: false,
      context,
      bgColor: setColor(light: lightFillBackground, dark: darkFillBackground),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 24, right: 24, bottom: 16),
        child: Column(
          children: [
            Image.asset(
              Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,
              height: 80,
              width: 80,
            ),
            SizedBox(
              height: 24,
            ),
            Text(
              AppLocalizations.of(context)!.almost_there,
              style: textTheme().displayLarge?.copyWith(
                fontSize: 21,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w800,
                fontFeatures: [
                  FontFeature.disable('clig'),
                  FontFeature.disable('liga'),
                ],
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Text(
              AppLocalizations.of(context)!.almost_there_sub_title,
              style: textTheme().bodyMedium?.copyWith(
                fontSize: 14,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w400,
                fontFeatures: [
                  FontFeature.disable('clig'),
                  FontFeature.disable('liga'),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 24,
            ),
            InkWell(
              key: ValueKey("close_btn"),
              onTap: () {
                CustomNavigation.pop();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: setColor(light: lightPrimary, dark: darkPrimary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.complete_now,
                  style: textTheme().titleMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 0,
                      color: setColor(light: lightFillBackground, dark: darkFillCTA)),
                )),
              ),
            ),
            SizedBox(
              height: 24,
            ),
            InkWell(
              key: ValueKey("do_later"),
              onTap: () {
                CustomNavigation.pop();
                CustomNavigation.pop();
              },
              child: Text(
                AppLocalizations.of(context)!.do_it_later,
                style: textTheme().bodySmall?.copyWith(
                  color: setColor(light: lightPrimary, dark: darkPrimary),
                  fontSize: 14,
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w500,
                  fontFeatures: [
                    FontFeature.disable('clig'),
                    FontFeature.disable('liga'),
                  ],
                ),
              ),
            )
          ],
        ),
      ));
}
