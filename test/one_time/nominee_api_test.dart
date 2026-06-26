import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/add_nominee_body.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/relation_list_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/service/nominee_get_sc.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  SharedPreferences.setMockInitialValues({});
  late NomineeSC nomineeSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    nomineeSC = NomineeSC(dio: mockDioClient);
  });
  group('Nominee api tests', () {
    ///********************** get relation list of nomiee ************************///
    test(
      'Should return a valid relations List when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": NomineeListModel().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await nomineeSC.relationsListGetSC();
        expect(response.status, true);
      },
    );

    test(
      'relations List Should throw DioError on API call failure',
      () async {
        // Mocking Dio's response to throw an exception
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );

        // Triggering the API call and catching the exception
        expect(
          () async {
            await nomineeSC.relationsListGetSC();
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    ///********************** get prefill nominee ************************///
    test(
      'Should return a valid get prefill nominee when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": NomineeListModel().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await nomineeSC.preFilledNomineeGetSC();
        debugPrint("===========get prefill nominee Api=========result");
        expect(response.status, true);
      },
    );

    test(
      'get prefill nominee Should throw DioError on API call failure',
      () async {
        // Mocking Dio's response to throw an exception
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );

        // Triggering the API call and catching the exception
        expect(
          () async {
            await nomineeSC.preFilledNomineeGetSC();
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    ///********************** get Nominee ************************///
    test(
      'Should return a valid Nominee List response when API call is successful',
      () async {
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {"status": true, "message": "success", "data": AddGetNomineeResponse().data},
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });
        final response = await nomineeSC.getNomineeListSC("");
        expect(response.status, true);
      },
    );

    test(
      'Nominee List Should throw DioError on API call failure',
      () async {
        // Mocking Dio's response to throw an exception
        when(() => mockDioClient.get(any())).thenThrow(
          DioException(requestOptions: RequestOptions(path: 'mocked_error')),
        );

        // Triggering the API call and catching the exception
        expect(
          () async {
            await nomineeSC.getNomineeListSC("");
          },
          throwsA(isA<DioException>()), // Verifying if the exception thrown is DioError
        );
      },
    );

    ///********************** add Nominee ************************///
    test(
      'add Nominee API call is successful',
      () async {
        NomineeItemBody nomineeItemBody = NomineeItemBody();
        nomineeItemBody.requestId = "";
        nomineeItemBody.optOutNominee = false;
        nomineeItemBody.otp = "123123";
        nomineeItemBody.step = "confirm_otp";

        List<Nominees> nominees = [];
        Nominees nomineeItem = Nominees();

        nomineeItem.name = "name";
        nomineeItem.action = "add";
        nomineeItem.dateOfBirth = "12-12-2018";
        nomineeItem.relationship = "mother";
        nomineeItem.relationshipId = "ca25de58-64d0-4cce-999b-bcbebc3fd86f";
        nomineeItem.allocationPercentage = 100;
        nomineeItem.guardianName = "guardianName";
        nomineeItem.guardianRelation = "father";
        nomineeItem.guardianRelationshipId = "22ed6e18-a179-4c77-91e8-9ef6ef5924d5";
        nomineeItem.guardianPan = "ALGPJ3319N";

        nomineeItemBody.nominees = nominees;

        when(
          () => mockDioClient.post(
              '${Constants.baseAmfUrl}/v1/nominee_details/create_update_nominee_details/',
              data: nomineeItemBody.toJson()),
        ).thenAnswer((invocation) async {
          return Response(data: {
            "status": true,
            "type": "success_message",
          }, statusCode: 200, requestOptions: RequestOptions(responseType: ResponseType.json));
        });

        final response = await nomineeSC.addNomineeSC(nomineeItemBody.toJson());
        expect(response.status, true);
      },
    );

    ///********************** create otp for nominee ADD ************************///

    test(
      'create otp to add nominee when API call is success',
      () async {
        final payload = {"step": "create_otp"};
        when(
          () => mockDioClient.post(
              '${Constants.baseAmfUrl}/v1/nominee_details/create_update_nominee_details/',
              data: payload),
        ).thenAnswer((invocation) async {
          return Response(data: {
            "status": true,
            "type": "success_message",
          }, statusCode: 200, requestOptions: RequestOptions(responseType: ResponseType.json));
        });
        final response = await nomineeSC.createOTPSC();
        expect(response.status, true);
      },
    );

    tearDown(() {
      reset(mockDioClient);
    });
  });
}
