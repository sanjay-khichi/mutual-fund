import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class VerificationInProgressScreen extends StatefulWidget {
  const VerificationInProgressScreen({super.key});

  @override
  State<VerificationInProgressScreen> createState() => _VerificationInProgressScreenState();
}

class _VerificationInProgressScreenState extends State<VerificationInProgressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.sp.sp,vertical: 0.sp),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Center(child: Image.asset(Assets.packages_mf_flutter_icons_sip_kyc_underprogress_png,width: 165.sp,height: 187.sp,)),
            SizedBox(height: 40.sp,),
            Text(
                AppLocalizations.of(context)!.verification_in_progress,
                textAlign: TextAlign.center,
                style: textTheme().headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 12.sp,),
            Text(
              textAlign: TextAlign.center,
              AppLocalizations.of(context)!.we_will_let_you_know_once_your_verification_status_is_updated,
              style: textTheme()
                  .bodySmall
                  ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),fontSize: 14,fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 40.sp,),
            CommonElevatedButton(
                key: const ValueKey('add_update_button'),
                showBorder: false,
                text: AppLocalizations.of(context)!.go_to_dashboard,
                textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                onPressed: () {

                },
                backgroundColor: buttonColor,
                borderRadius: 16),
            SizedBox(height: 20.sp,),
          ],
        ),
      ),
    );
  }
}
