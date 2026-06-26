import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_initiate_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_request_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_status_callback_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/status_callback_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/vpa_list_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/vpa_validate_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class AddUpiSC {
  Dio? dio;

  AddUpiSC({this.dio});

  Future<VpaListResponse> getVpaList() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseAusUrl}v1/user_vpa?sort_order=desc');
      return VpaListResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<VpaValidateResponse> validateVpaApi({var requestData}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.post('${Constants.baseAusUrl}v1/validate_mandate_vpa/', data: requestData);
      return VpaValidateResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<PaymentInitiateResponse> paymentInitiateApi({var requestData}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.post('${Constants.basePaymentUrl}v1/payment/initiate_billdesk_payment/',
          data: requestData);
      return PaymentInitiateResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<StatusCallBackResponse> statusCallBackApi({required var requestData}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.post('${Constants.basePaymentUrl}v1/payment/get_billdesk_payment_status/',
          data: requestData);
      return StatusCallBackResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
  Future<PaymentStatusCallBackModel> paymentStatusCallBackApi({required String orderId}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    dio.interceptors.add(PrettyDioLogger());
    try {
      final getData = await dio.get('${Constants.baseAomUrl}v1/mutual_fund/payment/$orderId/');
      return PaymentStatusCallBackModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<PaymentRequestModel> paymentRequest({required String orderId,required String bankId}) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    dio.interceptors.add(PrettyDioLogger(requestHeader: true));
    try {
      final getData = await dio.post('${Constants.baseAomUrl}v1/mutual_fund/payment/',
        data: {
          "order_id": orderId,
          "bank_id": bankId,
        }
      );
      return PaymentRequestModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }


}
