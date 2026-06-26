import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import '../../../common/colors.dart';
import '../../../common/common_elevated_button.dart';
import '../../../common/strings.dart';
import '../../../common/themes.dart';

void instantWithdrawalSheetWidget(BuildContext context) {
  commonMutualFundsBottomSheet(context,
      showTitle: false,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,height: 72.sp,width: 72.sp,),
          const SizedBox(height: 10),
          Text(whatIsWithdraw,
              textAlign: TextAlign.center,
              style: textTheme().titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 21.sp,
                  color: setColor(light: lightTextColor, dark: darkTextColor))),
          const SizedBox(height: 20),
          Text(
              whatIsWithdrawSub,
              textAlign: TextAlign.center,
              style: textTheme().bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
          const SizedBox(height: 20),
          CommonElevatedButton(
            text: okay,
            onPressed: () => Navigator.pop(context),
            backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
            borderRadius: 16,
            showBorder: false,
            textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
          )
        ]),
      ));
}