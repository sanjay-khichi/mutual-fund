import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

class OneInvestmentDetailWidget extends StatefulWidget {
  final String invested, current;

  const OneInvestmentDetailWidget(this.invested, this.current, {super.key});

  @override
  State<OneInvestmentDetailWidget> createState() => _OneInvestmentDetailWidgetState();
}

class _OneInvestmentDetailWidgetState extends State<OneInvestmentDetailWidget> {
  @override
  Widget build(BuildContext context) {
    print(widget.invested);
    final NumberFormat formatter = NumberFormat('#,##0.00');
    final double? invested = widget.invested != null ? double.parse(widget.invested) : null;
    final double? currentAmt = widget.invested != null ? double.parse(widget.current) : null;
    final String investedAmt = invested != null ? formatter.format(invested) : "0.00";
    final String currentAmt1 = invested != null ? formatter.format(currentAmt) : "0.00";
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16, top: 10),
            child: Text(
              yourInvestment,
              style: textTheme().titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 18.sp,
                  color: setColor(light: lightTextColor, dark: darkTextColor)),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [valText2(yourInvestmentTotal), valText(investedAmt)],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              valText2(withdrawalAmount), valText(currentAmt1)],
          ),
          const SizedBox(height: 32),
          CommonElevatedButton(
              textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
              text: okay,onPressed:() => CustomNavigation.pop(),backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
            borderRadius: 16,
            showBorder: false),
          //outlinedButton(onPressed: () {CustomNavigation.pop();}, color: setColor(light: lightFillBackground, dark: darkFillBackground), bgColor: setColor(light: lightTitleColor, dark: darkTitleColor), title: okay,),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget valText(String title) {
    return Text(
      "₹$title",
      style: textTheme().titleMedium!.copyWith(color: setColor(light: blackColor, dark: pureWhite),fontSize: 16.sp,fontWeight: FontWeight.w800),
    );
  }

  Widget valText2(String title) {
    return Text(
      title,
      style: textTheme().bodyLarge!.copyWith(color: setColor(light: lightBodyColor, dark: darkBodyColor),fontSize: 14.sp,fontWeight: FontWeight.w400),
    );
  }
}
