import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/bank_details/model/fetch_bank_details_response.dart';
import 'package:mf_flutter/presentation/screens/bank_details/model/verify_bank_response.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class AddBankDetailsSC{
  final Dio? dio;

  AddBankDetailsSC({this.dio});


  Future<FetchBankDetailsResponse> getFetchBankDetails(String? ifscCode) async{
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try{
      final getData = await dio.get("${Constants.baseAusUrl}v2/banks_details/?ifsc_code=$ifscCode");
      print("--------------getFetchBankDetails------------");
      print(getData);
      return FetchBankDetailsResponse.fromJson(getData.data);
    }on DioException {
      rethrow;
    }
  }


  Future<VerifyBankResponse> getVerifyBankDetails(Map<String, dynamic> data)async{
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try{
      final getData = await dio.post("${Constants.baseAmfUrl}v1/add_bank_account/",
         data : data,
      // options: Options(headers: {
      //    'secret-key': 'QW9619JI86C3CD2D1ZZ163B9E43BB' ,
      //   'user-id': '0a16a48c-bc8f-46ca-a961-4ccd52c14b15'
      // })
      );
      print("--------------getVerifyBankDetails------------");
      print(getData);
      return VerifyBankResponse.fromJson(getData.data);
    }on DioException {
      rethrow;
    }
  }


}

// 'https://appreciate-user-services.pacewisdom.in/v2/banks_details/?ifsc_code=YESB0000002' \