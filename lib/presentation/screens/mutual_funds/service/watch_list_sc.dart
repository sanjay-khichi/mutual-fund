import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/watch_list_add_remove_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/watch_list_model.dart';
import 'package:mf_flutter/presentation/screens/search/model/search_filter_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class WatchListSC {
  Dio? dio;
  WatchListSC({this.dio});
  Future<WatchListModel> watchListSC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get("${Constants.baseAruUrl}v2/watchlist/?ins_type=MF&page=1&page_size=500");

      return WatchListModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<WatchListModel> watchListFiltersSC(
      {required bool sort,
      required String sectorUrl,
      required String riskUrl,
      required String sortKeyUrl,
      required String sortOrderUrl,
      required bool isRisk}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get(
          "${Constants.baseAruUrl}v2/watchlist/?ins_type=MF&page=1&page_size=100&risk=$isRisk&sort=$sort$sectorUrl$riskUrl$sortOrderUrl$sortKeyUrl");

      return WatchListModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<SearchFilterResponse> watchListFilterSC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.post("${Constants.baseAruUrl}v1/mf/filters/?ins_type=MF&page=1&page_size=50");

      return SearchFilterResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<WatchListAddRemoveModel> addWatchListSC(String id) async {
    Dio dio = await getAppInterceptor();
    try {
      final getData = await dio
          .post("${Constants.baseAruUrl}v1/watchlist/addremove/?ins_type=MF", data: {"instrument": id});
      return WatchListAddRemoveModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
