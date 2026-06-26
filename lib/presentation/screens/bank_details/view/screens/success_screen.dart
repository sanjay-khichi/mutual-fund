import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/bank_list_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';


class SuccessScreen extends StatefulWidget {
  final String bankLogo;
  final String bankName;
  final String bankAccountNumber;
  final bool payViaUPI;
  const SuccessScreen({required this.bankLogo,required this.bankName,required this.bankAccountNumber,super.key, required this.payViaUPI});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  final BankListVM bankListVM  = Provider.of<BankListVM>(NavigationService.navigatorKey.currentContext!, listen: false);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24.sp.sp,vertical: 0.sp),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Center(
                child: Lottie.asset(Assets.packages_mf_flutter_icons_coin_success_json,
                    height: 182.0, width: 179.59),
              ),
              SizedBox(height: 88.sp,),
              Text(
                  AppLocalizations.of(context)!.bank_account_added_successfully,
                  textAlign: TextAlign.center,
                  style: textTheme().headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 12.sp,),
              Text(
                textAlign: TextAlign.center,
                AppLocalizations.of(context)!.your_bank_account_has_been_verified,
                style: textTheme()
                    .bodySmall
                    ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),fontSize: 14,fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 20.sp,),
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                    border: Border.all(
                        color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                        width: 1.sp)
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.sp,vertical: 12.sp),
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
                          child: widget.bankLogo.isNotEmpty
                              ? Image.network(
                            widget.bankLogo,
                            fit: BoxFit.cover,
                          )
                              : Image.asset(
                            Assets.packages_mf_flutter_icons_one_time_bank_png,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.sp,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.bankName,
                            style: textTheme().titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 16.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                          SizedBox(height: 8.sp,),
                          Text(
                            bankListVM.formatAccountNumber(widget.bankAccountNumber),
                            style: textTheme().titleSmall?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.sp,),
              CommonElevatedButton(
                  key: const ValueKey('add_update_button'),
                  showBorder: false,
                  text: widget.payViaUPI ? AppLocalizations.of(context)!.pay_via_upi : AppLocalizations.of(context)!.go_to_dashboard,
                  textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                  onPressed: () {
                      CustomNavigation.pop();
                      CustomNavigation.pop();
                      CustomNavigation.pop();
                  },
                  backgroundColor: buttonColor,
                  borderRadius: 16),
              SizedBox(height: 24.sp,),
              GestureDetector(
                onTap: (){
                  CustomNavigation.pop();
                  CustomNavigation.pop();
                },
                child: Text(AppLocalizations.of(context)!.add_another_bank_account,
                  style: textTheme().titleSmall?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.0.sp,
                      height: 0,
                      color: setColor(light: lightTitleColor, dark: darkTitleColor)
                  ),
                ),
              ),
              SizedBox(height: 20.sp,),

            ],
          ),
        ),
      ),
    );
  }
}
