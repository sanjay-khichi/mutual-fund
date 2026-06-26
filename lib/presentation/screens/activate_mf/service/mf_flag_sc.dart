import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/mf_flag_model.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class MfFlagSC {
  Future<MFFlagModel> mfFlagSC() async {
    Dio dio = await getAppInterceptor();
    // dio.interceptors.add(PrettyDioLogger());
    try {
      final getData = await dio.get('${Constants.baseAusUrl}v1/mutual_fund/get/mf/flags/');

      return MFFlagModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
