import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/add_upi_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/payment_instruction.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/polling_screen.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/add_upi_sheet.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:payment_flow/payment_flow.dart';
import 'package:payment_flow/upi_apps_list.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class UpiPaymentSelectPage extends StatefulWidget {
  final String amount;
  final String orderId;

  const UpiPaymentSelectPage({super.key, required this.orderId, required this.amount});

  @override
  State<UpiPaymentSelectPage> createState() => _UpiPaymentSelectPageState();
}

class _UpiPaymentSelectPageState extends State<UpiPaymentSelectPage> {
  late AddUpiVm addUpiVm;
  List<UpiApplication> installedApps = <UpiApplication>[];

  @override
  void initState() {
    addUpiVm = AddUpiVm();
    addUpiVm.fetchVpaList();
    loadInstalledApps();
    super.initState();
  }

  Future<void> loadInstalledApps() async {
    List<String> apps = await MyUpiPlugin.getInstalledPaymentApps();
    setState(() {
      for (var element in apps) {
        if (Platform.isAndroid) {
          if (upiApplications.where((value) => value.androidPackageName.contains(element)).isNotEmpty) {
            installedApps
                .add(upiApplications.where((value) => value.androidPackageName.contains(element)).first);
          }
        } else {
          installedApps.add(upiApplications.where((el1) => el1.iosBundleId == element).first);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    print("===========amount======");
    print(amount);
    final intAmount = int.tryParse(widget.amount);
    final formattedAmount = NumberFormat("#,##0").format(intAmount);
    return ChangeNotifierProvider<AddUpiVm>(
      create: (context) => addUpiVm,
      child: Consumer<AddUpiVm>(
        builder: (context, value, child) => Scaffold(
          appBar: commonAppBar(context: context, actions: [
            Padding(
                padding: EdgeInsets.only(right: 24.0.sp),
                child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Text(AppLocalizations.of(context)!.transfer_amount,
                      style: textTheme().titleMedium!.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          height: 0,
                          color: setColor(light: lightTextColor, dark: darkTextColor))),
                  Text('₹$formattedAmount',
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
                  Text(AppLocalizations.of(context)!.add_via_upi,
                      style: textTheme().titleLarge?.copyWith(
                            fontSize: 28.sp,
                            height: 0,
                            fontWeight: FontWeight.w800,
                            color: setColor(light: lightTextColor, dark: darkTextColor),
                          )),
                  SizedBox(height: 4.sp),
                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.make_sur_to_use_your_yes_bank_account,
                        style: textTheme().titleMedium?.copyWith(
                            fontSize: 14.sp,
                            height: 0,
                            fontWeight: FontWeight.w500,
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                      ),
                      Text(
                        AppLocalizations.of(context)!.yes_bank_account,
                        style: textTheme().titleMedium?.copyWith(
                            fontSize: 14.sp,
                            height: 0,
                            fontWeight: FontWeight.w700,
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.sp),
                  if (installedApps.isNotEmpty) ...[
                    InkWell(
                        onTap: () {
                          value.updateContainer1(true);
                          //  UpiAppSelection(contextBottomSheet: context).show();
                        },
                        child: Container(
                          key: ValueKey('addViaUpiApps'),
                          padding: EdgeInsets.all(8.0.sp).copyWith(left: 16.sp),
                          decoration: BoxDecoration(
                              color: value.container1
                                  ? setColor(light: lightTertiary, dark: darkTertiary)
                                  : setColor(light: lightFillBackground, dark: darkFillBackground),
                              borderRadius: BorderRadius.all(Radius.circular(16.sp)),
                              border: Border.all(
                                  width: value.showError ? 2 : 1,
                                  color: value.showError
                                      ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                                      : value.container1
                                          ? setColor(dark: darkPrimary, light: lightPrimary)
                                          : setColor(dark: darkTertiary, light: lightTertiary))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!.add_via_upi,
                                    style: textTheme().titleMedium?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.sp,
                                        height: 0,
                                        color: value.container1
                                            ? setColor(light: lightPrimary, dark: darkPrimary)
                                            : setColor(light: lightTextColor, dark: darkTextColor)),
                                  ),
                                  Container(
                                      height: 42.sp,
                                      width: 42.sp,
                                      decoration: BoxDecoration(
                                          color: setColor(light: pureWhite, dark: purplyblue),
                                          boxShadow: [
                                            BoxShadow(
                                                color: setColor(light: lightGrey.withOpacity(0.1), dark: lightGrey.withOpacity(0.1)),
                                                spreadRadius: 5,
                                                blurRadius: 7,
                                                offset: const Offset(0, 3))
                                          ],
                                          borderRadius: BorderRadius.all(Radius.circular(16.sp))),
                                      child: Lottie.asset(
                                          Assets.packages_mf_flutter_icons_lottie_upi_lottie_json)),
                                ],
                              ),
                              if (value.container1)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        width: MediaQuery.sizeOf(context).width.w * 0.32,
                                        height: 1.sp,
                                        margin: EdgeInsets.only(top: 3),
                                        color: setColor(light: lightPrimary, dark: darkPrimary)),
                                    SizedBox(height: 8.sp),
                                    Text(
                                      AppLocalizations.of(context)!.make_sure_to_select_yes_bank,
                                      style: textTheme().titleMedium?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.sp,
                                          height: 0,
                                          color: setColor(light: lightTextColor, dark: darkTextColor)),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        )),
                  ],
                  SizedBox(height: 12.sp),
                  InkWell(
                      key: ValueKey('upiEnterBottomSheet'),
                      onTap: () {
                        value.updateContainer1(false);
                        value.showErrorBorder(false);
                        value.updateListItem(false, -1);
                        commonMutualFundsBottomSheet(context,
                            showTitle: false,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(16.sp), topLeft: Radius.circular(16.sp)),
                            bgColor: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
                            child: EnterUpiIdBottomSheet(value: value));
                      },
                      child: Container(
                          padding: const EdgeInsets.all(8.0).copyWith(left: 15),
                          decoration: BoxDecoration(
                              color: setColor(light: lightFillBackground, dark: darkFillBackground),
                              borderRadius: const BorderRadius.all(Radius.circular(16)),
                              border: Border.all(
                                  width: value.showError ? 2 : 1,
                                  color: value.showError
                                      ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                                      : setColor(dark: darkTertiary, light: lightTertiary))),
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                            Text(AppLocalizations.of(context)!.enter_upi_id,
                                style: textTheme().titleMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: setColor(light: lightTextColor, dark: darkTextColor))),
                            Container(
                                height: 42.sp,
                                width: 42.sp,
                                padding: const EdgeInsets.all(12.0),
                                decoration: BoxDecoration(
                                    color: setColor(light: pureWhite, dark: purplyblue),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: const Offset(0, 3))
                                    ],
                                    borderRadius: const BorderRadius.all(Radius.circular(16))),
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                    child:
                                        Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_upi_png)))
                          ]))),
                  SizedBox(height: 8.sp),
                  CommonResponse(
                    responseData: value.vpaListResponse,
                    noDataWidget: SizedBox.shrink(),
                    child: ListView.builder(
                        key: ValueKey('upiList'),
                        itemCount: value.vpaListResponse.data?.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final data = value.vpaListResponse.data?[index];
                          final isSelected = index == value.selectedIndex;
                          print(data!.imageUrl);
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.sp),
                            child: InkWell(
                              key: ValueKey('upiListItem'),
                              onTap: () {
                                value.updateContainer1(false);
                                value.showErrorBorder(false);
                                value.updateListItem(true, index);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10.0).copyWith(left: 15),
                                decoration: BoxDecoration(
                                    color: isSelected
                                        ? setColor(light: lightTertiary, dark: darkTertiary)
                                        : setColor(light: lightFillBackground, dark: darkFillBackground),
                                    borderRadius: BorderRadius.all(Radius.circular(16.sp)),
                                    border: Border.all(
                                        width: value.showError ? 2 : 1,
                                        color: value.showError
                                            ? setColor(
                                                light: lightWarningTextColor, dark: darkWarningTextColor)
                                            : isSelected
                                                ? setColor(light: lightPrimary, dark: darkPrimary)
                                                : setColor(
                                                    dark: darkBorderMuteColor, light: lightBorderMuteColor))),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(data!.vpaAddress ?? '',
                                        style: textTheme().titleMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16.sp,
                                            height: 0,
                                            color: isSelected
                                                ? setColor(light: lightPrimary, dark: darkPrimary)
                                                : setColor(light: lightTextColor, dark: darkTextColor))),
                                    Container(
                                      height: 42.sp,
                                      width: 42.sp,
                                      padding: const EdgeInsets.all(12.0),
                                      decoration: BoxDecoration(
                                          image: DecorationImage(image: NetworkImage(data.imageUrl!)),
                                          color: setColor(light: pureWhite, dark: purplyblue),
                                          boxShadow: [
                                            BoxShadow(
                                                color: setColor(light: lightGrey.withOpacity(0.1), dark: lightGrey.withOpacity(0.1)),
                                                spreadRadius: 5,
                                                blurRadius: 7,
                                                offset: const Offset(0, 3))
                                          ],
                                          borderRadius: BorderRadius.all(Radius.circular(16.sp))),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                  )
                ],
              ),
            ),
          ),
          // floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
          // floatingActionButton: confirmButton(),
          bottomNavigationBar: confirmButton(value),
        ),
      ),
    );
  }

  Widget confirmButton(AddUpiVm value) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 20.sp,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.0.sp), topRight: Radius.circular(16.0.sp))),
      child: Column(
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
          InkWell(
            key: ValueKey('confirmButton'),
            onTap: () async {
              setState(() {
                value.fetchPaymentRequest(widget.orderId, "6b1a07d0-f3cc-4f2a-8a38-9c239730f4f0");
              });

              String finalUpiId = '';
              print("value.vpaListResponse.data?.first.vpaAddress");
              print(value.vpaListResponse.data?.first.vpaAddress);
              print(value.selectedIndex);
              if(value.selectedIndex!=-1){
                String upiId = value.vpaListResponse.data?[value.selectedIndex].vpaAddress ?? '';
                try {
                  finalUpiId = upiId.split('@')[1];
                  if (finalUpiId.isNotEmpty) {
                    print('final upi id not empty');
                    MixPanel.mixpanelTrack('Payment mode', true, 'upi screen',
                        extraData: {'upiApp': '', 'bankName': finalUpiId});
                  }
                } catch (e) {
                  print('upi Id assign error: $e');
                }
              }

              if (value.vpaListResponse.data == null || value.vpaListResponse.data!.isEmpty) {
                debugPrint('if part 1');
                if (!value.container1) {
                  debugPrint('if part 2');
                  value.showErrorBorder(true);
                } else {
                  debugPrint('else part 1');

                  value.showErrorBorder(false);
                  showIntentBottomSheet(value);
                }
              }
              else {
                debugPrint('else part 2');
                if (value.vpaListResponse.data != null || value.vpaListResponse.data!.isNotEmpty) {
                  debugPrint('round if part 1');
                  if (!value.container1 && !value.isListItemSelected) {
                    debugPrint('round if part 2');
                    value.showErrorBorder(true);
                  } else {
                    debugPrint('second last else');
                    value.showErrorBorder(false);
                    if (value.isListItemSelected) {
                      debugPrint('round if part 3');
                      if (!value.isPaymentInitiateLoader) {
                        debugPrint('round if part 4');
                        debugPrint(value.selectedIndex.toString());
                        if(value.selectedIndex!=-1){
                          value
                              .paymentInitiate(
                              orderId: widget.orderId,
                              upiId: value.vpaListResponse.data?[value.selectedIndex].vpaAddress ?? '',
                              paymentRequestType: 'CollectRequest')
                              .then((paymentInitiateResponse) {
                            if (paymentInitiateResponse.status! &&
                                paymentInitiateResponse.data!.orderId != null) {
                              CustomNavigation.push(PaymentInstructionPage(
                                  upiId: value.vpaListResponse.data?[value.selectedIndex].vpaAddress ?? '',
                                  orderId: widget.orderId));
                            } else {
                              commonSnackBar('Something went wrong');
}
                            }
                          );
                        }else{
                          value.showErrorBorder(true);
                        }
                      }
                    } else {
                      debugPrint('round else part 1');
                      showIntentBottomSheet(value);
                    }
                  }
                } else {
                  debugPrint('outer');
                }
              }
              MixPanel.mixpanelTrack('place order', true, 'upi screen', extraData: {'purchased': true});
            },
            child: Padding(
              padding: EdgeInsets.only(left: 24.sp, right: 24.sp, bottom: 15),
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
                            '${AppLocalizations.of(context)!.transfer} ₹${widget.amount}',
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
          SizedBox(height: 10.sp),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(AppLocalizations.of(context)!.powered_by,
                style: textTheme().titleMedium?.copyWith(
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    fontSize: 12.sp,
                    height: 0,
                    fontWeight: FontWeight.w400)),
            SizedBox(width: 8.sp),
            SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_yes_bank_logo_svg),
          ]),
        ],
      ),
    );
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
