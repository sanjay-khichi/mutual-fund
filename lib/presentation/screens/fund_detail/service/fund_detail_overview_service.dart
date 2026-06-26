import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class FundDetailOverViewSC {
  final Dio? dio;

  FundDetailOverViewSC({this.dio});

  Future<FundDetailOverviewModel> fundDetailOverviewApi(
      {required String appreciateId, required String companyType, Dio? dio}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;

    try {
      final url = "${Constants.baseAaiUrl}v1/fund_details_master/?";
      final getData = await dio.get('${url}companyId=$appreciateId&companyIdType=$companyType&useCache=true');

      return FundDetailOverviewModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
