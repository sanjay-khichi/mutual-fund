import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/verify_otp_model.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_response.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import '../../../utils/constants.dart';
import '../../nominee/model/opt_out_resp_model.dart';


class ConfirmSC {
  Dio? dio;

  ConfirmSC({this.dio});

  Future<OneTimeResponseModel> resendOTPSC(Map<String, dynamic> payload) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData = await dio.post('${Constants.baseAOTPmUrl}v1/user/resend_otp/', data: payload);
      closeLoader();
      return OneTimeResponseModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<VerifyOtpModel> verifyOtpSC(Map<String, dynamic> json) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData = await dio.post('${Constants.baseAomUrl}/v2/order/checkout/', data: json);
      closeLoader();
      return VerifyOtpModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<OptOutResponse> optOutFromNomineeSC(String requestId, String otp) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData = await dio.post(
          '${Constants.baseAmfUrl}v1/nominee_details/create_update_nominee_details/',
          data: {'request_id': requestId, 'step': 'confirm_otp', 'opt_out_nominee': true, 'otp': otp});
      closeLoader();
      return OptOutResponse.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<WithdrawDetailModel> withdrawOtpSC(Map<String, dynamic> json) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      showLoader();
      final getData =
      await dio.post('${Constants.baseAomUrl}/v2/order/checkout/', data: json);
      closeLoader();
      return WithdrawDetailModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }
}
