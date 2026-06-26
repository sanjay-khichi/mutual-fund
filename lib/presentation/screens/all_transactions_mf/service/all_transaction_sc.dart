import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/all_transaction_list_response.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/mutual_fund_list.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class AllTransactionSC{
  final Dio? dio;

  AllTransactionSC({this.dio});


  Future<MyMutualFundResponse> getMyMutualFundDataApi({required int page, Dio? dio}) async {
    dio = await getAppInterceptor();
    try {
      var data = json.encode({"page": page, "page_size": 10});
      final getData = await dio.post("${Constants.baseAmfUrl}v1/funds/list_mutual_funds/", data: data);
      return MyMutualFundResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<AllTransactionListResponse> getOrderListDataApi(
      {required Map<String, Object> requestData, Dio? dio}) async {
    dio = await getAppInterceptor();
    try {
      final getData = await dio.post('${Constants.baseAomUrl}v4/order/list/',
          data: requestData
      );
      return AllTransactionListResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}