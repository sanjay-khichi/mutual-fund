import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/fund_detail_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/order_detail_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_create_otp_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class WithdrawMoneySC {
  Dio? dio;

  WithdrawMoneySC({this.dio});

  Future<FundDetailResponse> getFundDetailsSC(String appreciateId) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseAmfUrl}v1/fund_scheme_list/get_fund_scheme_list/?id=$appreciateId');
      return FundDetailResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<WithDrawOtpResponseModel> checkWithdrawSC(Map<String, dynamic> payload) async {
    showLoader();
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData =
      await dio.post('${Constants.baseAomUrl}/v2/order/checkout/', data: payload);
      closeLoader();
      return WithDrawOtpResponseModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<OrderDetailResponse> getOrderDetailApi({Dio? dio, required String orderId}) async {
    dio = await getAppInterceptor();
    try {
      final getData = await dio.get(
          "${Constants.baseAomUrl}v2/order/details/?order_id=$orderId&timezone=Asia%2FKolkata");
      return OrderDetailResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }


}