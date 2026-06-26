import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/order_detail_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/service/withdraw_money_sc.dart';

class OrderDetailProvider extends ChangeNotifier {
  WithdrawMoneySC withdrawMoneySC = WithdrawMoneySC();

  OrderDetailResponse? orderDetailResponse;

  bool _isLoading = false;

  get isLoading => _isLoading;

  Future<void> getOrderDetailData({required String orderId}) async {
    _isLoading = true;
    try {
      OrderDetailResponse response = await withdrawMoneySC.getOrderDetailApi(orderId: orderId);
      if (response.status == true) {
        _isLoading = false;
        orderDetailResponse = response;
      } else {
        _isLoading = false;
      }
    } on Exception {
      orderDetailResponse = OrderDetailResponse();
      _isLoading = false;
    }
    notifyListeners();
  }
}
