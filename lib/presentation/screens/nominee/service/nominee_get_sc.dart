import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/pre_filled_nominee_model.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/relation_list_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import '../model/create_otp_nominee_resp.dart';

class NomineeSC {
  Dio? dio;
  NomineeSC({this.dio});

  Future<NomineeListModel> relationsListGetSC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseAusUrl}/v1/relationship_list');
      return NomineeListModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<AddGetNomineeResponse> getNomineeListSC(String mfId) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio
          .get('${Constants.baseNomineeUrl}/v1/nominee_details/create_update_nominee_details/?mf_id=$mfId');
      return AddGetNomineeResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<AddGetNomineeResponse> addNomineeSC(Map<String, dynamic> json) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData = await dio
          .post('${Constants.baseNomineeUrl}/v1/nominee_details/create_update_nominee_details/', data: json);
      closeLoader();
      return AddGetNomineeResponse.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<CreateOtpNomineeResp> createOTPSC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData = await dio.post(
          '${Constants.baseNomineeUrl}/v1/nominee_details/create_update_nominee_details/',
          data: {"step": "create_otp"});
      closeLoader();
      return CreateOtpNomineeResp.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<PrefilledNominee> preFilledNomineeGetSC() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseAusUrl}v1/user_info_preview/');
      return PrefilledNominee.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
