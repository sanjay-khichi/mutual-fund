import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';

class PopularFundsSC {
  Dio? dio;
  PopularFundsSC({this.dio});
  Future<GlobalSearchResponse> popularFundsSC(int page, String sector) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get(
          "${Constants.baseAaiUrl}v2/rkd/search_company/?trade_type=common&page=$page&page_size=10&assets=MF&query_string=*&sectors=$sector&sort=true&sort_key=Y3Return&sort_order=desc");

      return GlobalSearchResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
