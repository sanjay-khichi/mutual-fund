import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/activate_mf_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:provider/provider.dart';
import 'package:flutter/gestures.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';

class KycCheckView extends StatefulWidget {
  const KycCheckView({super.key});

  @override
  State<KycCheckView> createState() => _KycCheckViewState();
}

class _KycCheckViewState extends State<KycCheckView> {
  var activeMfVM =
      Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);

  @override
  Widget build(BuildContext context) {
    return Consumer<ActiveMfVm>(
      builder: (context, value, child) {
        return CommonResponse(
          responseData: value.getMFFlag,
          child: Column(
            children: [
              if (value.getMFFlag.data != null) ...[

                if (value.kycStatus() == CheckKycProgress.showBanner) ...[
                  const SizedBox(height: 16),
                  activateMF(
                    title: AppLocalizations.of(context)?.activate_mutual_funds,
                    subtitle: AppLocalizations.of(context)?.complete_setup_and_start_investing,
                    status: "",
                  )
                ] else if (value.kycStatus() == CheckKycProgress.accountCreationInProgress) ...[
                  const SizedBox(height: 16),
                  accountCreationInProgress(
                      title: AppLocalizations.of(context)?.mutual_funds_setup_in_progress,
                      subtitle: AppLocalizations.of(context)?.complete_setup_and_start_investing)
                ] else if (value.kycStatus() == CheckKycProgress.actionMapping) ...[
                  const SizedBox(height: 16),
                  actionReasonMapping()
                ] else if (value.kycStatus() == CheckKycProgress.addNominee) ...[
                  const SizedBox(height: 16),
                  nomineeMF(
                      title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.add_nominee,
                      subtitle: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
                          ?.add_nominee_sub_title,
                      status: "")
                ]
              ]
            ],
          ),
        );
      },
    );
  }

  // Activate MF
  Widget activateMF({required title, required subtitle, required status}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        key: ValueKey("activate_mf"),
        onTap: () {
          if (status == "") {
            activeMfVM.fetchActivationStatus();
          } else {
            activateMFStatusBottomSheet(status);
          }
          MixPanel.mixpanelTrack('Activate mf', true, 'Kyc check view');
        },
        child: commonBanner(
          title: title,
          subtitle: subtitle,
        ),
      ),
    );
  }

  Widget nomineeMF({required title, required subtitle, required status}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        key: const ValueKey('add_nominee_banner'),
        onTap: () {
         print("===========add_nominee_banner=====");
          Provider.of<NomineeListVM>(context, listen: false).currentFlowSet = OTPPageEnum.onBoard;
          MfMethodChannel().nomineeNativeNavigation(true);
          MixPanel.mixpanelTrack('Add Nominee', true, 'Mutual Fund home screen');
        },
        child: commonBanner(title: title, subtitle: subtitle),
      ),
    );
  }

// Activate MF
  Widget continueKyc({required List<FpKycFlags>? status, required title, required subtitle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        onTap: () {
          if (activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags!
                  .where((element) => element.status == "false")
                  .first
                  .component ==
              "photo_upload") {
            MfMethodChannel().selfieNativeNavigation();
          } else if (activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags!
                  .where((element) => element.status == "false")
                  .first
                  .component ==
              "signature_upload") {
            MfMethodChannel().signatureNativeNavigation();
          } else if (activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags!
                  .where((element) => element.status == "false" && element.component != "pan_upload")
                  .first
                  .component ==
              "digilocker_poa") {
            Provider.of<UploadDocumentVM>(NavigationService.navigatorKey.currentState!.context, listen: false)
                .digiLockerRoute(true);
          } else if (activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags!
                  .where((element) => element.status == "false" && element.component != "pan_upload")
                  .first
                  .component ==
              "esign") {
            Provider.of<UploadDocumentVM>(NavigationService.navigatorKey.currentState!.context, listen: false)
                .eSignRoute(
                    kycRequestId: activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.fpKycRequestId!,
                    isFirstScreen: true);
          }
          // kycCheckVM.fetchKycCheck();
        },
        child: commonBanner(title: title, subtitle: subtitle, isError: false),
      ),
    );
  }

