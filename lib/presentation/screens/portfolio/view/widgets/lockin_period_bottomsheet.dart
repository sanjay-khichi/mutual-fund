import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';

import '../../../../common/strings.dart';
import '../../../../common/themes.dart';

void lockInPeriodBottomSheet(BuildContext context, String type, String time) {
  print(type);
  commonMutualFundsBottomSheet(context,
      showTitle: false,
      bgColor: setColor(light: lightCardColor, dark: darkCardColor),
      cornerRadius: 16.0.sp,
      child: Container(
        width: double.infinity,
        padding:  EdgeInsets.all(16.0.sp),
        child: Column(children: [

          Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,height: 72.sp,width: 72.sp,),
          SizedBox(height: 16.sp),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 10.sp),
            child: Text(type == "elss" ? '$elssLockInTitleTxt\n$time$elssLockInTitleTxt2' : '$lockInTitleTxt\n$time $lockInTitleTxt2',
                textAlign: TextAlign.center,
                style: textTheme().titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 21.sp,
                    height: 0,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
          ),
           SizedBox(height: 16.sp),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 10.sp),
            child: Text(type == "elss" ? elssLockInMsg : lockInMsg,
                textAlign: TextAlign.center,
                style: textTheme().bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                    fontSize: 14.sp, color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
          ),
           SizedBox(height: 24.sp),
          CommonElevatedButton(
            key: const ValueKey('bottomSheetOkay21'),
            text: okay,
            onPressed: () => Navigator.pop(context),
            backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
            borderRadius: 16.sp,
            showBorder: false,
            textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
          ),

        ]),
      ));
}
