import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_graph_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/get_activity_data_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class FundDetailSC {
  final Dio? dio;

  FundDetailSC({this.dio});

  Future<FundDetailGraphResponse> fundDetailGraphApi(
      {required String periodVal,
      required String period,
      required String appreciateId,
      required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get(
          '${Constants.baseAaiUrl}v1/fund_graph_details/?period=$period&periodval=$periodVal&companyId=$appreciateId&companyIdType=$companyIdType');
      return FundDetailGraphResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    } on SocketException {
      rethrow;
    }
  }

  Future<GetActivityDataResponse> getActivityDataApi({required String appreciateId}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData =
          await dio.get('${Constants.baseAmfUrl}v1/fund/get_mutual_fund_details/?scheme_id=$appreciateId');
      return GetActivityDataResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<FundDetailOverviewModel> fundDetailOverviewApi(
      {required String appreciateId, required String companyType, Dio? dio}) async {
    dio = await getAppInterceptor();
    try {
      final url = "${Constants.baseAaiUrl}v1/fund_details_master/?";
      final getData = await dio.get('${url}companyId=$appreciateId&companyIdType=$companyType&useCache=true');
      return FundDetailOverviewModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<FundDataResponse> fundDataApi(
      {required String appreciateId, required String companyType, Dio? dio}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url =
          "${Constants.baseAaiUrl}v1/mf/get_scheme_details/?companyId=$appreciateId&companyIdType=$companyType";
      final getData = await dio.get(url);
      return FundDataResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