// EOJ
  Widget eoj({required String title, required String subtitle, required String status}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        onTap: () {
          kycStatusBottomSheet(status);
        },
        child: commonBanner(title: title, subtitle: subtitle, isError: true),
      ),
    );
  }

  // Activate MF
  Widget actionReasonMapping() {
    MfComponentFlags mfComponentFlags = activeMfVM.getMFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "kyc_check")
        .first;
    if (mfComponentFlags.reason == "underprocess") {
      return kycInProgress(
        title: AppLocalizations.of(context)?.kyc_under_process,
        subtitle: AppLocalizations.of(context)?.update_kyc_sub_title,
      );
      //return accountCreationInProgress(title: AppLocalizations.of(context)?.kyc_under_process, subtitle: AppLocalizations.of(context)?.kyc_under_process_sub_title_eoj);
    } else if (mfComponentFlags.reason == "deactivated") {
      return eoj(
          title: AppLocalizations.of(context)!.kyc_deactivated_title_eoj,
          subtitle: AppLocalizations.of(context)!.kyc_deactivated_sub_title_eoj,
          status: "deactivated");
    } else {
      if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest?.status == null) {
        if (activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags!.any((element) => element.status == "true") &&
            activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags!.any((element) => element.status == "false")) {
          return continueKyc(
              title: AppLocalizations.of(context)!.complete_kyc,
              subtitle: AppLocalizations.of(context)?.complete_setup_and_start_investing,
              status: activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags);
        } else {
          if (mfComponentFlags.reason == "onhold") {
            return activateMF(
                title: AppLocalizations.of(context)?.kyc_on_hold,
                subtitle: AppLocalizations.of(context)?.kyc_on_hold_sub_title,
                status: "onhold");
          } else if (mfComponentFlags.reason == "legacy") {
            return activateMF(
                title: AppLocalizations.of(context)?.resubmit_kyc,
                subtitle: AppLocalizations.of(context)?.resubmit_kyc_banner,
                status: "legacy");
          } else if (mfComponentFlags.reason == "unknown") {
            return activateMF(
                title: AppLocalizations.of(context)?.reverify_kyc,
                subtitle: AppLocalizations.of(context)?.reverify_kyc_banner,
                status: "unknown");
          } else if (mfComponentFlags.reason == "rejected") {
            return activateMF(
                title: AppLocalizations.of(context)?.kyc_rejected,
                subtitle: AppLocalizations.of(context)?.kyc_rejected_again,
                status: "rejected");
          } else if (mfComponentFlags.reason == "unavailable") {
            return activateMF(
                title: AppLocalizations.of(context)?.kyc_unavailable,
                subtitle: AppLocalizations.of(context)?.kyc_unavailable,
                status: "unavailable");
          } else {
            return activateMF(
                title: AppLocalizations.of(context)?.activate_mutual_funds,
                subtitle: AppLocalizations.of(context)?.complete_setup_and_start_investing,
                status: "");
          }
        }
      } else if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "esign_required" ||
          activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "pending" ||
          activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "expired") {
        return continueKyc(
            title: AppLocalizations.of(context)!.complete_kyc,
            subtitle: AppLocalizations.of(context)?.complete_setup_and_start_investing,
            status: activeMfVM.getMFFlag.data!.mfFlags!.fpKycFlags);
      } else if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "submitted" ||
          activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "successful") {
        return kycInProgress(
          title: AppLocalizations.of(context)?.kyc_under_process,
          subtitle: AppLocalizations.of(context)?.update_kyc_sub_title,
        );
      } else if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "rejected" ||
          activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "kyc_rejected") {
        return eoj(
            title: AppLocalizations.of(context)!.kyc_rejected,
            subtitle: AppLocalizations.of(context)!.kyc_rejected_again,
            status: "rejected");
      } else if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "kyc_onhold") {
        return eoj(
            title: AppLocalizations.of(context)!.kyc_on_hold,
            subtitle: AppLocalizations.of(context)!.kyc_on_hold_again,
            status: "hold");
      } else if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "kyc_unknown") {
        return eoj(
            title: AppLocalizations.of(context)!.reverify_kyc,
            subtitle: AppLocalizations.of(context)!.kyc_unknown_again,
            status: "reverify");
      } else if (activeMfVM.getMFFlag.data!.mfFlags!.kycRequest!.status == "kyc_deactivated") {
        return eoj(
            title: AppLocalizations.of(context)!.kyc_deactivated,
            subtitle: AppLocalizations.of(context)!.kyc_deactivated_sub_title_eoj,
            status: "deactivated");
      }
    }
    return const SizedBox();
  }

  // Account Creation in progress
  Widget accountCreationInProgress({required title, required subtitle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        onTap: () {
          kycStatusBottomSheet("setup_in_progress");
        },
        child: commonBanner(title: title, subtitle: subtitle),
      ),
    );
  }

  Widget kycInProgress({required title, required subtitle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: InkWell(
        onTap: () {
          kycStatusBottomSheet("underprocess");
        },
        child: commonBanner(title: title, subtitle: subtitle, isError: true),
      ),
    );
  }

  bool isMultilineText(String text, TextStyle style, double maxWidth) {
    final textSpan = TextSpan(text: text, style: style);
    final textPainter = TextPainter(
      text: textSpan,
      maxLines: null,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    final linesCount = textPainter.computeLineMetrics().length;
    return linesCount > 1;
  }

  Widget commonBanner({required String title, required String subtitle, bool isError = false}) {
    print(title);
    print(subtitle.length);
    print(MediaQuery.sizeOf(context).width.sp);
    bool isTitleMultiLine = isMultilineText(
        title,
        textTheme().titleLarge!.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              height: 0,
            ),
        MediaQuery.sizeOf(context).width - 100);
    bool isSubTitleMultiLine = isMultilineText(
        subtitle,
        textTheme().titleLarge!.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              height: 0,
            ),
        MediaQuery.sizeOf(context).width.sp - 110.sp);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 16, vertical: (isTitleMultiLine == true || isSubTitleMultiLine == true) ? 10 : 16),
      decoration: ShapeDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          shape: RoundedRectangleBorder(
            side: BorderSide(
                width: 1,
                color: isError
                    ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                    : setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor)),
            borderRadius: BorderRadius.circular(20),
          ),
          image: DecorationImage(
              alignment: Alignment.topRight,
              image: AssetImage(isError
                  ? Assets.packages_mf_flutter_icons_mf_info_background_red_png
                  : Assets.packages_mf_flutter_icons_mf_info_background_png))),
      child: Stack(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                  child: Container(
                      padding: const EdgeInsets.all(12),
                      width: 42.sp,
                      height: 42.sp,
                      decoration: ShapeDecoration(
                        color: isError
                            ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                            : setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor),
                        shape: OvalBorder(),
                        shadows: [
                          BoxShadow(
                            color: isError
                                ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                                    .withOpacity(0.26)
                                : setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor)
                                    .withOpacity(0.26),
                            blurRadius: 12,
                            offset: Offset(0, 6),
                            spreadRadius: 1,
                          )
                        ],
                      ),
                      child: SvgPicture.asset(
                        isError
                            ? Assets.packages_mf_flutter_icons_mf_cross_svg
                            : Assets.packages_mf_flutter_icons_mf_info_svg,
                      ))),
              SizedBox(
                width: 12.sp,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      // width: MediaQuery.sizeOf(context).width,
                      child: Text(
                        key: ValueKey("banner_title"),
                        title,
                        maxLines: 2,
                        style: textTheme().titleLarge?.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w800,
                              height: 0,
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 4.sp,
                    ),
                    SizedBox(
                      //  width: MediaQuery.sizeOf(context).width,
                      child: Text(
                        subtitle,
                        maxLines: 4,
                        style: textTheme().bodyLarge?.copyWith(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                          fontSize: 12.sp,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
                          height: 0,
                          fontFeatures: [
                            FontFeature.disable('clig'),
                            FontFeature.disable('liga'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 20.sp,
              ),
            ],
          ),
          Align(
            child: SvgPicture.asset(
              Assets.packages_mf_flutter_icons_mf_forward_svg,
              colorFilter: ColorFilter.mode(
                  setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor), BlendMode.srcIn),
            ),
            alignment: Alignment.centerRight,
          )
        ],
      ),
    );
  }
}

