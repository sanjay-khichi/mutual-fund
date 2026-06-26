import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/add_upi_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/submitted_detail.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/transacion_error_page.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

class PollingScreen extends StatefulWidget {
  final String orderId;

  const PollingScreen({super.key, required this.orderId});

  @override
  State<PollingScreen> createState() => _PollingScreenState();
}

class _PollingScreenState extends State<PollingScreen> {
  late AddUpiVm addUpiVm;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    addUpiVm = AddUpiVm();
    startApiCalls();
  }

  void startApiCalls() {
    const duration = Duration(seconds: 10);
    _timer = Timer.periodic(duration, (Timer t) {
      addUpiVm.fetchPaymentStatusCallbackApi(orderId: widget.orderId).then((value) {
        print("======value.data!.statusMessage!.toLowerCase()===");
        print(value.toJson());
          if (value.data?.transactionErrorType == "success") {
            CustomNavigation.pushNamed(InvestmentSubmittedPage(value: value));
            _timer.cancel();
          }else{
            CustomNavigation.pushNamed(TransactionErrorPage(
                title: 'Something Went\nWrong',
                msg: ' Your one time order of ₹${value.data?.amountObject?.amount ?? ''} could not be processed. Please try again after some time.'));
            _timer.cancel();
          }

      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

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
        body: Center(
            child: Lottie.asset(Assets.packages_mf_flutter_icons_lottie_loader_coin_appreciate_json,
                fit: BoxFit.fill, width: MediaQuery.sizeOf(context).width)),
      ),
    );
  }
}
