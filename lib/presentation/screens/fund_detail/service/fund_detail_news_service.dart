import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_news_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/news_detail_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class FundDetailNewsSC {
  final Dio? dio;

  FundDetailNewsSC({this.dio});

  Future<FundDetailNewsResponse> getNewsApi({required String pageSize, required String record}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_news/?";
      final getData = await dio.get('${url}page_size=$pageSize&record=$record');
      return FundDetailNewsResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<NewsDetailResponse> newsDetailApi({required String id}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final url = "${Constants.baseAaiUrl}v1/get_news_story/?";
      final getData = await dio.get('${url}sno=$id');
      return NewsDetailResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
