import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/watch_list_sc.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mocktail/mocktail.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  Config.appFlavor = Flavor.UAT;
  late WatchListSC watchListSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    watchListSC = WatchListSC(dio: mockDioClient); // Pass the mock Dio instance
  });

  group('Add Watch   API Tests', () {
    test(
      'Should return a valid response when API call is successful',
      () async {
        // Mocking Dio's response when the get method is called
        when(() => mockDioClient.post(any())).thenAnswer((_) async {
          return Response(
            data: {
              "status": true,
              "message": "success",
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
//ins_type=MF&page=1&page_size=100&sort=false&risk=true&sort=true&sectors=Growth%20mutual%20funds&sectors=Mid%20cap%20mutual%20funds&risk_value=balanced&sort_order=asc&sort_key=ExpenseRatio
        // Triggering the API call and getting the response
        final response = await watchListSC.addWatchListSC("80f4327f-a4ac-43ca-bd65-96a3e5ac23c6");

        // Assertions - Verify specific fields/values in the response
        expect(response.status, true);
        expect(response.type, 'success_message');
        // Add more assertions based on the expected structure of the response
      },
    );

    test(
      'Should throw DioError on API call failure',
      () async {
        // Mocking Dio's response to throw an exception
        when(() => mockDioClient.post(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );

        // Triggering the API call and catching the exception
        expect(
          () async {
            await watchListSC.addWatchListSC("8f4327f-a4ac-43ca-bd65-96a3e5ac23c6");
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
