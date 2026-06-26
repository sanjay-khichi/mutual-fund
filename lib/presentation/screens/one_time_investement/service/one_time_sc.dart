import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import '../model/fund_detail_response.dart';
import '../model/one_time_response.dart';
import '../model/year_wise_return_model.dart';

class OneTimeSC {
  Dio? dio;

  OneTimeSC({this.dio});

  Future<OneTimeResponseModel> checkOutOneTimeSC(Map<String, dynamic> payload) async {
    showLoader();
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.post('${Constants.baseAomUrl}/v2/order/checkout/', data: payload);
      closeLoader();
      return OneTimeResponseModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<YearWiseReturnModel> yearWiseReturnSC(String companyId, String companyIdType) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get(
          "${Constants.baseAaiUrl}v1/mf/get_year_wise_returns/?companyId=$companyId&companyIdType=$companyIdType");
      return YearWiseReturnModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<FundDetailResponse> getFundDetailsSC(String appreciateId) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio
          .get('${Constants.baseNomineeUrl}v1/fund_scheme_list/get_fund_scheme_list/?id=$appreciateId');
      return FundDetailResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
