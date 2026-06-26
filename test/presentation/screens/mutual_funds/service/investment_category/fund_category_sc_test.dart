import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/fund_category_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/fund_category_sc.dart';
import 'package:mocktail/mocktail.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  late FundCategorySC fundCategorySC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    fundCategorySC = FundCategorySC(dio: mockDioClient); // Pass the mock Dio instance
  });

  group('Fund Category API Tests', () {
    test(
      'Should return a valid response when API call is successful',
      () async {
        // Mocking Dio's response when the get method is called
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": FundCategoryModel().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });

        // Triggering the API call and getting the response
        final response = await fundCategorySC.fundCategorySC();

        // Assertions - Verify specific fields/values in the response
        expect(response.status, true);
        expect(response.message, 'success');
        // Add more assertions based on the expected structure of the response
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
            await fundCategorySC.fundCategorySC();
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    // Add more test cases for error scenarios if applicable

    tearDown(() {
      // Clear mock Dio instance and reset
      reset(mockDioClient);
    });
  });
}
