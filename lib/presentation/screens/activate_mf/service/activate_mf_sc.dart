import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/activate_mf_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/digilocker_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/digilocker_response_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/esign_response_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/esign_response_status_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/redirected_to_dl_view.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:dio/dio.dart' as dio_upload;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class ActivateMfSC {
  Future<ActivateMfModel> activateMfSC() async {
    Dio dio = await getAppInterceptor();
    try {
      CustomNavigation.push( RedirectedToDlView(
        title: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.chek_kyc_status,
        subTitle: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.chek_kyc_status_sub_title,
        isKychCheck: true,
      ));
      // showLoader();
      //dio.interceptors.add(PrettyDioLogger());
      final getData = await dio.post('${Constants.baseAusUrl}v1/mutual_fund/activate_mf_account/');
      print("-------getData-------");
      print(getData);
      closeLoader();
     // return ActivateMfModel.fromJson(getData.data);
      if (getData.data["status"] == false) {
        print("====yes");
        print(getData.data["error_status"]["error_code"]);
        return ActivateMfModel(
            message: getData.data["message"], type: "custom_error", status: getData.data["status"],errorStatus: ErrorStatus(errorCode: getData.data["error_status"]["error_code"]));
      } else {
        return ActivateMfModel.fromJson(getData.data);
      }
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<dynamic> uploadSelfieSC(dio_upload.FormData photoUpload) async {
    Dio dio = await getAppInterceptor();
    try {
      showLoader();
      final getData = await dio.post('${Constants.baseAusUrl}v1/mutual_fund/mf_kyc/document_upload/',
          options: Options(headers: {
            "Content-Type": "multipart/form-data",
          }),
          data: photoUpload);

      closeLoader();
      return getData.data;
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<dynamic> uploadSignatureSC(dio_upload.FormData documentUpload) async {
    Dio dio = await getAppInterceptor();
    try {
      showLoader();
      final getData = await dio.post('${Constants.baseAusUrl}v1/mutual_fund/mf_kyc/document_upload/',
          options: Options(headers: {
            "Content-Type": "multipart/form-data",
          }),
          data: documentUpload);

      closeLoader();
      return getData.data;
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<DigiLockerUrlModel> digilockerUrlSC() async {
    Dio dio = await getAppInterceptor();
    dio.interceptors.add(PrettyDioLogger());
    try {
      final getData = await dio.post(
        '${Constants.baseAusUrl}v1/mutual_fund/mf_kyc/create_digi_locker_url/',
      );
      print(getData.data["status"]);
      if (getData.data["status"] == false) {
        return DigiLockerUrlModel(
            message: getData.data["message"], type: "custom_error", status: getData.data["status"],errorStatus: ErrorStatus(errorCode: getData.data["error_status"]["error_code"]));
      } else {
        return DigiLockerUrlModel.fromJson(getData.data);
      }
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<DigilockerStatusResponseModel> digilockerStatusSC({required String identityDocument}) async {
    Dio dio = await getAppInterceptor();
    //dio.interceptors.add(PrettyDioLogger());
    try {
      final getData = await dio.get(
          '${Constants.baseAusUrl}v1/mutual_fund/mf_kyc/get_identity_status/?identity_id=$identityDocument');
      return DigilockerStatusResponseModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<ESignStatusResponseModel> eSignStatusSC({required String esign}) async {
    Dio dio = await getAppInterceptor();
    //dio.interceptors.add(PrettyDioLogger());
    try {
      final getData =
          await dio.get('${Constants.baseAusUrl}v1/mutual_fund/get_create/esign/?esign_id=$esign');

      return ESignStatusResponseModel.fromJson(getData.data);
    } on DioException {
      closeLoader();
      rethrow;
    }
  }

  Future<ESignUrlModel> eSignUrlSC({required String kycRequestId}) async {
    Dio dio = await getAppInterceptor();
    // dio.interceptors.add(PrettyDioLogger());
    try {
      final getData = await dio.post('${Constants.baseAusUrl}v1/mutual_fund/get_create/esign/',
          data: {"kyc_request_id": kycRequestId});
      if (getData.data["status"] == false) {
        return ESignUrlModel(
            message: getData.data["message"], type: "custom_error", status: getData.data["status"],errorStatus: ErrorStatus(errorCode: getData.data["error_status"]["error_code"]));
      } else {
        return ESignUrlModel.fromJson(getData.data);
      }
    } on DioException {
      closeLoader();
      rethrow;
    }
  }
}
