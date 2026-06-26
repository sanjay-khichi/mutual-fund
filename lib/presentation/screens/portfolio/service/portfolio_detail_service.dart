import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/all_transaction_list_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_detail_resp.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class PortfolioDetailSC {
  final Dio? dio;

  PortfolioDetailSC({this.dio});

  Future<AllTransactionListResponse> getOrderListDataApi(
      {required Map<String, Object> requestData, Dio? dio}) async {
    print("======requestData=======");
    print(requestData);
    dio = await getAppInterceptor();
    dio.interceptors.add(PrettyDioLogger());
    try {
      final getData = await dio.post('${Constants.baseAomUrl}v4/order/list/',
          data: requestData
      );
      return AllTransactionListResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<WithdrawDetail> getWithdrawDetailsSC(String appreciateId) async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseNomineeMFUrl}v1/fund/get_mutual_fund_details/?mf_id=$appreciateId&output_details=withdrawal_details');
      return WithdrawDetail.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }
}
