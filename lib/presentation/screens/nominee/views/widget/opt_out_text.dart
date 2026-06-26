import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';

class OptOutText extends StatelessWidget {
  final NomineeListVM nomineeVM;
  const OptOutText(this.nomineeVM, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        // key: ValueKey("opt_out_text"),
        onTap: () {
          commonMutualFundsBottomSheet(
              showTitle: false,
              context,
              bgColor: setColor(light: lightCardColor, dark: darkCardColor),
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
                    Text(optOutTitle,
                        textAlign: TextAlign.center,
                        style: textTheme().titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 21,
                            color: setColor(light: lightTextColor, dark: darkTextColor))),
                    Text(nomination,
                        textAlign: TextAlign.center,
                        style: textTheme().titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 21,
                            color: setColor(light: lightTextColor, dark: darkTextColor))),
                    const SizedBox(height: 16),
                    Text(optOutDes,
                        textAlign: TextAlign.center,
                        style: textTheme().bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                    const SizedBox(height: 20),
                    CommonElevatedButton(
                      key: const ValueKey('verify_opt_out'),
                      text: verifyOtp,
                      onPressed: () {
                        Navigator.pop(context);
                        nomineeVM.optOut();
                      },
                      backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                      borderRadius: 16,
                      showBorder: false,
                      textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                    )
                  ],
                ),
              ));
        },
        child: Text(
          optOutNomination,
          style: textTheme()
              .bodySmall
              ?.copyWith(fontSize: 16, color: setColor(light: lightTitleColor, dark: darkTitleColor)),
        ));
  }
}
