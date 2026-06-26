import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/order_detail_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/order_filter_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_my_mutual_fund_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_oneday_daily_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class PortfolioSC {
  final Dio? dio;

  PortfolioSC({this.dio});

  Future<PortfolioOneDayDailyResponse> getPortfolioApi({required String mfId, Dio? dio}) async {
    print("=========mfId=====");
    print(mfId);
    dio = await getAppInterceptor();
    try {
      dio.interceptors.add(PrettyDioLogger());
      final getData =
          await dio.get('${Constants.baseAomUrl}v1/portfolio_details/get_portfolio_details/?mf_id=$mfId');
      print(getData.data);
      return PortfolioOneDayDailyResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<PortfolioMyMutualFundResponse> getMyMutualFundDataApi({required int page, Dio? dio}) async {
    dio = await getAppInterceptor();
    try {
      var data = json.encode({"page": page, "page_size": 10});
      final getData = await dio.post("${Constants.baseAmfUrl}v1/funds/list_mutual_funds/", data: data);
      return PortfolioMyMutualFundResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<OrderDetailResponse> getOrderDetailApi({Dio? dio, required String orderId}) async {
    dio = await getAppInterceptor();
    try {
      dio.interceptors.add(PrettyDioLogger());
      final getData = await dio
          .get("${Constants.baseAomUrl}v2/order/details/?order_id=$orderId&timezone=Asia%2FKolkata");
      return OrderDetailResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<OrderFilterResponse> getOrderFilterApi({Dio? dio}) async {
    //baseAusUrl
    dio = await getAppInterceptor();
    dio.interceptors.add(PrettyDioLogger(requestBody: true));
    try {
      final getData = await dio.get(
          '${Constants.baseAusUrl}v1/order_status/list/?message_categorization=mutual_funds');
      return OrderFilterResponse.fromJson(getData.data);
    } on DioException catch(e){
      throw e;
    }
  }
}
