import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';


class FailedScreen extends StatefulWidget {
/*  final String bankLogo;
  final String bankName;
  final String bankAccountNumber;
  const FailedScreen({required this.bankLogo,required this.bankName,required this.bankAccountNumber,super.key});*/

  @override
  State<FailedScreen> createState() => _FailedScreenState();
}

class _FailedScreenState extends State<FailedScreen> {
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
              Center(child: Image.asset(Assets.failed_png,width: 165.sp,height: 187.sp,)),
              SizedBox(height: 40.sp,),
              Text(
                  AppLocalizations.of(context)!.verification_failed,
                  textAlign: TextAlign.center,
                  style: textTheme().headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 12.sp,),
              Text(
                textAlign: TextAlign.center,
                AppLocalizations.of(context)!.bank_account_verification_failed_please_try_again,
                style: textTheme()
                    .bodySmall
                    ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),fontSize: 14,fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 40.sp,),
              CommonElevatedButton(
                  key: const ValueKey('add_update_button'),
                  showBorder: false,
                  text: AppLocalizations.of(context)!.verify_again,
                  textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                  onPressed: () {
                    CustomNavigation.pop();
                    CustomNavigation.pop();
                  },
                  backgroundColor: buttonColor,
                  borderRadius: 16),
              SizedBox(height: 20.sp,),
            ],
          ),
        ),
      ),
    );
  }
}