class KycContent {
  KycContent(
      {this.icon,
      this.title,
      this.subTitle,
      this.bodyText,
      this.buttonText,
      this.buttonNavigation,
      this.isSupportText});

  String? title;
  String? subTitle;
  String? bodyText;
  String? buttonText;
  bool? isSupportText;
  String? icon;
  dynamic Function()? buttonNavigation;
}

KycContent bottomSheetStatus(String bottomSheetType) {
  switch (bottomSheetType) {
    case "underprocess":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_sip_kyc_underprogress_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_under_process,
          subTitle: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
              ?.kyc_under_process_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: true);

    case "deactivated":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_deactivated,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_deactivated_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: true);

    case "rejected":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_rejected,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_rejected_sub_title_eoj,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: true);

    case "hold":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_on_hold,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_on_hold_sub_title_eoj,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: true);

    case "reverify":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.reverify_kyc,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.reverify_kyc_sub_title_eoj,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: true);

    case "verified":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_sip_sip_cancel_success_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.your_kyc_is_verified,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.verified_kyc_sub_title_eoj,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: false);

    case "setup_in_progress":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_sip_sip_cancel_success_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
              ?.mutual_funds_setup_in_progress,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_submitted_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.ok_txt,
          buttonNavigation: () => CustomNavigation.pop(),
          isSupportText: false);

    default:
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_sip_sip_cancel_success_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.your_kyc_is_verified,
          subTitle: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
              ?.your_kyc_is_verified_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.start_investing);
  }
}

