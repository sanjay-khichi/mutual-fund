import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/status_callback_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/service/payment_detail_sc.dart';

class SubmittedPaymentVM extends ChangeNotifier {
  PaymentDetailSC paymentDetailSC = PaymentDetailSC();
  Data? data;
  bool isLoading = false;

  void fetchPaymentDetail(String orderId) async {
    isLoading = true;
    StatusCallBackResponse response = await paymentDetailSC.getPaymentDetailSC(orderId);
    if (response.status ?? false) {
      data = response.data;
      notifyListeners();
    }
    isLoading = false;
  }
}
