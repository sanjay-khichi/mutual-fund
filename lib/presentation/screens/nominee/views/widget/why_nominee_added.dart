import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

void whyNomineeBottomSheet(context) {
  return commonMutualFundsBottomSheet(context,
      bgColor: setColor(light: lightCardColor, dark: darkCardColor),
      showTitle: false,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 24.0, right: 24, bottom: 24.0),
        child: Column(
          children: [
            Image.asset(
              Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,
              height: 72.sp,
              width: 72.sp,
            ),
            Text(whyNominee,
                style: textTheme().titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 21,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
            Text(whyNominee1,
                style: textTheme().titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 21,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
            const SizedBox(height: 16),
            Text(whyNomineeDes,
                textAlign: TextAlign.center,
                style: textTheme().bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
            const SizedBox(height: 20),
            CommonElevatedButton(
              key: const ValueKey("ok"),
              text: okay,
              onPressed: () => Navigator.pop(context),
              backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
              borderRadius: 16,
              showBorder: false,
              textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
            )
          ],
        ),
      ));
}
