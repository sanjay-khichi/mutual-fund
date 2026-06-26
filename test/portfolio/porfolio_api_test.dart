import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/portfolio/model/portfolio_oneday_daily_response.dart';
import 'package:mf_flutter/presentation/screens/portfolio/service/portfolio_service.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  SharedPreferences.setMockInitialValues({});
  late PortfolioSC portfolioSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    portfolioSC = PortfolioSC(dio: mockDioClient);
  });

  group('Portfolio API Tests', () {
    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": PortfolioOneDayDailyResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await portfolioSC.getPortfolioApi(mfId: '');
        debugPrint("===========portfolio Api=========result");
        //debugPrint("portfolio${response.toJson()}");
        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    tearDown(() {
      reset(mockDioClient);
    });
  });
}
