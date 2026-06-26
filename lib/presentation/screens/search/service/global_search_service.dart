import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/presentation/screens/search/model/recently_viewed_response.dart';
import 'package:mf_flutter/presentation/screens/search/model/search_filter_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class GlobalSearchSC {
  Dio? dio;
  GlobalSearchSC({this.dio});
  Future<GlobalSearchResponse> globalSearchApi(
      {required String query,
      required String page,
      required String pageSize,
      required bool sort,
      required String sectorUrl,
      required String riskUrl,
      required String sortKeyUrl,
      required String sortOrderUrl,
      required bool isRisk}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get(query.isEmpty
          ? //&sort=true&sort_key=ExpenseRatio&sort_order=asc
          '${Constants.baseAaiUrl}v2/rkd/search_company/?page=$page&page_size=$pageSize&trade_type=common&assets=MF&query_string=*&risk=$isRisk&sort=$sort$sectorUrl$riskUrl$sortOrderUrl$sortKeyUrl'
          : '${Constants.baseAaiUrl}v2/rkd/search_company/?page=$page&page_size=$pageSize&trade_type=common&assets=MF&query_string=$query&risk=$isRisk&sort=$sort$sectorUrl$riskUrl$sortOrderUrl$sortKeyUrl');
      return GlobalSearchResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<SearchFilterResponse> filterSearchApi({required String type}) async {
    final prefixUrl = "${Constants.baseAaiUrl}v1/get_filter_sort_values/";
    String url = (type.isNotEmpty) ? "$prefixUrl?search_type=${type.trim()}" : prefixUrl;
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get(url);
      return SearchFilterResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<RecentlyViewedResponse> recentlyViewedApi(String page, String pageSize) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAruUrl}v2/recent_items/?ins_type=MF&";
      final getData = await dio.get("${url}page=$page&page_size=$pageSize");
      return RecentlyViewedResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
