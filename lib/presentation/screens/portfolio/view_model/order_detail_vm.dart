import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/order_detail_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_service.dart';

class OrderDetailProvider extends ChangeNotifier {
  PortfolioSC portfolioSC = PortfolioSC();

  OrderDetailResponse? orderDetailResponse;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> getOrderDetailData({required String orderId}) async {
    _isLoading = true;
    try {
      OrderDetailResponse response = await portfolioSC.getOrderDetailApi(orderId: orderId);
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
