import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

import '../../../../../mixpanel.dart';

void shareAllocationWorksBottomSheet(context) {
  return commonMutualFundsBottomSheet(context,
      showTitle: false,
      bgColor: setColor(light: lightCardColor, dark: darkCardColor),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 24.0, right: 24, bottom: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_announcement_icon_png,
                height: 72, width: 72),
            Text(shareAllocationTitle,
                style: textTheme().titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 21,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
            const SizedBox(height: 16),
            Text(shareAllocationSubTitle,
                textAlign: TextAlign.center,
                style: textTheme().bodyLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(8.0),
              margin: const EdgeInsets.only(top: 10.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: setColor(light: pureWhite, dark: darkFillBackground)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(example,
                      style: textTheme().bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: setColor(light: lightTextColor, dark: darkTextColor))),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Dot(
                        dotSize: 20,
                        dotColor: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                      ),
                      Container(
                        width: MediaQuery.sizeOf(context).width - 98,
                        margin: const EdgeInsets.only(top: 5),
                        child: Text(instructionNominee1,
                            style: textTheme().bodyLarge?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: setColor(light: lightTextColor, dark: darkTextColor))),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Dot(
                        dotSize: 20,
                        dotColor: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                      ),
                      Container(
                        width: MediaQuery.sizeOf(context).width - 98,
                        margin: const EdgeInsets.only(top: 5),
                        child: Text(instructionNominee2,
                            style: textTheme().bodyLarge?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: setColor(light: lightTextColor, dark: darkTextColor))),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Dot(
                        dotSize: 20,
                        dotColor: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                      ),
                      Container(
                        width: MediaQuery.sizeOf(context).width - 98,
                        margin: const EdgeInsets.only(top: 5),
                        child: Text(instructionNominee3,
                            style: textTheme().bodyLarge?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: setColor(light: lightTextColor, dark: darkTextColor))),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 26),
            CommonElevatedButton(
              key: const ValueKey('done'),
              text: doneSmall,
              onPressed: () {
                Navigator.pop(context);
                MixPanel.mixpanelTrack('Done', true, 'share allocation works screen',
                    extraData: {'action': 'go back', 'from': "share allocation works"});
              },
              backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
              borderRadius: 16,
              showBorder: false,
              textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
            ),
            const SizedBox(height: 5),
          ],
        ),
      ));
}
