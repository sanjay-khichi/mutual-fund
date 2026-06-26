import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/bank_details/model/bank_list_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class BankListSC{
  final Dio? dio;

  BankListSC({this.dio});


  Future<BankListResponse> getAllBankListApi({Dio? dio})async{
    dio = await getAppInterceptor();
    try{
      final getData = await dio.get("${Constants.baseAmfUrl}v1/bank_account/");
      print("--------------getAllBankListApi------------");
      log(getData.toString());
      return BankListResponse.fromJson(getData.data);
    }on DioException {
      rethrow;
    }

  }
}