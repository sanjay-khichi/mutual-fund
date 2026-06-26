import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/advanced_ratio_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_graph_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_news_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_research_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_holding_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/instruments_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/research_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_calculator_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/return_chart_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/sector_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_news_service.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_overview_service.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_research_service.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_return_service.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_service.dart';
import 'package:mocktail/mocktail.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  late FundDetailSC fundDetailSC;
  late FundDetailOverViewSC fundDetailOverViewSC;
  late FundDetailReturnSC fundDetailReturnSC;
  late FundDetailResearchSC fundDetailResearchSC;
  late FundDetailNewsSC fundDetailNewsSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    fundDetailSC = FundDetailSC(dio: mockDioClient);
    fundDetailOverViewSC = FundDetailOverViewSC(dio: mockDioClient);
    fundDetailReturnSC = FundDetailReturnSC(dio: mockDioClient);
    fundDetailResearchSC = FundDetailResearchSC(dio: mockDioClient);
    fundDetailNewsSC = FundDetailNewsSC(dio: mockDioClient);
  });

  group('Fund detail API Tests', () {
    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": FundDetailGraphResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailSC.fundDetailGraphApi(
            periodVal: 'W',
            period: '1',
            appreciateId: '527ddbdd-52c9-4349-8a47-71386154d8a7',
            companyIdType: 'appreciate_id');
        debugPrint("===========fundDetailGraphApi=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure for fundDetailGraphApi',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        debugPrint("===========failure fundDetailGraphApi=========result");
        expect(
          () async {
            await fundDetailSC.fundDetailGraphApi(
                periodVal: 'W',
                period: '1',
                appreciateId: '527ddbdd-52c9-4349-8a47-71386154d8',
                companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    ///********************** OverView ************************///

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "", "data": FundDetailOverviewModel().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailOverViewSC.fundDetailOverviewApi(
            appreciateId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyType: 'appreciate_id');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, '');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailOverViewSC.fundDetailOverviewApi(
                appreciateId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    ///********************** Return ************************///

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "", "data": FundReturnChartResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailReturnSC.fetchReturnChartApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyIdType: 'appreciate_id');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, '');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailReturnSC.fetchReturnChartApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": ReturnCalculatorResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailReturnSC.fundDetailReturnApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7',
            companyIdType: 'appreciate_id',
            investmentAmount: '5000',
            period: '1');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailReturnSC.fundDetailReturnApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7',
                companyIdType: 'appreciate_id',
                investmentAmount: '5000',
                period: '1');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    ///********************** Research ************************///

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": ResearchResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailResearchSC.researchApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyIdType: 'appreciate_id');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailResearchSC.researchApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": AdvanceRatioResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailResearchSC.advancedRatioApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyIdType: 'appreciate_id');
        debugPrint("===========test=========result");
        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailResearchSC.advancedRatioApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": InstrumentsResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailResearchSC.debtInstrumentsApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyIdType: 'appreciate_id');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailResearchSC.debtInstrumentsApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": SectorResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailResearchSC.sectorDetailApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyIdType: 'appreciate_id');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailResearchSC.sectorDetailApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": FundHoldingResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailResearchSC.fundHoldingApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7',
            companyIdType: 'appreciate_id',
            assetType: 'equity');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailResearchSC.fundHoldingApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a',
                companyIdType: 'appreciate_id',
                assetType: 'equity');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": FundDetailResearchResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailResearchSC.fundDetailResearchApi(
            companyId: '527ddbdd-52c9-4349-8a47-71386154d8a7', companyIdType: 'appreciate_id');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailResearchSC.fundDetailResearchApi(
                companyId: '527ddbdd-52c9-4349-8a47-71386154d8a', companyIdType: 'appreciate_id');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": FundDetailNewsResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailNewsSC.getNewsApi(pageSize: '1', record: '10');
        debugPrint("===========test=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailNewsSC.getNewsApi(pageSize: '1', record: '10');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    /*test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": NewsDetailResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await fundDetailNewsSC.newsDetailApi(id: '20');
        debugPrint("===========test newsDetailApi =========");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );*/

    test(
      'Should throw DioError on API call failure',
      () async {
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );
        expect(
          () async {
            await fundDetailNewsSC.newsDetailApi(id: '20');
          },
          throwsA(isA<DioException>()),
        );
      },
    );

    tearDown(() {
      reset(mockDioClient);
    });
  });
}
