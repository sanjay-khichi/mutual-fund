import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_status_callback_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/status_callback_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/submitted_detail_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class InvestmentSubmittedPage extends StatefulWidget {
  final PaymentStatusCallBackModel value;

   const InvestmentSubmittedPage({super.key, required this.value});

  @override
  State<InvestmentSubmittedPage> createState() => _InvestmentSubmittedPageState();
}

class _InvestmentSubmittedPageState extends State<InvestmentSubmittedPage> {
 // final submittedDetailVM = Provider.of<SubmittedPaymentVM>(NavigationService.navigatorKey.currentState!.context, listen: false);

  @override
  void initState() {
   // submittedDetailVM.data = widget.value.data;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

     // final double? currentAmt = submittedDetailVM.data!.amountObject!.amount != null ? double.tryParse(submittedDetailVM.data!.amountObject!.amount.toString()) : null;
      final double? currentAmt = double.parse(widget.value.data!.amountObject!.amount!);
      final NumberFormat formatter = NumberFormat('#,##0.00');
      final String formattedCurrent = currentAmt != null ? formatter.format(currentAmt) : '0.00';
      return Scaffold(
        body: PopScope(
          canPop: false,
          child: Scaffold(
            body: SingleChildScrollView(
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 24.sp,vertical: 72.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [

                          Lottie.asset(Assets.packages_mf_flutter_icons_coin_success_json,
                              height: 182.0, width: 179.59),
                          SizedBox(height: 24.sp,),
                          Text(
                            AppLocalizations.of(context)!.one_time_investment_submitted,
                            textAlign: TextAlign.center,
                            style: textTheme()
                                .titleLarge
                                ?.copyWith(fontSize: 28.sp, letterSpacing: 0, height: 0,
                                fontWeight: FontWeight.w800
                            ),
                          ),
                           SizedBox(height: 12.sp),
                          Text(
                            AppLocalizations.of(context)!.it_will_take_up_to_4_5_business_days_to_get_completed,
                            textAlign: TextAlign.center,
                            style: textTheme().bodyLarge?.copyWith(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  height: 0,
                                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                ),
                          ),
                           SizedBox(
                            height: 20.sp,
                          ),
                          Container(
                            padding:  EdgeInsets.all(16.0.sp),
                            decoration: BoxDecoration(
                                color: setColor(light: pureWhite, dark: purplyblue),
                                borderRadius:  BorderRadius.all(
                                  Radius.circular(16.sp),
                                ),
                                border: Border.all(
                                    color:
                                        setColor(dark: darkBorderMuteColor, light: lightBorderMuteColor))),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.order_number,
                                      textAlign: TextAlign.center,
                                      style: textTheme().bodyLarge?.copyWith(
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          height: 0,
                                          fontSize: 14.sp,
                                          letterSpacing: 0),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          widget.value.data?.orderNumber ?? "",
                                          textAlign: TextAlign.center,
                                          overflow: TextOverflow.ellipsis,
                                          style: textTheme().titleLarge?.copyWith(
                                              fontSize: 14.sp,
                                              height: 0,
                                              color: setColor(light: lightTextColor, dark: darkTextColor)),
                                        ),
                                        const SizedBox(width: 6),
                                        InkWell(
                                          onTap: (){
                                            Clipboard.setData(ClipboardData(
                                                text:
                                                widget.value.data?.orderNumber ?? ""));
                                            commonSnackBar(copiedToClipboard);
                                          },
                                            child: Image.asset(Assets.packages_mf_flutter_icons_sip_copy_icon_png)),
                                      ],
                                    )
                                  ],
                                ),
                                 SizedBox(height: 16.sp),
                                const Divider(height: 2),
                                 SizedBox(height: 16.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.fund_name,
                                      textAlign: TextAlign.center,
                                      style: textTheme().bodyLarge?.copyWith(
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontSize: 14.sp,
                                          height: 0,
                                          letterSpacing: 0),
                                    ),
                                    SizedBox(
                                      width: 180,
                                      child: Text(
                                        widget.value.data?.schemeName ?? "",
                                        textAlign: TextAlign.end,
                                        style: textTheme().titleLarge?.copyWith(
                                            fontSize: 14.sp,
                                            height: 0,
                                            color: setColor(light: lightTextColor, dark: darkTextColor)),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.sp),
                                const Divider(height: 2),
                                SizedBox(height: 16.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.order_amount,
                                      textAlign: TextAlign.center,
                                      style: textTheme().bodyLarge?.copyWith(
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontSize: 14.sp,
                                          height: 0,
                                          letterSpacing: 0),
                                    ),
                                    Text(
                                      '₹$formattedCurrent',
                                      textAlign: TextAlign.end,
                                      style: textTheme().titleLarge?.copyWith(
                                          fontSize: 14.sp,
                                          height: 0,
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.sp),
                                const Divider(height: 2),
                                SizedBox(height: 16.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.date_of_investment,
                                      textAlign: TextAlign.center,
                                      style: textTheme().bodyLarge?.copyWith(
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontSize: 14.sp,
                                          height: 0,
                                          letterSpacing: 0),
                                    ),
                                    Text(
                                      DateFormat('dd MMMM, yyyy')
                                          .format(DateTime.parse(widget.value.data!.createdAt ?? ""))
                                          .toString(),
                                      textAlign: TextAlign.end,
                                      style: textTheme().titleLarge?.copyWith(
                                          fontSize: 14.sp,
                                          height: 0,
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),



                        ],
                      ),
                    ),
                  ),
            floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
            floatingActionButton: Padding(
              padding: EdgeInsets.only(left: 24.sp,right: 24.sp,bottom: 24.sp),
              child: InkWell(
                onTap: () {
                  commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                },
                child: Container(
                  height: 42.sp,
                  decoration: BoxDecoration(
                      color: setColor(light: lightTitleColor, dark: darkTitleColor),
                      borderRadius: BorderRadius.circular(16.sp)),
                  width: MediaQuery.sizeOf(context).width,
                  child: Center(
                      child: Text(AppLocalizations.of(context)!.go_to_portfolio,
                          style: textTheme().titleMedium?.copyWith(
                              color: setColor(
                                  light: lightFillBackground, dark: darkFillBackground)))),
                ),
              ),
            ),

          ),
        ),
      );

  }
}
