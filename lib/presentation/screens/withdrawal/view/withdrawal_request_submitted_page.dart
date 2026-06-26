import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view/withdraw_order_track.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class WithdrawalRequestSubmittedPage extends StatefulWidget {
  final WithdrawData withdrawData;
  final bool isAmountConverted;

  const WithdrawalRequestSubmittedPage(this.withdrawData, this.isAmountConverted, {super.key});

  @override
  State<WithdrawalRequestSubmittedPage> createState() => _WithdrawalRequestSubmittedPageState();
}

class _WithdrawalRequestSubmittedPageState extends State<WithdrawalRequestSubmittedPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
      },
      child: Scaffold(
        body: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 80.sp),
                  Lottie.asset(Assets.packages_mf_flutter_icons_coin_success_json,
                      height: 182.0.sp, width: 179.59.sp),
                  SizedBox(height: 24.sp,),
                  Text(withdrawalRequestAccepted,
                      textAlign: TextAlign.center,
                      style: textTheme().titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: setColor(light: lightTextColor, dark: darkTextColor),
                          fontSize: 28.sp)),
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Text(noteWithdrawDetail,
                        textAlign: TextAlign.center,
                        style: textTheme().bodyLarge?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                            fontSize: 14.sp)),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: setColor(light: lightFillBackground, dark: darkFillBackground),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(orderNum,
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: setColor(light: lightTextColor, dark: darkTextColor),
                                      fontSize: 14.sp)),
                              Row(
                                children: [
                                  Text(widget.withdrawData.orderNumber ?? "",
                                      style: textTheme().titleLarge?.copyWith(
                                          fontWeight: FontWeight.w800,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontSize: 14.sp)),
                                  const SizedBox(width: 5),
                                  GestureDetector(
                                    key: const ValueKey('copy_icon'),
                                      onTap: () {
                                        Clipboard.setData(
                                            ClipboardData(text: widget.withdrawData.orderNumber ?? ""));
                                        commonSnackBar(copiedToClipboard);
                                      },
                                      child: Image.asset(Assets.packages_mf_flutter_icons_sip_copy_icon_png))
                                ],
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                          thickness: 1,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(fundName,
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: setColor(light: lightTextColor, dark: darkTextColor),
                                      fontSize: 14.sp)),
                              SizedBox(
                                  width: MediaQuery.sizeOf(context).width / 2,
                                  child: Text(widget.withdrawData.schemeName ?? "",
                                      textAlign: TextAlign.right,
                                      style: textTheme().titleLarge?.copyWith(
                                          fontWeight: FontWeight.w800,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontSize: 14.sp)))
                            ],
                          ),
                        ),
                        Divider(
                          color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                          thickness: 1,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(widget.isAmountConverted ? unitsWithdrawn : amountWithdrawn,
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: setColor(light: lightTextColor, dark: darkTextColor),
                                      fontSize: 14.sp)),
                              SizedBox(
                                  width: MediaQuery.sizeOf(context).width / 2.5,
                                  child: Text(widget.isAmountConverted ? widget.withdrawData.requestedUnits.toString():'₹${widget.withdrawData.amountObject!.amount ?? ""}',
                                      textAlign: TextAlign.right,
                                      style: textTheme().titleLarge?.copyWith(
                                          fontWeight: FontWeight.w800,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontSize: 14.sp))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  CommonElevatedButton(
                    textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                    backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                    borderRadius: 16,
                    showBorder: false,
                    text: goToDash,
                    onPressed: () {
                      commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                      ///  CustomNavigation.pushAndRemoveUntil(NavigationScreen(navigate: {"navigate": 0}));
                    },
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: InkWell(
                        key: const ValueKey('track_text'),
                        onTap: () {
                          CustomNavigation.push(WithdrawOrderTrackScreen(orderId: widget.withdrawData.orderId!));
                        },
                        child: Text(
                          "track order",
                          style: textTheme().bodyLarge?.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp, color: setColor(light: lightTitleColor, dark: darkTitleColor)),
                        )),
                  ),

                ],
              ),
            ),
          ),

        ),
      ),
    );
  }

  Widget detailsSection(Size size) {
    return ListView.separated(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                    flex: 2,
                    child: Text(
                      listData[index],
                      style: textTheme().bodyLarge,
                    )),
                const Spacer(),
                Expanded(
                  flex: 2,
                  child: Text(
                    listDataVal[index],
                    style: textTheme().titleMedium,
                  ),
                ),
              ],
            ),
        separatorBuilder: (context, index) => const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Divider(
                thickness: 1,
              ),
            ),
        itemCount: 4);
  }

  List<String> listData = [
    "Order number",
    "Fund name",
    "Order amount",
    "Date of investment",
  ];
  List<String> listDataVal = [
    "210892230064",
    "Quant Small Cap Fund Direct Plan Growth",
    "₹5,000",
    "20 June, 2023",
  ];
}
