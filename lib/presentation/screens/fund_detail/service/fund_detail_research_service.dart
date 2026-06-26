import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/advanced_ratio_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_research_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_holding_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/instruments_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/research_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/sector_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class FundDetailResearchSC {
  final Dio? dio;

  FundDetailResearchSC({this.dio});

  Future<ResearchResponse> researchApi({required String companyId, required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_research_api/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType&useCache=true');
      return ResearchResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<FundDetailResearchResponse> fundDetailResearchApi(
      {required String companyId, required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_scheme_assets/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType');
      return FundDetailResearchResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<FundHoldingResponse> fundHoldingApi(
      {required String companyId, required String companyIdType, required String assetType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_fund_holdings/?";
      final getData =
          await dio.get('${url}asset=$assetType&companyId=$companyId&companyIdType=$companyIdType');
      return FundHoldingResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<SectorResponse> sectorDetailApi({required String companyId, required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_sector_details/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType');
      return SectorResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<InstrumentsResponse> debtInstrumentsApi(
      {required String companyId, required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_debt_instruments/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType');
      return InstrumentsResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<AdvanceRatioResponse> advancedRatioApi(
      {required String companyId, required String companyIdType}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_advanced_ratio/?";
      final getData = await dio.get('${url}companyId=$companyId&companyIdType=$companyIdType');
      return AdvanceRatioResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
