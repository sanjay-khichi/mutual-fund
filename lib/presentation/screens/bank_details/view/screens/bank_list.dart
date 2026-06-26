import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/add_bank_account.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/bank_list_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/submit_issues.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class BankListScreen extends StatefulWidget {
  const BankListScreen({super.key});

  @override
  State<BankListScreen> createState() => _BankListScreenState();
}

class _BankListScreenState extends State<BankListScreen> {
   final BankListVM bankListVM  = Provider.of<BankListVM>(NavigationService.navigatorKey!.currentContext!, listen: false);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    bankListVM.getBankList();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BankListVM>(builder: (context, value, child) {
      return /*value.getBankListResponse.data != null
          ?*/
        Scaffold(
              backgroundColor: setColor(
                  light: lightScaffoldBackground, dark: darkScaffoldBackground),
              body: Padding(
                padding: EdgeInsets.fromLTRB(24.sp, 20.sp, 24.sp, 24.sp),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: value.getBankListResponse.data == null? 0:value.getBankListResponse.data!.bankDetails!.length,
                      itemBuilder: (context, index) {
                        final bankDetail = value.getBankListResponse.data!.bankDetails![index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.sp),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: setColor(light: lightFillBackground, dark: darkFillBackground),
                              border: Border.all(
                                  color: setColor(light: lightBorderMuteBackground, dark: darkBorderMuteBackground), width: 1.sp),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24.sp, vertical: 12.sp),
                              child: Row(
                                children: [
                                  Container(
                                    height: 32.sp,
                                    width: 32.sp,
                                    decoration: BoxDecoration(
                                      color: setColor(light: lightCardColor, dark: darkCardColor),
                                      borderRadius: BorderRadius.circular(8.sp),
                                      border: Border.all(
                                          color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                                          width: 0.52.sp),
                                    ),
                                    child: Padding(
                                      padding:  EdgeInsets.all(5.sp),
                                      child: bankDetail.bankLogo != null && bankDetail.bankLogo!.isNotEmpty
                                          ? Image.network(
                                        bankDetail.bankLogo!,
                                        fit: BoxFit.cover,
                                      )
                                          : Image.asset(
                                        Assets.packages_mf_flutter_icons_one_time_bank_png,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.sp),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        bankDetail.bankName ?? "",
                                        style:
                                            textTheme().titleMedium?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16.0.sp,
                                                  height: 0,
                                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                                ),
                                      ),
                                      SizedBox(height: 8.sp),
                                      Text(
                                        bankListVM.formatAccountNumber(bankDetail.accountNumber ?? ""),
                                        style: textTheme().titleSmall?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.0.sp,
                                              height: 0,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 8.sp),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 21.sp),
                      child: Text(
                        AppLocalizations.of(context)!
                            .for_swift_payments_make_sure_to_add_same_bank_on_upi_also,
                        style: textTheme().bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14.0.sp,
                              height: 0,
                          color: setColor(light: lightTextColor, dark: darkTextColor),
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              floatingActionButton: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.sp),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if(value.getBankListResponse.data != null &&
                            value.getBankListResponse.data!.bankDetails != null && value.getBankListResponse.data!.bankDetails!.length >= 4){
                          commonSnackBar(
                            AppLocalizations.of(context)!.reached_maximum_bank_limit,
                            imageAsset: Assets.packages_mf_flutter_icons_error_png,
                          );
                        }
                        else{
                          CustomNavigation.push(AddBankAccount(payViaUPI: false,),then: (){
                            bankListVM.getBankList();
                          });
                         }
                      },
                      child: Container(
                        height: 43.sp,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.sp),
                          border: Border.all(color: setColor(light: lightTitleColor, dark: darkTitleColor)),
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.add_bank,
                            style: textTheme().titleSmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.0.sp,
                                  height: 0,
                                  color:setColor(light: lightTitleColor, dark: darkTitleColor),
                                ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24.sp),
                    RichText(
                      key: ValueKey("submit_key"),
                      text: TextSpan(
                        text: AppLocalizations.of(context)?.have_issue,
                        style: textTheme().bodyLarge?.copyWith(
                              fontSize: 14.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                              color: setColor(
                                  light: lightBodyTextColor,
                                  dark: darkBodyTextColor),
                            ),
                        children: [
                          TextSpan(
                            text: AppLocalizations.of(context)?.submit_ticket,
                            style: textTheme().bodyLarge?.copyWith(
                                  color: setColor(
                                      light: lightTitleColor,
                                      dark: darkTitleColor),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14.sp,
                                  height: 0,
                                ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                              CustomNavigation.push(SubmitIssues(isLastScreen: false,));
                                // CustomNavigation.pop();
                                // MfMethodChannel().submitIssues(true);
                              },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.sp),
                  ],
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
            );
          /*: Scaffold(
              body: Padding(
                padding: EdgeInsets.fromLTRB(24.sp, 20.sp, 24.sp, 24.sp),
                child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Column(
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.sp),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: setColor(light: lightFillBackground, dark: darkFillBackground),
                              border: Border.all(
                                  color: setColor(light: lightBorderMuteBackground, dark: darkBorderMuteBackground), width: 1.sp),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24.sp, vertical: 12.sp),
                              child: Row(
                                children: [
                                  Container(
                                    height: 32.sp,
                                    width: 32.sp,
                                    decoration: BoxDecoration(
                                      color: Color(0xffF6F6F9),
                                      borderRadius: BorderRadius.circular(8.sp),
                                      border: Border.all(
                                          color: Color(0xffE1ECFC),
                                          width: 0.52.sp),
                                    ),
                                  ),
                                  SizedBox(width: 12.sp),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 100.sp,
                                        height: 16.sp,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(height: 8.sp),
                                      Container(
                                        width: 150.sp,
                                        height: 14.sp,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: 8.sp),
                  Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 21.sp),
                      child: Container(
                        height: 20.sp,
                        color: setColor(light: lightFillBackground, dark: darkFillBackground),
                      ),
                    ),
                  ),
                ],
                            ),
              ));*/
    });
  }

// bankList(){
  //   return
  // }
}
