import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_calculator_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_chart_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_year_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class FundDetailReturnSC {
  final Dio? dio;

  FundDetailReturnSC({this.dio});

  Future<ReturnCalculatorResponse> fundDetailReturnApi(
      {required String companyId,
      required String companyIdType,
      required String investmentAmount,
      required String period}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_calculated_returns/?";
      final getData = await dio.get(
          '${url}investment_amount=$investmentAmount&period=$period&companyId=$companyId&companyIdType=$companyIdType');
      return ReturnCalculatorResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<FundReturnChartResponse> fetchReturnChartApi(
      {required String companyId, required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/fund_returns_master/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType');
      return FundReturnChartResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<ReturnYearModelResponse> fetchReturnYearListApi(
      {required String companyId, required String companyIdType}) async {
    Dio dio = await getAppInterceptor();
    try {
      final url = "${Constants.baseAaiUrl}v1/mf/get_list_of _return/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType');
      return ReturnYearModelResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
