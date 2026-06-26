import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/presentation/screens/search/model/recently_viewed_response.dart';
import 'package:mf_flutter/presentation/screens/search/model/search_filter_response.dart';
import 'package:mf_flutter/presentation/screens/search/service/global_search_service.dart';
import 'package:mocktail/mocktail.dart';
//import 'package:shared_preferences/shared_preferences.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  // SharedPreferences.setMockInitialValues({});
  late GlobalSearchSC globalSearchSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    globalSearchSC = GlobalSearchSC(dio: mockDioClient); // Pass the mock Dio instance
  });

  group('Search API Tests', () {
    test(
      'Should return a valid response when API call is successful',
      () async {
        // Mocking Dio's response when the get method is called
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": GlobalSearchResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });

        // Triggering the API call and getting the response
        final response = await globalSearchSC.globalSearchApi(
          query: "HDFC",
          page: "1",
          pageSize: "10",
          isRisk: false,
          sortOrderUrl: "",
          sortKeyUrl: "",
          sectorUrl: "",
          riskUrl: "",
          sort: false,
        );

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
            await globalSearchSC.globalSearchApi(
              query: "HDFC",
              page: "1",
              pageSize: "10",
              isRisk: false,
              sortOrderUrl: "",
              sortKeyUrl: "",
              sectorUrl: "",
              riskUrl: "",
              sort: false,
            );
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        // Mocking Dio's response when the get method is called
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": SearchFilterResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });

        // Triggering the API call and getting the response
        final response = await globalSearchSC.filterSearchApi(type: "Index funds");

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
            await globalSearchSC.filterSearchApi(type: "Index funds");
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    test(
      'Should return a valid response when API call is successful',
      () async {
        // Mocking Dio's response when the get method is called
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": RecentlyViewedResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });

        // Triggering the API call and getting the response
        final response = await globalSearchSC.recentlyViewedApi("1", "10");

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
            await globalSearchSC.recentlyViewedApi("1", "10");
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
