import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/data_not_available_widget.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/submit_issues.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view_model/order_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/widgets/order__detail_skeletone.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';

class WithdrawOrderTrackScreen extends StatefulWidget {
  final String orderId;

  const WithdrawOrderTrackScreen({super.key, required this.orderId});

  @override
  State<WithdrawOrderTrackScreen> createState() => _InvestmentOrderDetailScreenState();
}

class _InvestmentOrderDetailScreenState extends State<WithdrawOrderTrackScreen> {
  late OrderDetailProvider orderDetailProvider;

  @override
  void initState() {
    orderDetailProvider = OrderDetailProvider();
    orderDetailProvider.getOrderDetailData(orderId: widget.orderId);
   // orderDetailProvider.getOrderDetailData(orderId: '016b59f2-eb14-469d-9fd3-4eda74c590e2');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<OrderDetailProvider>(
        create: (context) => orderDetailProvider,
        child: Consumer<OrderDetailProvider>(builder: (context, value, child) {
          return Scaffold(
              appBar: AppBar(
                  elevation: 0,
                  centerTitle: true,
                  title: Text(orderDetails,
                      style: textTheme().headlineLarge?.copyWith(fontWeight: FontWeight.w800, fontSize: 18)),
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
                    child: commonBack(key: ValueKey("back_key"), isLastScreen: false),
                  ),
                  actions: [
                    (value.orderDetailResponse == null ||
                            value.orderDetailResponse!.data == null ||
                            value.orderDetailResponse!.data!.order == null)
                        ? SizedBox()
                        : Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            margin: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: setColor(
                                    light: lightFillSecondarySuccessBackground,
                                    dark: darkFillSecondarySuccessBackground)),
                            child: Center(
                              child: Text(
                                  value.orderDetailResponse!.data!.order!.statusDetails!.displayText ?? '',
                                  style: textTheme().bodySmall?.copyWith(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w700,
                                      color: setColor(
                                          light: lightFillSuccessBackground,
                                          dark: darkFillSuccessBackground))),
                            ),
                          ),
                    const SizedBox(width: 10),
                  ]),
              body: value.isLoading
                  ? OrderDetailSkeleton()
                  : value.orderDetailResponse == null
                      ? const DataNotAvailable()
                      : SingleChildScrollView(key: const ValueKey('scroll'),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                        flex: 9,
                                        child: Text(
                                          value.orderDetailResponse!.data!.order!.schemeName ?? '',
                                          style:textTheme().titleLarge?.copyWith(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w800,
                                              color: setColor(light: lightTextColor, dark: darkTextColor)),
                                        )),
                                    Expanded(
                                        flex: 1,
                                        child: Image.network(
                                            value.orderDetailResponse!.data!.order!.schemeImage ?? '',height: 36.sp,width: 36.sp))
                                  ],
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  amountWithdrawn,
                                  maxLines: 1,
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  '₹${value.orderDetailResponse!.data!.order!.amountObject!.amount ?? ''}',
                                  maxLines: 1,
                                  style: textTheme().titleSmall?.copyWith(
                                      fontSize: 14.sp,
                                      color: setColor(light: lightTextColor, dark: darkTextColor),
                                      fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 5),
                                Divider(
                                    color: setColor(
                                        light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                                const SizedBox(height: 5),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      units,
                                      maxLines: 1,
                                      style: textTheme().titleMedium?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                          color: setColor(light: lightBodyColor, dark: darkBodyColor)),
                                    ),
                                    Text(
                                      value.orderDetailResponse!.data!.order!.units ?? '',
                                      maxLines: 1,
                                      style:  textTheme().titleMedium?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      orderNo,
                                      maxLines: 1,
                                      style:  textTheme().bodyLarge?.copyWith(
                                          fontSize: 14.sp,
                                          color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    const Spacer(),
                                    Text(
                                      value.orderDetailResponse!.data!.order!.orderNumber ?? '',
                                      maxLines: 1,
                                      style:  textTheme().titleMedium?.copyWith(
                                          fontSize: 14.sp,
                                          color: setColor(light: lightTextColor, dark: darkTextColor),
                                          fontWeight: FontWeight.w600),
                                    ),
                                    const SizedBox(width: 4),
                                    GestureDetector(
                                        key: const ValueKey('copy_icon'),
                                        onTap: () {
                                          Clipboard.setData(ClipboardData(
                                              text:
                                                  value.orderDetailResponse!.data!.order!.orderNumber ?? ""));
                                          commonSnackBar(copiedToClipboard);
                                        },
                                        child: Icon(Icons.copy, color: copyButtonColor,size: 18.sp,))
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 20, top: 10, bottom: 20),
                            child: Text(
                              transactionStatus,
                              maxLines: 1,
                              style:  textTheme().titleSmall?.copyWith(
                                  fontSize: 16.sp,
                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                  fontWeight: FontWeight.w800),
                            ),
                          ),
                          ListView.separated(
                              itemCount: value.orderDetailResponse!.data!.order!.orderHistory!.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final orderHistoryData =
                                    value.orderDetailResponse!.data!.order!.orderHistory![index];
                                return showStepper(
                                    title: orderHistoryData.displayText ?? '',
                                    date: (orderHistoryData.timestamp == null ||
                                            orderHistoryData.timestamp == '')
                                        ? ''
                                        : DateFormat('dd MMM, yyyy')
                                            .format(DateTime.parse(orderHistoryData.timestamp ?? ''))
                                            .toString(),
                                    isDone: orderHistoryData.stageCompleted ?? false);
                              },
                              separatorBuilder: (BuildContext context, int index) {
                                return Align(
                                    alignment: Alignment.topLeft,
                                    child: Container(
                                        margin: const EdgeInsets.only(left: 50),
                                        color: lightInActiveSliderColor,
                                        height: 20,
                                        width: 2));
                              }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                            child: Text(
                              youWillReceiveTheFunds,
                              textAlign: TextAlign.center,
                              style: textTheme().bodyLarge?.copyWith(
                                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                      text: '$supportHintText ',
                                      style: textTheme().bodyLarge?.copyWith(
                                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400)),
                                  TextSpan(
                                      text: submitTicket,
                                      style: textTheme().bodyLarge?.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: setColor(light: lightTitleColor, dark: darkTitleColor)),
                                    recognizer: TapGestureRecognizer()..onTap = () {
                                  //    CustomNavigation.push(const SubmitIssues());
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20)
                        ])));
        }));
  }

  Widget showStepper(
      {required String title, required String date, bool isShowDivider = true, required bool isDone}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: setColor(light: lightFillBackground, dark: darkFillBackground)),
          child: Row(
            children: [
              Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: isDone
                              ? setColor(light: lightPrimary, dark: darkPrimary)
                              : setColor(light: lightBorderMuteBackground, dark: darkBorderMuteBackground),
                          width: isDone ? 1 : 5),
                      color: isDone
                          ? setColor(light: lightTertiary, dark: darkTertiary)
                          : setColor(light: lightFillBackground, dark: darkFillBackground)),
                  child: isDone
                      ? Icon(Icons.done,
                          color: setColor(light: lightTitleColor, dark: darkTitleColor), size: 15)
                      : const SizedBox.shrink()),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      maxLines: 1,
                      style:  textTheme().bodyLarge?.copyWith(
                          fontSize: 14.sp,
                          color: setColor(light: lightTitleColor, dark: darkTitleColor),
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  if (date.isNotEmpty)
                    Text(date,
                        maxLines: 1,
                        style:  textTheme().titleMedium?.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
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
