import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/service/confirm_sc.dart';
import 'package:mf_flutter/presentation/utils/constants.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  SharedPreferences.setMockInitialValues({});
  late ConfirmSC confirmSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    confirmSC = ConfirmSC(dio: mockDioClient);
  });
  group('Confirm One time api tests', () {
    ///********************** opt out from nominee ************************///
    test(
      'get opt out from nominee when API call is success',
      () async {
        final payload = {
          'request_id': "00c6f1d7-b7a4-408c-a729-499a6b82ec85",
          'step': 'confirm_otp',
          'opt_out_nominee': true,
          'otp': "112233"
        };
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
        final response =
            await confirmSC.optOutFromNomineeSC("00c6f1d7-b7a4-408c-a729-499a6b82ec85", "112233");
        expect(response.status, true);
        expect(response.type, 'success_message');
      },
    );

    test(
      'onetime checkout when API call is success',
      () async {
        final payload = {
          'request_id': "787hhh6389928343hfhdyf76673",
          'order_id': '016b59f2-eb14-469d-9fd3-4eda74c590e2',
          'retry': false,
          'step': "verify_otp",
          'otp': "112233"
        };

        when(
          () => mockDioClient.post('${Constants.baseAomUrl}/v2/order/checkout/', data: payload),
        ).thenAnswer((invocation) async {
          return Response(data: {
            "status": true,
            "type": "success_message",
          }, statusCode: 200, requestOptions: RequestOptions(responseType: ResponseType.json));
        });
        final response = await confirmSC.verifyOtpSC(payload);
        expect(response.status, true);
        expect(response.type, 'success_message');
      },
    );

    test(
      'resend otp while confirm otp when API call is success',
      () async {
        final payload = {'request_id': "61fb2958-1a14-4cb0-a122-8af23782d5ff"};
        when(
          () => mockDioClient.post('${Constants.baseAOTPmUrl}/v1/user/resend_otp/', data: payload),
        ).thenAnswer((invocation) async {
          return Response(data: {
            "status": true,
            "type": "success_message",
          }, statusCode: 200, requestOptions: RequestOptions(responseType: ResponseType.json));
        });
        final response = await confirmSC.resendOTPSC(payload);
        expect(response.status, true);
        expect(response.type, 'success_message');
      },
    );

    tearDown(() {
      reset(mockDioClient);
    });
  });
}
