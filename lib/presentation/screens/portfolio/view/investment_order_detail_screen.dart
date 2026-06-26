import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/date_formater.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/data_not_available_widget.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/widgets/order__detail_skeletone.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/order_detail_vm.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class InvestmentOrderDetailScreen extends StatefulWidget {
  final String orderId;
  final bool isLastScreen;
  const InvestmentOrderDetailScreen({super.key, required this.orderId,this.isLastScreen=false});

  @override
  State<InvestmentOrderDetailScreen> createState() => _InvestmentOrderDetailScreenState();
}

class _InvestmentOrderDetailScreenState extends State<InvestmentOrderDetailScreen> {
  late OrderDetailProvider orderDetailProvider;
  bool isFailed = false;
  bool isWithdrawal = false;

  @override
  void initState() {
    orderDetailProvider = OrderDetailProvider();
    orderDetailProvider.getOrderDetailData(orderId: widget.orderId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OrderDetailProvider>(
        create: (context) => orderDetailProvider,
        child: Consumer<OrderDetailProvider>(builder: (context, value, child) {
          final double? currentAmt = value.orderDetailResponse?.data!.order!.amountObject?.amount != null ? double.tryParse(value.orderDetailResponse!.data!.order!.amountObject?.amount ??"") : null;
          final NumberFormat formatter = NumberFormat('#,##0.00');
          final String formattedCurrent = currentAmt != null ? formatter.format(currentAmt) : '0.00';
          String finalUnits = '';
          try {
            String unitsString = value.orderDetailResponse!.data!.order?.units ?? '';
            finalUnits = double.tryParse(unitsString)?.toStringAsFixed(3) ?? '';
            print('finalUnits: $finalUnits');
          } catch (e) {
            print('set units: $e');
          }
          try {
            print("======000000");
            print(value.orderDetailResponse?.data?.order?.orderType?.toLowerCase().contains('mf_redemption'));
            isWithdrawal = value.orderDetailResponse?.data?.order?.orderType?.toLowerCase().contains('mf_redemption') ?? true;
            print("-------isWithdrawal-------");
            print(isWithdrawal);
            isFailed = value.orderDetailResponse?.data?.order?.statusDetails?.displayText
                ?.toLowerCase()
                .contains('failed') ??
                true;
            print('isFailed: $isFailed');
          } catch (e) {
            print('assign status: $e');
          }
          return Scaffold(
              appBar: AppBar(
                  elevation: 0,
                  centerTitle: true,
                  title: Text(
                      AppLocalizations.of(context)!.order_details,
                      style: textTheme().titleSmall?.copyWith(fontWeight: FontWeight.w500, height: 0,fontSize: 16.sp,
                      color: setColor(light: darkScaffoldBackground, dark: darkScaffoldBackground)
                      )),
                  leading: Padding(
                    padding:  EdgeInsets.only(left: 20.sp, top: 16.sp, bottom: 16.sp),
                    child: commonBack(key: ValueKey("back_key"), isLastScreen: widget.isLastScreen),
                  ),
                  actions: [
                    (value.orderDetailResponse == null ||
                            value.orderDetailResponse!.data == null ||
                            value.orderDetailResponse!.data!.order == null)
                        ? SizedBox()
                        : value.orderDetailResponse!.data!.order!.statusDetails == null ?SizedBox():Container(
                            padding:  EdgeInsets.symmetric(horizontal: 10.sp),
                            margin:  EdgeInsets.symmetric(vertical: 12.sp),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.sp),
                                color: orderStatus(value.orderDetailResponse!.data!.order!.statusDetails!.systemText!)["bgColor"]),
                            child: Center(
                              child: Text(
                                  orderStatus(value.orderDetailResponse!.data!.order!.statusDetails!.systemText!)["status"].toString().toUpperCase() ,
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w700,
                                      height: 0,
                                      color: orderStatus(value.orderDetailResponse!.data!.order!.statusDetails!.systemText!)["textColor"])),
                            ),
                          ),
                     SizedBox(width: 10.sp),
                  ]),
              body: value.isLoading
                  ? OrderDetailSkeleton()
                  : value.orderDetailResponse == null
                      ? const DataNotAvailable()
                      : SingleChildScrollView(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                            padding:  EdgeInsets.fromLTRB(24.sp,16.sp,24.sp,24.sp),
                            margin:  EdgeInsets.symmetric(horizontal: 24.sp, ),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.sp),
                                color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                        flex: 9,
                                        child: Text(
                                          value.orderDetailResponse!.data!.order?.schemeName ?? '',
                                          style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.bold,
                                              height: 0.sp,
                                              color: setColor(light: lightTextColor, dark: darkTextColor)),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Image.network(
                                            value.orderDetailResponse!.data!.order?.schemeImage ?? ''))
                                  ],
                                ),
                                SizedBox(height: 15.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      isWithdrawal?AppLocalizations.of(context)!.amount_withdrawn:AppLocalizations.of(context)!.one_time_order_amount,
                                      maxLines: 1,
                                      style: TextStyle(
                                        height: 0,
                                          color:
                                              setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                                    ),
                                    (isFailed || isWithdrawal)
                                        ? SizedBox()
                                        : isNotEmptyCondition(value.orderDetailResponse!.data!.order?.folioNumber)?Text(
                                      AppLocalizations.of(context)!.folio_no,
                                            maxLines: 1,
                                            style: TextStyle(
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor)),
                                          ):SizedBox()
                                  ],
                                ),
                                SizedBox(height: 5.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '₹$formattedCurrent',
                                      maxLines: 1,
                                      style: TextStyle(
                                        height: 0,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontWeight: FontWeight.w800),
                                    ),
                                    (isFailed || isWithdrawal)
                                        ? SizedBox()
                                        : Text(
                                            value.orderDetailResponse!.data!.order?.folioNumber ?? '',
                                            maxLines: 1,
                                            style: TextStyle(
                                              height: 0,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontWeight: FontWeight.w800),
                                    )
                                  ],
                                ),
                                 SizedBox(height: 5.sp),
                                Divider(
                                    color: setColor(
                                        light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                                 SizedBox(height: 5.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.units,
                                      maxLines: 1,
                                      style: textTheme().titleSmall!.copyWith(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                        height: 0,
                                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                                    ),
                                    Text(
                                      finalUnits,
                                      maxLines: 1,
                                      style: textTheme().bodyLarge!.copyWith(
                                        height: 0,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.sp,
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    )
                                  ],
                                ),
                                 SizedBox(height: 12.sp),
                                (isFailed || isWithdrawal)
                                    ? SizedBox()
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            nAV,
                                            maxLines: 1,
                                            style: TextStyle(
                                                height: 0,
                                                color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            value.orderDetailResponse!.data!.order!.navObject?.amount ?? '',
                                            maxLines: 1,
                                            style: textTheme().bodyLarge!.copyWith(
                                                height: 0,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14.sp,
                                                color: setColor(light: lightTextColor, dark: darkTextColor)),
                                          )
                                        ],
                                      ),
                                (isFailed || isWithdrawal) ? SizedBox() :  SizedBox(height: 12.sp),
                                (isFailed || isWithdrawal)
                                    ? SizedBox()
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            AppLocalizations.of(context)!.nav_date,
                                            maxLines: 1,
                                            style: TextStyle(
                                                height: 0,
                                                color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                                fontWeight: FontWeight.w500),
                                          ),
                                          Text(
                                            DateFormatter.dayMonthYear(
                                                value.orderDetailResponse!.data!.order?.createdAt ?? ""),
                                            maxLines: 1,
                                            style: textTheme().bodyLarge!.copyWith(
                                                height: 0,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14.sp,
                                                color: setColor(light: lightTextColor, dark: darkTextColor)),
                                          )
                                        ],
                                      ),
                                (isFailed || isWithdrawal) ? SizedBox() :  SizedBox(height: 12.sp),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.order_number,
                                      maxLines: 1,
                                      style: TextStyle(
                                        height: 0,
                                          color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                          fontWeight: FontWeight.w500),
                                    ),
                                    const Spacer(),
                                    Text(
                                      value.orderDetailResponse!.data!.order?.orderNumber ?? '',
                                      maxLines: 1,
                                      style: textTheme().bodyLarge!.copyWith(
                                          height: 0,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14.sp,
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    ),
                                     SizedBox(width: 4.sp),
                                    InkWell(
                                        onTap: (){
                                          Clipboard.setData(ClipboardData(
                                              text:
                                              value.orderDetailResponse!.data!.order?.orderNumber ?? ""));
                                          commonSnackBar(copiedToClipboard);
                                        },
                                        child: Icon(Icons.copy, color: copyButtonColor))
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding:  EdgeInsets.only(left: 24.sp,top: 24.sp,bottom: 12.sp),
                            child: Text(
                              AppLocalizations.of(context)!.transaction_status,
                              maxLines: 1,
                              style: textTheme().titleSmall!.copyWith(
                                height: 0,
                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                  fontWeight: FontWeight.w800,

                                  fontSize: 16.sp),
                            ),
                          ),
                            value.orderDetailResponse!.data!.order!.orderHistory == null?SizedBox():
                          ListView.separated(
                              itemCount: value.orderDetailResponse!.data!.order!.orderHistory!.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final orderHistoryData = value.orderDetailResponse!.data!.order?.orderHistory![index];
                                print("=====value.orderDetailResponse!.data!.order?.orderHistory![index]==");
                                print(value.orderDetailResponse!.data!.order?.orderHistory![index].stageCompleted);

                                return showStepper(
                                    title: orderHistoryData!.description ?? '',
                                    date: (orderHistoryData.timestamp == null ||
                                            orderHistoryData.timestamp == '')
                                        ? ''
                                        : DateFormat('dd MMM, yyyy hh:mm a')
                                            .format(DateTime.parse(orderHistoryData.timestamp ?? ''))
                                            .toString(),
                                    isDone: orderHistoryData.stageCompleted ?? false,
                                    systemStatus: orderHistoryData.systemStatus ?? '');
                              },
                              separatorBuilder: (BuildContext context, int index) {
                                final orderHistoryData = value.orderDetailResponse!.data!.order?.orderHistory![index];

                                return Align(
                                    alignment: Alignment.topLeft,
                                    child: Container(
                                        margin:  EdgeInsets.only(left: 52.sp),
                                        color: orderHistoryData!.systemStatus == completed
                                            ? setColor(light: lightPrimary, dark: darkPrimary)
                                            : orderHistoryData.systemStatus == pending
                                            ? setColor(light: inactiveButtonColor, dark: inactiveButtonColor)
                                            : setColor(light: lightWarningTextColor, dark: darkWarningTextColor).withOpacity(0.15),
                                        // color: isDone ? setColor(light: lightPrimary, dark: darkPrimary) : setColor(light: inactiveButtonColor, dark: inactiveButtonColor),
                                        height: 16.sp,
                                        width: 2.sp));
                              }),
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 50.sp, vertical: 15.sp),
                            child: isFailed
                                ? SizedBox() : isWithdrawal ? Text(
                              AppLocalizations.of(context)!.you_will_receive_the_funds_in_your_bank,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  height:0,
                                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                            )
                                : Text(
                                orderStatus(value.orderDetailResponse!.data!.order!.statusDetails!.systemText!)["status"]!="success"? businessDaysToGetCompletedOrderDetails:AppLocalizations.of(context)!.your_invested_money_will_now_reflect_in_the_portfolio,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      height:0,
                                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                                  ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                      text: '${AppLocalizations.of(context)!.have_issue} ',
                                      style: TextStyle(
                                        height: 0,
                                          color:
                                              setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
                                  TextSpan(
                                      text: AppLocalizations.of(context)!.submit_ticket,
                                      style: TextStyle(
                                        height: 0,
                                          color: setColor(light: lightTitleColor, dark: darkTitleColor),

                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          MfMethodChannel().submitIssues(false);
                                        }

                                  ),
                                ],
                              ),
                            ),
                          ),
                           SizedBox(height: 20.sp)
                        ])));
        }));
  }

  Widget showStepper(
      {required String title,
      required String date,
      bool isShowDivider = true,
      required bool isDone,
      String systemStatus = ''}) {
    print('systemStatus: $systemStatus');
    return Column(
      children: [
        Container(
          padding:  EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
          margin:  EdgeInsets.symmetric(horizontal: 24.sp),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.sp),
              color: setColor(light: lightFillBackground, dark: darkFillBackground)),
          child: Row(
            children: [
              Container(
                  height: 25.sp,
                  width: 25.sp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: systemStatus == completed
                              ? setColor(light: lightPrimary, dark: darkPrimary)
                              : systemStatus == pending
                                  ? setColor(light: lightBorderMuteBackground, dark: darkBorderMuteBackground)
                                  : setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                          width: systemStatus == completed || systemStatus == failed_const ? 1.sp : 5.sp),
                      color: systemStatus == completed
                          ? setColor(light: lightTertiary, dark: darkTertiary)
                          : systemStatus == pending
                              ? setColor(light: lightFillBackground, dark: darkFillBackground)
                              : setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                                  .withOpacity(0.15)),
                  child: systemStatus == completed
                      ? Icon(Icons.done,
                          color: setColor(light: lightTitleColor, dark: darkTitleColor), size: 15)
                      : systemStatus == pending
                          ? SizedBox.shrink()
                          : Text(
                              '!',
                              style: TextStyle(
                                  color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                                  fontWeight: FontWeight.w600),
                            )),
              SizedBox(width: 16.sp),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      maxLines: 1,
                      style: TextStyle(
                        height: 0,
                          color: systemStatus == completed
                              ? setColor(light: lightTitleColor, dark: darkTitleColor)
                              : systemStatus == pending
                                  ? setColor(light: blackColor, dark: pureWhite)
                                  : setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                          fontWeight: FontWeight.w600)),
                   SizedBox(height: 4.sp),
                  if (date.isNotEmpty)
                    systemStatus == pending
                        ? SizedBox()
                        : Text(date,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                            height: 0,
                            color: setColor(light: lightBodyColor, dark: darkBodyColor))),
                ],
              )
            ],
          ),
        )
      ],
    );
  }

}
