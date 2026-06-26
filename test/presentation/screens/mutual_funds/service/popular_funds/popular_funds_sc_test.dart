import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/popular_funds_sc.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mocktail/mocktail.dart';

class MockDioClient extends Mock implements Dio {}

void main() {
  late PopularFundsSC popularFundsSC;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    popularFundsSC = PopularFundsSC(dio: mockDioClient); // Pass the mock Dio instance
  });

  group('Popular Funds API Tests', () {
    test(
      'Should return a valid response when API call is successful',
      () async {
        // Mocking Dio's response when the get method is called
        when(() => mockDioClient.get(any())).thenAnswer((_) async {
          return Response(
            data: {
              "status": true,
              "message": "success",
              "data": json.encode(Data.fromJson({
                "took": 8,
                "timed_out": false,
                "_shards": {"total": 1, "successful": 1, "skipped": 0, "failed": 0},
                "hits": {
                  "total": {"value": 416, "relation": "eq"},
                  "max_score": 5.945636,
                  "hits": [
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "am7P_YoBcdpcZE7-HNEU",
                      "_score": 5.945636,
                      "_ignored": ["ExitLoad.keyword"],
                      "_source": {
                        "mf_schcode": 4571,
                        "cmots_category": "Liquid Fund",
                        "Y1Return": 6.83700494161951,
                        "Y5Return": 5.13178835611173,
                        "type": "MF",
                        "Y3Return": 4.69296128773864,
                        "appreciate_id": "80f4327f-a4ac-43ca-bd65-96a3e5ac23c6",
                        "name": "SBI Liquid Fund (IDCW-Frt)",
                        "company_code": 6051.0,
                        "risk": "Moderate",
                        "ExpenseRatio": 0.3,
                        "category": [
                          "Balanced risk mutual funds",
                          "Popular Fund",
                          "Low risk mutual funds",
                          "Liquid Fund",
                          "Debt mutual funds"
                        ],
                        "sector": [
                          "Popular funds",
                          "Balanced mutual funds",
                          "Low risk return funds",
                          "Growth mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/80f4327f-a4ac-43ca-bd65-96a3e5ac23c6.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "Lm7R_YoBcdpcZE7-Iuiv",
                      "_score": 5.0266404,
                      "_source": {
                        "mf_schcode": 17907,
                        "cmots_category": "ETFs Fund",
                        "Y1Return": 17.277709533427,
                        "Y5Return": 15.0939836020197,
                        "type": "MF",
                        "Y3Return": 19.0846492079615,
                        "appreciate_id": "2fa572e7-c63e-4974-80d3-0bb3311f9335",
                        "name": "SBI S&P BSE SENSEX ETF",
                        "company_code": 6051.0,
                        "risk": "Very High",
                        "ExpenseRatio": 0.04,
                        "category": ["High risk mutual funds", "Growth Fund", "Popular Fund"],
                        "sector": [
                          "Popular funds",
                          "High risk - high return",
                          "Large cap mutual funds",
                          "Growth mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/2fa572e7-c63e-4974-80d3-0bb3311f9335.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "jG_U_YoBcdpcZE7-yhFw",
                      "_score": 5.0266404,
                      "_source": {
                        "mf_schcode": 31027,
                        "cmots_category": "ETFs Fund",
                        "Y1Return": 17.2223564533365,
                        "Y5Return": 14.7409437990726,
                        "type": "MF",
                        "Y3Return": 19.6233810912795,
                        "appreciate_id": "87a6dc8b-aff0-4a0f-957e-46dca8839f46",
                        "name": "SBI Nifty 50 ETF",
                        "company_code": 6051.0,
                        "risk": "Very High",
                        "ExpenseRatio": 0.04,
                        "category": ["High risk mutual funds", "Growth Fund", "Popular Fund"],
                        "sector": [
                          "Popular funds",
                          "High risk - high return",
                          "Large cap mutual funds",
                          "Growth mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/87a6dc8b-aff0-4a0f-957e-46dca8839f46.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "w27P_YoBcdpcZE7-8NpY",
                      "_score": 4.811389,
                      "_source": {
                        "mf_schcode": 598,
                        "cmots_category": "Dynamic Asset Allocation or Balanced Advantage",
                        "Y1Return": 26.1896106192951,
                        "Y5Return": 16.5185030554673,
                        "type": "MF",
                        "Y3Return": 29.6370063469175,
                        "appreciate_id": "229fe8e2-b13d-420c-80e0-34883f86d3f4",
                        "name": "HDFC Balanced Advantage Fund (G)",
                        "company_code": 21273.0,
                        "risk": "Very High",
                        "ExpenseRatio": 1.46,
                        "category": [
                          "Balanced risk mutual funds",
                          "Popular Fund",
                          "Balanced advantage",
                          "High risk mutual funds",
                          "Dynamic Asset Allocation or Balanced Advantage",
                          "Growth Fund"
                        ],
                        "sector": [
                          "Popular funds",
                          "Balanced mutual funds",
                          "High risk - high return",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/229fe8e2-b13d-420c-80e0-34883f86d3f4.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "yG7Q_YoBcdpcZE7-0uRQ",
                      "_score": 4.811389,
                      "_source": {
                        "mf_schcode": 89,
                        "cmots_category": "Mid Cap Fund",
                        "Y1Return": 23.8055413154544,
                        "Y5Return": 16.1794240991417,
                        "type": "MF",
                        "Y3Return": 26.4390614532047,
                        "appreciate_id": "c3b34283-073c-4256-8dac-42fc2986634c",
                        "name": "Franklin India Prima Fund - (G)",
                        "company_code": 17955.0,
                        "risk": "Very High",
                        "ExpenseRatio": 1.8,
                        "category": [
                          "Popular Fund",
                          "High risk mutual funds",
                          "Mid Cap Fund",
                          "Equity Mutual Funds",
                          "Growth Fund"
                        ],
                        "sector": [
                          "Popular funds",
                          "High risk - high return",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Equity mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/c3b34283-073c-4256-8dac-42fc2986634c.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "mm7P_YoBcdpcZE7-IdIa",
                      "_score": 4.811389,
                      "_source": {
                        "mf_schcode": 155,
                        "cmots_category": "Mid Cap Fund",
                        "Y1Return": 35.1601908657124,
                        "Y5Return": 19.6904642214637,
                        "type": "MF",
                        "Y3Return": 27.475113336068,
                        "appreciate_id": "c67d4fc6-21b7-40b6-8f7e-8bbc2e9ac5db",
                        "name": "Taurus Discovery (Midcap) Fund (G)",
                        "company_code": 18445.0,
                        "risk": "Very High",
                        "ExpenseRatio": 2.57,
                        "category": [
                          "Popular Fund",
                          "High risk mutual funds",
                          "Mid Cap Fund",
                          "Equity Mutual Funds",
                          "Growth Fund"
                        ],
                        "sector": [
                          "Popular funds",
                          "High risk - high return",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Equity mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/c67d4fc6-21b7-40b6-8f7e-8bbc2e9ac5db.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "EW7P_YoBcdpcZE7-xNnM",
                      "_score": 4.811389,
                      "_ignored": ["ExitLoad.keyword"],
                      "_source": {
                        "mf_schcode": 96,
                        "cmots_category": "Liquid Fund",
                        "Y1Return": 6.14263169414015,
                        "Y5Return": 4.58340158903675,
                        "type": "MF",
                        "Y3Return": 4.02753554285676,
                        "appreciate_id": "7b267609-02d9-4096-8a15-cfcdbff532a2",
                        "name": "Franklin India Liquid Fund - Regular (G)",
                        "company_code": 17955.0,
                        "risk": "Moderately Low",
                        "ExpenseRatio": 0.87,
                        "category": [
                          "Balanced risk mutual funds",
                          "Popular Fund",
                          "Low risk mutual funds",
                          "Liquid Fund",
                          "Growth Fund",
                          "Debt mutual funds"
                        ],
                        "sector": [
                          "Popular funds",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Mid cap mutual funds",
                          "Balanced mutual funds",
                          "Small cap mutual funds",
                          "Low risk return funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/7b267609-02d9-4096-8a15-cfcdbff532a2.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "T27O_YoBcdpcZE7-vc47",
                      "_score": 4.811389,
                      "_source": {
                        "mf_schcode": 213,
                        "cmots_category": "Aggressive Hybrid Fund",
                        "Y1Return": 30.6358828738746,
                        "Y5Return": 14.6886508032046,
                        "type": "MF",
                        "Y3Return": 24.1190775197971,
                        "appreciate_id": "b5352af1-bfb6-4c0e-88c1-6f3cdba5909e",
                        "name": "JM Equity Hybrid Fund - (G)",
                        "company_code": 12180.0,
                        "risk": "Very High",
                        "ExpenseRatio": 2.4,
                        "category": [
                          "High risk mutual funds",
                          "Growth Fund",
                          "Popular Fund",
                          "Aggressive Hybrid Fund"
                        ],
                        "sector": [
                          "Popular funds",
                          "Balanced mutual funds",
                          "High risk - high return",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/b5352af1-bfb6-4c0e-88c1-6f3cdba5909e.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "FW7P_YoBcdpcZE7-xdmw",
                      "_score": 4.811389,
                      "_source": {
                        "mf_schcode": 550,
                        "cmots_category": "Dynamic Asset Allocation or Balanced Advantage",
                        "Y1Return": 13.7169348241069,
                        "Y5Return": 10.7345139647009,
                        "type": "MF",
                        "Y3Return": 13.4402762736685,
                        "appreciate_id": "46839b50-f6e7-4908-9f17-a0d80eac830c",
                        "name": "Aditya Birla SL Balanced Advantage Fund (G)",
                        "company_code": 5946.0,
                        "risk": "Very High",
                        "ExpenseRatio": 1.78,
                        "category": [
                          "Balanced risk mutual funds",
                          "Popular Fund",
                          "Balanced advantage",
                          "High risk mutual funds",
                          "Dynamic Asset Allocation or Balanced Advantage",
                          "Growth Fund"
                        ],
                        "sector": [
                          "Popular funds",
                          "Balanced mutual funds",
                          "High risk - high return",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Mid cap mutual funds",
                          "Small cap mutual funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/46839b50-f6e7-4908-9f17-a0d80eac830c.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    },
                    {
                      "_index": "instruments",
                      "_type": "_doc",
                      "_id": "hm7O_YoBcdpcZE7-zc6R",
                      "_score": 4.811389,
                      "_ignored": ["ExitLoad.keyword"],
                      "_source": {
                        "mf_schcode": 125,
                        "cmots_category": "Liquid Fund",
                        "Y1Return": 6.21036956730701,
                        "Y5Return": 4.5133876272788,
                        "type": "MF",
                        "Y3Return": 4.03948579776926,
                        "appreciate_id": "6db95abd-5822-4e61-a361-d1d61b692764",
                        "name": "Nippon India Liquid Fund - Retail (G)",
                        "company_code": 19712.0,
                        "risk": "Moderately Low",
                        "ExpenseRatio": 0.34,
                        "category": [
                          "Balanced risk mutual funds",
                          "Popular Fund",
                          "Low risk mutual funds",
                          "Liquid Fund",
                          "Growth Fund",
                          "Debt mutual funds"
                        ],
                        "sector": [
                          "Popular funds",
                          "Growth mutual funds",
                          "Large cap mutual funds",
                          "Mid cap mutual funds",
                          "Balanced mutual funds",
                          "Small cap mutual funds",
                          "Low risk return funds"
                        ],
                        "image":
                        "https://static-assets-dev-cdn.ppreciate.in/instrument/companies/6db95abd-5822-4e61-a361-d1d61b692764.png",
                        "public_tags": [],
                        "persistent_tags": []
                      },
                      "country": ["US"],
                      "flag_image":
                      "https://static-assets-dev-cdn.ppreciate.in/instrument/country/US_flag.png"
                    }
                  ]
                },
                "market_status": "market_open",
                "quotes_data": []
              })),
              "other_data": {"title": "", "description": "", "icon": ""},
              'type': 'success_type',
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: 'mocked_path'),
          );
        });

        // Triggering the API call and getting the response
        final response = await popularFundsSC.popularFundsSC(1, "Popular funds");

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
            await popularFundsSC.popularFundsSC(1, "Popular funds");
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
