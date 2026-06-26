import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/country_list_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/country_update_model.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class CountryBirthSC {
  Dio? dio;
  CountryBirthSC({this.dio});
  Future<CountryListModel> countryBirthSC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get("${Constants.baseAusUrl}v1/country_of_birth");
      return CountryListModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<CountryUpdateResponseModel> updateCountryBirthSC(String country) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData = await dio
          .put("${Constants.baseAusUrl}v1/country_of_birth_update/", data: {"country_of_birth": country});
      closeLoader();

      return CountryUpdateResponseModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }
}
