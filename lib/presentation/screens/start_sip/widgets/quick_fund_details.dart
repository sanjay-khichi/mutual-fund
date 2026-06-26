import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

class QuickFundDetailsInfoWidget extends StatelessWidget {
  QuickFundDetailsInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          bottomSheetSubtitle(context),
          const SizedBox(
            height: 32,
          ),
          detailSection(
            context,
          )
        ],
      ),
    );
  }

  List<String> sheetSubtitle = [
    "Very High Risk",
    "Equity",
    "Small Cap",
  ];

  Widget detailSection(
    BuildContext context,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        detail("5Y Return", "NAV : 10 Apr 2023", '', ''),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Divider(
            thickness: 2,
            color: lightPrimaryDividerColor,
          ),
        ),
        detail("Fund size", "Expense Ratio (Inc GST) ", '', ''),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Divider(
            thickness: 2,
            color: lightPrimaryDividerColor,
          ),
        ),
        detail("Min. lumpsum investment\namount", "Min. SIP amount ", '', ''),
        const SizedBox(
          height: 40,
        ),
      ],
    );
  }

  Widget detail(String title1, String title2, String val1, String val2) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(flex: 3, child: valText(val1)),
            Expanded(flex: 2, child: valText(val2)),
          ],
        ),
        const SizedBox(
          height: 4,
        ),
        Row(
          children: [
            Expanded(flex: 3, child: valText2(title1)),
            Expanded(flex: 2, child: valText2(title2)),
          ],
        ),
      ],
    );
  }

  Widget valText(String title) {
    return Text(
      title,
      style: textTheme().titleMedium!.copyWith(color: setColor(light: blackColor, dark: pureWhite)),
    );
  }

  Widget valText2(String title) {
    return Text(
      title,
      style: textTheme().bodyLarge,
    );
  }

  Widget bottomSheetSubtitle(BuildContext context) {
    return SizedBox(
      height: 24,
      width: MediaQuery.of(context).size.width,
      child: ListView.separated(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Container(
                    height: 4,
                    width: 4,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: greyColor),
                  ),
                ),
              ),
          itemCount: sheetSubtitle.length,
          itemBuilder: (context, index) => Center(
                  child: Text(
                sheetSubtitle[index],
                style: textTheme().bodyLarge!.copyWith(color: setColor(light: greyColor, dark: pureWhite)),
              ))),
    );
  }
}