KycContent statusText(String bottomSheetType) {
  switch (bottomSheetType) {
    case "legacy":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.resubmit_kyc,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.resubmit_kyc_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.continue_txt,
          buttonNavigation: () {
            MfMethodChannel().selfieNativeNavigation();
            MixPanel.mixpanelTrack('Continue', true, 'KYC check view', extraData: {'action': 'resubmit kyc'});
          },
          isSupportText: true);

    case "unknown":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.reverify_kyc,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.reverify_kyc_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.continue_txt,
          buttonNavigation: () {
            MfMethodChannel().selfieNativeNavigation();
            MixPanel.mixpanelTrack('Continue', true, 'KYC check view', extraData: {'action': 're verify kyc'});
          },
          isSupportText: true);

    case "rejected":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_rejected,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_rejected_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.continue_txt,
          buttonNavigation: () {
            MfMethodChannel().selfieNativeNavigation();
            MixPanel.mixpanelTrack('Continue', true, 'KYC check view', extraData: {'action': 'kyc rejected'});
          },
          isSupportText: true);

    case "onhold":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_on_hold,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_on_hold_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.continue_txt,
          buttonNavigation: () {
            MfMethodChannel().selfieNativeNavigation();
            MixPanel.mixpanelTrack('Continue', true, 'KYC check view', extraData: {'action': 'kyc on hold'});
          },
          isSupportText: true);

    case "unavailable":
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_error_state_horizontal_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_unavailable,
          subTitle:
              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.kyc_unavailable_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.continue_txt,
          buttonNavigation: () {
            MfMethodChannel().selfieNativeNavigation();
            MixPanel.mixpanelTrack('Continue', true, 'KYC check view', extraData: {'action': 'kyc unavailable'});
          },
          isSupportText: true);

    default:
      return KycContent(
          icon: Assets.packages_mf_flutter_icons_sip_sip_cancel_success_png,
          title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.your_kyc_is_verified,
          subTitle: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
              ?.your_kyc_is_verified_sub_title,
          buttonText: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.start_investing);
  }
}

