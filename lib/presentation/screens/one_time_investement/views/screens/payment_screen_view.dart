import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/add_bank_account.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/bank_list_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/add_upi_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/polling_screen.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:payment_flow/payment_flow.dart';
import 'package:payment_flow/upi_apps_list.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class PaymentScreenView extends StatefulWidget {
  final String amount;
  final String orderId;

  const PaymentScreenView({super.key, required this.orderId, required this.amount});

  @override
  State<PaymentScreenView> createState() => _PaymentScreenViewState();
}

class _PaymentScreenViewState extends State<PaymentScreenView> {

  final BankListVM bankListVM  = Provider.of<BankListVM>(NavigationService.navigatorKey.currentContext!, listen: false);
  late AddUpiVm addUpiVm;
  @override
  void initState() {
    addUpiVm = AddUpiVm();
    // TODO: implement initState
    super.initState();
    bankListVM.getBankList();
    bankListVM.selectedId = "";
  }

  @override
  Widget build(BuildContext context) {
    final intAmount = int.tryParse(widget.amount);
    final formattedAmount = NumberFormat("#,##0").format(intAmount);
    return ChangeNotifierProvider<AddUpiVm>(
      create: (context) => addUpiVm,
      child: Consumer<BankListVM>(
        builder: (context, value, child) =>
            Scaffold(
              body: Scaffold(
              appBar: commonAppBar(context: context, actions: [
              Padding(
                  padding: EdgeInsets.only(right: 24.0.sp),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Text(AppLocalizations.of(context)!.investment_amount,
                        style: textTheme().titleMedium!.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            height: 0,
                            color: setColor(light: lightTextColor, dark: darkTextColor))),
                    Text(' ₹$formattedAmount',
                        style: textTheme().titleLarge?.copyWith(
                            fontSize: 14.sp,
                            height: 0,
                            fontWeight: FontWeight.w800,
                            color: setColor(light: lightTextColor, dark: darkTextColor)))
                  ]))
            ]),
              body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.sp),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppLocalizations.of(context)!.select_bank_account,
                        style: textTheme().titleLarge?.copyWith(
                              fontSize: 28.sp,
                              height: 0,
                              fontWeight: FontWeight.w800,
                              color: setColor(light: lightTextColor, dark: darkTextColor),
                            )),
                    SizedBox(height: 4.sp),
                    Text(
                      AppLocalizations.of(context)!.please_select_the_bank,
                      style: textTheme().titleMedium?.copyWith(
                          fontSize: 14.sp,
                          height: 0,
                          fontWeight: FontWeight.w500,
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                    ),
                    SizedBox(height: 16.sp),
                    CommonResponse(
                      responseData: value.getBankListResponse,
                      noDataWidget: SizedBox.shrink(),
                      child: ListView.builder(
                          key: ValueKey('upiList'),
                          itemCount: value.getBankListResponse.data == null? 0:value.getBankListResponse.data!.bankDetails!.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final bankDetail = value.getBankListResponse.data!.bankDetails![index];
                            bankDetail.id;
                            return Padding(
                              padding: EdgeInsets.only(bottom: 16.sp),
                              child: InkWell(
                                onTap: (){
                                  value.setSelectedId = bankDetail.id!;
                                },
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    color: value.getSelectedId == bankDetail.id!
                                        ? setColor(light: lightTertiary, dark: darkTertiary)
                                        : setColor(light: lightFillBackground, dark: darkFillBackground),
                                    border: Border.all(
                                  width: value.getSelectedId == bankDetail.id! ? 2 : 1,
                                      color: value.showError
                                          ? setColor(
                                          light: lightWarningTextColor, dark: darkWarningTextColor)
                                          : value.getSelectedId == bankDetail.id!
                                          ? setColor(light: lightPrimary, dark: darkPrimary)
                                          : setColor(
                                          dark: darkBorderMuteColor, light: lightBorderMuteColor)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 24.sp, vertical: 12.sp),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 32.sp,
                                          width: 32.sp,
                                          decoration: BoxDecoration(
                                            color: setColor(light: lightCardColor, dark: darkCardColor),
                                            borderRadius: BorderRadius.circular(8.sp),
                                            border: Border.all(
                                                color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                                                width: 0.52.sp),
                                          ),
                                          child: Padding(
                                            padding:  EdgeInsets.all(5.sp),
                                            child: bankDetail.bankLogo != null && bankDetail.bankLogo!.isNotEmpty
                                                ? Image.network(
                                              bankDetail.bankLogo!,
                                              fit: BoxFit.cover,
                                            )
                                                : Image.asset(
                                              Assets.packages_mf_flutter_icons_one_time_bank_png,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12.sp),
                                        Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              bankDetail.bankName ?? "",
                                              style:
                                              textTheme().titleMedium?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16.0.sp,
                                                height: 0,
                                                color: setColor(light: lightTextColor, dark: darkTextColor),
                                              ),
                                            ),
                                            SizedBox(height: 8.sp),
                                            Text(
                                              bankListVM.formatAccountNumber(bankDetail.accountNumber ?? ""),
                                              style: textTheme().titleSmall?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14.0.sp,
                                                height: 0,
                                                color: setColor(light: lightTextColor, dark: darkTextColor),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                    ),
                    //SizedBox(height: 16.sp),
                    GestureDetector(
                      onTap: (){
                        if(value.getBankListResponse.data != null &&
                            value.getBankListResponse.data!.bankDetails != null &&
                            value.getBankListResponse.data!.bankDetails!.length >= 4){
                          commonSnackBar(
                            AppLocalizations.of(context)!.reached_maximum_bank_limit,
                            imageAsset: Assets.packages_mf_flutter_icons_error_png,
                          );
                        }
                        else{
                          CustomNavigation.push(AddBankAccount(payViaUPI: true,),then: (){
                            bankListVM.getBankList();
                          });
                        }
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.sp),
                          color: setColor(light: lightCardColor, dark: darkCardColor)
                        ),
                        child: Padding(
                          padding:  EdgeInsets.symmetric(vertical: 16.sp,horizontal: 20.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 34.sp,
                                    width: 34.sp,
                                    decoration: BoxDecoration(
                                      color: setColor(light: lightFillBackground, dark: darkFillBackground),
                                      borderRadius: BorderRadius.circular(8.sp),
                                      border: Border.all(
                                          color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                                          width: 0.52.sp),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Image.asset(
                                        Assets.packages_mf_flutter_icons_one_time_bank_png,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.sp,),
                                  Text(AppLocalizations.of(context)!.add_bank_account,
                                    style: textTheme().titleSmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16.0.sp,
                                      height: 0,
                                      color: setColor(light: lightTextColor, dark: darkTextColor),
                                    ),
                                  ),
                                ],
                              ),
                              Image.asset(
                                Assets.packages_mf_flutter_icons_one_time_add_png,
                                height: 20.sp,
                                width: 20.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )


                  ],

                ),
              ),
            ),
            floatingActionButton: confirmButton(),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          ),
        ),
      ),
    );
  }

  Widget confirmButton() {

    return Consumer<AddUpiVm>(builder: (context, value, child) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (value.showError)
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 15, bottom: 20),
                child: Text(pleaseSelectAnOptionToProceed,
                    style: textTheme().titleMedium?.copyWith(
                        color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
              ),
            ),
          Padding(
            padding: EdgeInsets.only(left: 24.sp, right: 24.sp, bottom: 15),
            child: InkWell(
              key: ValueKey('confirmButton'),
              onTap: () async {
                if(bankListVM.getSelectedId == ''){
                  commonSnackBar(AppLocalizations.of(context)!.please_select_a_bank_account,);
                }else{
                  bankListVM.showErrorBorder(false) ;
                  value.fetchPaymentRequest(widget.orderId, bankListVM.getSelectedId);
                  MixPanel.mixpanelTrack('place order', true, 'upi screen', extraData: {'purchased': true});
                }

              },
              child: Container(
                height: kTextTabBarHeight,
                decoration: BoxDecoration(
                    color: setColor(light: lightTitleColor, dark: darkTitleColor),
                    borderRadius: BorderRadius.circular(16)),
                width: MediaQuery.sizeOf(context).width,
                child: Center(
                    child: value.isPaymentInitiateLoader
                        ? CupertinoActivityIndicator(
                        color: setColor(light: lightFillBackground, dark: darkFillBackground))
                        : Text(
                      //'${AppLocalizations.of(context)!.transfer} ₹${widget.amount}',
                      AppLocalizations.of(context)!.pay_via_upi,
                      style: textTheme().titleMedium?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        height: 0,
                        color: setColor(light: lightFillBackground, dark: darkFillBackground),
                      ),
                    )),
              ),
            ),
          ),
          SizedBox(height: 20.sp,)

        ],
      );
    },);
  }

  void showIntentBottomSheet(AddUpiVm value) {
    commonMutualFundsBottomSheet(context,
        showTitle: false,
        child: UpiListScreen(
          titleTextStyle: textTheme().titleMedium?.copyWith(
              color: setColor(light: lightTextColor, dark: darkTextColor),
              height: 0,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500),
          bodyTextStyle: textTheme().titleMedium?.copyWith(
              height: 0,
              color: setColor(light: lightTextColor, dark: darkTextColor),
              fontSize: 12.sp,
              fontWeight: FontWeight.w700),
          onTap: (UpiApplication upiApplicationModel) {
            showLoader();
            intentPayment(value, upiApplicationModel);
          },
        ));
  }

  void intentPayment(AddUpiVm value, UpiApplication upiApplicationModel) {
    value
        .paymentInitiate(orderId: widget.orderId, upiId: '', paymentRequestType: 'IntentRequest')
        .then((paymentInitiateResponse) {
      closeLoader();
      if (paymentInitiateResponse.status! && paymentInitiateResponse.data!.orderId != null) {
        value.upiIntentDecodedUrl(paymentInitiateResponse.data!.intent!).then((paymentURL) {
          CustomNavigation.push(PollingScreen(orderId: widget.orderId));
          if (Platform.isIOS) {
            // String paymentURL = '://pay?pa=a188439r@mairtel&pn=BDUATV2K61&mc=7399&tr=UHD50000781553&tn=Pay&am=1.00&mam=1.00&cu=INR';
            // String paymentURL = 'upi://pay?pa=billdesk@hdfcbank&pn=BDUATV2K61&mc=7399&tr=UHD50000790957&tn=Pay&am=1000.00&mam=1000.00&cu=INR';
            MyUpiPlugin.initiatePayment(paymentURL, upiApplicationModel.iosBundleId);
          } else {
            // String paymentURL = 'upi://pay?pa=a188439r@mairtel&pn=BDUATV2K61&mc=7399&tr=UHD50000781553&tn=Pay&am=1.00&mam=1.00&cu=INR';
            // String paymentURL = 'upi://pay?pa=billdesk@hdfcbank&pn=BDUATV2K61&mc=7399&tr=UHD50000790957&tn=Pay&am=1000.00&mam=1000.00&cu=INR';
            MyUpiPlugin.initiatePayment(paymentURL, upiApplicationModel.androidPackageName);
          }
        });
      } else {
        Navigator.pop(context);
        commonSnackBar('Something wents wrong');
      }
    });
  }
}
