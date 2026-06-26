import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_detail_resp.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view_model/withdraw_money_vm.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
class WithdrawalDetailSheetWidget extends StatefulWidget {
  final String? amount;
  final String? unit;
  final String? mfId;
  final bool? isFullWithdraw;
  final bool? isAmountConverted;
  final bool? isUnit;
  final WithdrawDetail? responseWithdraw;

  WithdrawalDetailSheetWidget(
      {super.key,
      this.unit,
      this.mfId,
      this.amount,
      this.isFullWithdraw,
      this.isAmountConverted,
      this.responseWithdraw,
      this.isUnit
      });

  @override
  State<WithdrawalDetailSheetWidget> createState() => _WithdrawalDetailSheetWidgetState();
}

class _WithdrawalDetailSheetWidgetState extends State<WithdrawalDetailSheetWidget> {
  late WithdrawMoneyVm withdrawMoneyVm;
  String valToDisplay = '';

  @override
  void initState() {
    withdrawMoneyVm = WithdrawMoneyVm();
    valToDisplay = widget.isAmountConverted == true || widget.isFullWithdraw == true ? widget.amount.toString() : widget.unit.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final double? amount = valToDisplay != null ? double.tryParse(valToDisplay) : null;
    final NumberFormat formatter = NumberFormat('#,##0.00');
    final String formattedAmount = amount != null ? formatter.format(amount) : '0.00';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 20.sp, top: 10.sp),
            child: Text(withdrawMoney,
                style: textTheme().titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 21.sp,
                    height: 0,
                    color: setColor(light: lightTextColor, dark: darkTextColor))),
          ),
          Text(widget.responseWithdraw?.data?.basicDetails?.schemeName ?? "",
              style: textTheme().titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 18.sp,
                  height: 0,
                  color: setColor(light: lightTextColor, dark: darkTextColor))),
           SizedBox(
            height: 16.sp,
          ),
          if(widget.isUnit==true)...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.isAmountConverted == true || widget.isFullWithdraw == true ? withdrawAmount : withdrawUnit,
                    style: textTheme().titleMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        color: setColor(light: lightTextColor, dark: darkTextColor))),
                Text(valToDisplay,
                    style: textTheme().titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.sp,
                        color: setColor(light: lightTextColor, dark: darkTextColor))),
              ],
            ),
          ]else...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(withdrawAmount ,
                    style: textTheme().titleMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        height: 0,
                        color: setColor(light: lightTextColor, dark: darkTextColor))),
                Text(widget.amount!,
                    style: textTheme().titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.sp,
                        height: 0,
                        color: setColor(light: lightTextColor, dark: darkTextColor))),
              ],
            ),
          ],
           SizedBox(height: 16.sp),
          Text(withdrawAmc,
              style: textTheme().bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp,
                  height: 0,
                  color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor))
          ),


           SizedBox(height: 16.sp),
           Divider(thickness: 1.2.sp),
           SizedBox(height: 16.sp),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(yourBankAccount,
                  style: textTheme().bodyLarge?.copyWith(
                      fontWeight: FontWeight.w400,
                      height: 0,
                      fontSize: 14.sp,
                      color: setColor(light: lightTextColor, dark: darkTextColor))),
              Text("YES ${widget.responseWithdraw?.data?.withdrawalDetails?.bankAccount ?? ""}",
                  style: textTheme().titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      height: 0,
                      fontSize: 16.sp,
                      color: setColor(light: lightTextColor, dark: darkTextColor))),
            ],
          ),
           SizedBox(height: 12.sp),
          Text(
            noteWithdraw,
            style: textTheme().bodyLarge?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                height: 0,
                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
            textAlign: TextAlign.start,
          ),
           SizedBox(height: 24.sp),
          CommonElevatedButton(
              text: confirmWithdrawal,
              onPressed: () {
                Map<String,dynamic> data = {
                  "mfId": widget.mfId,
                  "amount":widget.amount,
                  "unit":widget.unit,
                  "isFullWithdraw":widget.isFullWithdraw!,
                  "isUnit":widget.isUnit!,
                  "isUnit1":widget.isUnit!
                };
                print("-------data-------");
                print(data);
                withdrawMoneyVm.createOTPWithDraw(widget.mfId, widget.amount, widget.unit,
                    widget.isFullWithdraw!, widget.isUnit!,widget.isUnit!);
                Navigator.pop(context);
              },
              backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
              borderRadius: 16.sp,
              showBorder: false,
              textColor: setColor(light: lightFillBackground, dark: darkFillCTA)),
           SizedBox(height: 10.sp),
        ],
      ),
    );
  }
}
