import 'package:dio/dio.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/fund_category_model.dart';

class FundCategorySC {
  Dio? dio;
  FundCategorySC({this.dio});
  Future<FundCategoryModel> fundCategorySC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get("${Constants.baseAaiUrl}v1/fund_category/");
      return FundCategoryModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
