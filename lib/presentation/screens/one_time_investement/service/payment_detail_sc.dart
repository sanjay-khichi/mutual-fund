import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/status_callback_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class PaymentDetailSC {
  Dio? dio;
  PaymentDetailSC({this.dio});

  Future<StatusCallBackResponse> getPaymentDetailSC(String orderId) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    Map<String, dynamic> items = {'order_id': orderId};
    try {
      final getData = await dio.post(Constants.paymentStatusUrl, data: json.encode(items));
      return StatusCallBackResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