void kycStatusBottomSheet(String status) {
  return commonMutualFundsBottomSheet(
      bgColor: setColor(light: lightFillBackground, dark: darkFillBackground),
      NavigationService.navigatorKey.currentState!.context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16.sp, right: 16.sp),
            child: Column(
              children: [
                SizedBox(height: 8.sp),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: (status == "verified" || status == "setup_in_progress") ? 115.sp : 95.sp),
                  child: Image.asset(
                    bottomSheetStatus(status).icon!,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 24.sp),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0.sp),
                  child: Text(bottomSheetStatus(status).title!,
                      textAlign: TextAlign.center,
                      style: textTheme().displayLarge?.copyWith(
                            fontSize: 21.sp,
                            fontWeight: FontWeight.w800,
                            fontStyle: FontStyle.normal,
                          )),
                ),
                SizedBox(height: 16.sp),
                Padding(
                  padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                  child: Text(
                    bottomSheetStatus(status).subTitle!,
                    textAlign: TextAlign.center,
                    style: textTheme().bodyLarge?.copyWith(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                  ),
                ),
                SizedBox(
                  height: 24.sp,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.sp, right: 14.sp),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  key: ValueKey("bottom_sheet_ok"),
                  onTap: bottomSheetStatus(status).buttonNavigation!,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12.sp),
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: setColor(light: lightPrimary, dark: darkPrimary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.sp),
                      ),
                    ),
                    child: Center(
                        child: Text(
                      bottomSheetStatus(status).buttonText!,
                      style: textTheme().titleMedium?.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          height: 0,
                          color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                    )),
                  ),
                ),
                SizedBox(
                  height: 20.sp,
                ),
                if (bottomSheetStatus(status).isSupportText == true)
                  RichText(
                      key: ValueKey("submit_key"),
                      text: TextSpan(
                          text:
                              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.have_issue,
                          style: textTheme().bodyLarge?.copyWith(
                              fontSize: 14.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                          children: [
                            //#0461E5
                            TextSpan(
                                text: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
                                    ?.submit_ticket,
                                style: textTheme().bodyLarge?.copyWith(
                                    color: setColor(light: lightTitleColor, dark: darkTitleColor),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp,
                                    height: 0),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    CustomNavigation.pop();
                                    MfMethodChannel().submitIssues(true);
                                  })
                          ])),
                if (bottomSheetStatus(status).isSupportText == true) ...[
                  SizedBox(
                    height: 24.sp,
                  ),
                ] else ...[
                  SizedBox(
                    height: 4.sp,
                  ),
                ]
                //
              ],
            ),
          ),
        ],
      ),
      showTitle: false);
}

void activateMFStatusBottomSheet(String status) {
  return commonMutualFundsBottomSheet(
      bgColor: setColor(light: lightFillBackground, dark: darkFillBackground),
      NavigationService.navigatorKey.currentState!.context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
            child: Column(
              children: [
                SizedBox(height: 8.sp),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: (status == "verified" || status == "setup_in_progress") ? 115.sp : 95.sp),
                  child: Image.asset(
                    statusText(status).icon!,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 24.sp),
                Text(statusText(status).title!,
                    textAlign: TextAlign.center,
                    style: textTheme().displayLarge?.copyWith(
                          fontSize: 21.sp,
                          fontWeight: FontWeight.w800,
                          fontStyle: FontStyle.normal,
                        )),
                SizedBox(height: 16.sp),
                Padding(
                  padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                  child: Text(
                    statusText(status).subTitle!,
                    textAlign: TextAlign.center,
                    style: textTheme().bodyLarge?.copyWith(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                  ),
                ),
                SizedBox(
                  height: 24.sp,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.sp, right: 14.sp),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  key: ValueKey("bottom_sheet_ok"),
                  onTap: statusText(status).buttonNavigation!,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12.sp),
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                      color: setColor(light: lightPrimary, dark: darkPrimary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.sp),
                      ),
                    ),
                    child: Center(
                        child: Text(
                      statusText(status).buttonText!,
                      style: textTheme().titleMedium?.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          height: 0,
                          color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                    )),
                  ),
                ),
                SizedBox(
                  height: 20.sp,
                ),
                if (statusText(status).isSupportText == true)
                  RichText(
                      text: TextSpan(
                          text:
                              AppLocalizations.of(NavigationService.navigatorKey.currentContext!)?.have_issue,
                          style: textTheme().bodyLarge?.copyWith(
                              fontSize: 14.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                          children: [
                        //#0461E5
                        TextSpan(
                            text: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)
                                ?.submit_ticket,
                            style: textTheme().bodyLarge?.copyWith(
                                color: setColor(light: lightTitleColor, dark: darkTitleColor),
                                fontWeight: FontWeight.w500,
                                fontSize: 14.sp,
                                height: 0),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                CustomNavigation.pop();
                                MfMethodChannel().submitIssues(true);
                              })
                      ])),
                if (statusText(status).isSupportText == true) ...[
                  SizedBox(
                    height: 24.sp,
                  ),
                ] else ...[
                  SizedBox(
                    height: 4.sp,
                  ),
                ]
              ],
            ),
          )
        ],
      ),
      showTitle: false);
}
