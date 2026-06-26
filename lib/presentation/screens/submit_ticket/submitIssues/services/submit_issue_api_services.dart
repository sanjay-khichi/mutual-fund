 import 'package:dio/dio.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/models/create_support_ticket.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/models/issue_list_response_model.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/models/submit_issue_info.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';

class SubmitIssuesApiServices {
  Dio? dio;

  SubmitIssuesApiServices({this.dio});

  Future<IssueTypesResponseModel> getSubmitIssueList() async {
    //showLoader();
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseSifiUrl}/v1/issue-types/?pageNumber=1&pageSize=1000'); //change url
      //closeLoader();
      return IssueTypesResponseModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

 Future<CreateIssueResponse> createSupportTicket(Map<String, dynamic> queryParams) async {

    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseSifiUrl}/v1/support-issues?$queryParams'); //change url
      return CreateIssueResponse.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }

  Future<SupportInfoModel> getSupportInfo() async {
    Dio dio = this.dio == null ? await getAppInterceptor() : this.dio!;
    try {
      final getData = await dio.get('${Constants.baseSifiUrl}/v1/issue-types/info'); //change url
      return SupportInfoModel.fromJson(getData.data);
    } on DioException {
      rethrow;
    }
  }


}
