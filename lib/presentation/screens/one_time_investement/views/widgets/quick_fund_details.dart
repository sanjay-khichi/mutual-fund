import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:provider/provider.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/quic_fund_detail_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/one_time_vm.dart';

import '../../../../../assets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class QuickFundDetailsInfoWidget extends StatefulWidget {
  final QuickFundDetailModel model;
  final String name;
  const QuickFundDetailsInfoWidget(this.model,this.name, {super.key});

  @override
  State<QuickFundDetailsInfoWidget> createState() => _QuickFundDetailsInfoWidgetState();
}

class _QuickFundDetailsInfoWidgetState extends State<QuickFundDetailsInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<OneTimeVM>(
        builder: (context, value, chile) {
          return Padding(
              padding:  EdgeInsets.symmetric(horizontal: 14.sp,vertical: 10.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.name,
                    style: textTheme().titleMedium?.copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      height: 0
                    ),
                  ),
                  SizedBox(height: 12.sp),
                  bottomSheetSubtitle(context, widget.model),
                  SizedBox(height: 34.sp),
                  detailSection(context, widget.model)
                ],
              ),
            );
        });
  }

  Widget detailSection(BuildContext context, QuickFundDetailModel data) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        detailFirstRow(
            "5Y Return",
            data.navDate != null
                ? "NAV : ${DateFormat('dd MMM, yyyy').format(DateTime.parse(data.navDate ?? '')).toString().replaceAll(",", "")}"
                : "",
            data.valuesListYearReturnVal![selectedIndex],
            data.val ?? '',
            data),
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 16.sp),
          child: Divider(
            thickness: 3.sp,
            color: setColor(light: lightDivider, dark: darkDivider)
          ),
        ),
        detail(
            AppLocalizations.of(context)!.fund_size,
            AppLocalizations.of(context)!.expense_ratio, data.fundSize ?? '', data.expenseRatio ?? ''),
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 16.sp),
          child: Divider(
            thickness: 3.sp,
            color: setColor(light: lightDivider, dark: darkDivider),
          ),
        ),
        detail(AppLocalizations.of(context)!.min_lumpsum_investment_amount, "", data.minInvestment ?? '', ''),
      ],
    );
  }

  Widget detail(String title1, String title2, String val1, String val2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            valText(val1),
            SizedBox(height: 4.sp),
            valText2(title1),

          ],
        ),
         SizedBox(
          height: 4.sp,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            valText(val2),
            SizedBox(height: 4.sp),
            valText2(title2),
          ],
        ),
      ],
    );
  }

  Widget valText(String title) {
    return Text(
      title,
      style: textTheme().titleSmall!.copyWith(
          height: 0,
          color: setColor(light: blackColor, dark: pureWhite), fontSize: 16.sp, fontWeight: FontWeight.w800),
    );
  }

  Widget detailFirstRow(String title1, String title2, String val1, String val2, QuickFundDetailModel data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            returnWidget(val1),
            SizedBox(height: 4.sp),
            yearWidget(data),
          ],
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            valText(val2),
            SizedBox(height: 4.sp),
            valText2(title2),

          ],
        ),
      ],
    );
  }

  Widget valText2(String title) {
    return Text(
      title,
      style: title.contains("Min. lumpsum investment\namount")
          ? textTheme()
              .bodyLarge
              ?.copyWith(
          height: 0,
          color: setColor(light: lightTextColor, dark: darkTextColor), fontSize: 14.sp)
          : textTheme().bodyLarge?.copyWith(color: setColor(light: lightBodyColor, dark: darkBodyColor)),
      textAlign: TextAlign.start,
    );
  }

  int selectedIndex = 0;

  Widget yearWidget(QuickFundDetailModel data) {
    return Row(
      children: [
        Text(
          data.keysListYear![selectedIndex],
          style: textTheme().bodyLarge?.copyWith(
              height: 0,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: setColor(light: lightBodyColor, dark: darkBodyColor)),
        ),
        SizedBox(width: 2.sp),
        InkWell(
            key: const ValueKey('year_return'),
            onTap: () {
              setState(() {
                if (selectedIndex < data.keysListYear!.length - 1) {
                  selectedIndex++;
                } else {
                  selectedIndex = 0;
                }
              });
            },
            child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_up_png, height: 16.sp, width: 16.sp)),
      ],
    );
  }

  Widget returnWidget(text) {
    return Text(
      text,
      style: textTheme().titleSmall!.copyWith(
          height: 0,
          color: setColor(light: blackColor, dark: pureWhite), fontSize: 16.sp, fontWeight: FontWeight.w800),
      textAlign: TextAlign.start,
    );
  }

  Widget bottomSheetSubtitle(BuildContext context, QuickFundDetailModel getQuickDetail) {
    List<String> sheetSubtitle = [];
    sheetSubtitle.add('${getQuickDetail.risk} Risk');
    sheetSubtitle.add(getQuickDetail.category ?? "");
    sheetSubtitle.add(getQuickDetail.type ?? "");
    return Wrap(
      key: const ValueKey('quick_find_subtitle'),
      runSpacing: 1,
      spacing: 1,
      children: List.generate(sheetSubtitle.length, (index) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              sheetSubtitle[index],
              style: textTheme().bodyLarge?.copyWith(
                color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                height: 0
              ),
            ),
          ),
          SizedBox(width: 12.sp),
          if(index != sheetSubtitle.length-1)...[
            Container(
              height: 3.sp,
              width: 3.sp,
              decoration: BoxDecoration(shape: BoxShape.circle, color: setColor(light: greyColor, dark: greyColorDark)),
            ),
            SizedBox(width: 12.sp),
          ]
        ],
      )),
    );

  }
}
