import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/year_wise_return_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/service/one_time_sc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  SharedPreferences.setMockInitialValues({});
  late OneTimeSC oneTimeCheckOutSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    oneTimeCheckOutSC = OneTimeSC(dio: mockDioClient);
  });

  group('One time api tests', () {
    ///********************** Year wise return ************************///
    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": YearWiseReturnModel().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response =
            await oneTimeCheckOutSC.yearWiseReturnSC("1cfea60b-921d-41a2-8670-3c0e8f6bf361", "appreciate_id");
        debugPrint("===========yearWiseReturn Api=========result");
        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        // Mocking Dio's response to throw an exception
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );

        // Triggering the API call and catching the exception
        expect(
          () async {
            await oneTimeCheckOutSC.yearWiseReturnSC("1cfea60b-921d-41a2-8670-3c0e8f6bf361", "appreciate_id");
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    ///********************** get Fund Details ************************///
    test(
      'Should return a valid response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": YearWiseReturnModel().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await oneTimeCheckOutSC.getFundDetailsSC("b7b9788e-37f8-4e64-8692-04170da072ed");
        debugPrint("===========get Fund Details Api=========result");

        expect(response.status, true);
        expect(response.message, 'success');
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        // Mocking Dio's response to throw an exception
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );

        // Triggering the API call and catching the exception
        expect(
          () async {
            await oneTimeCheckOutSC.getFundDetailsSC("b7b9788e-37f8-4e64-8692-04170da072ed");
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    tearDown(() {
      reset(mockDioClient);
    });
  });
}
