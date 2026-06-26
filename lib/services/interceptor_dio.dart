import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:mf_flutter/package_binding.dart';

import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/screens/no_internet_connection/view/no_internet_connection_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:dio/dio.dart';

late String _newAccessToken  ="eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJmcmVzaCI6dHJ1ZSwiaWF0IjoxNzE4Njk1ODA2LCJqdGkiOiI1MjMwNzQ3NS1lODY0LTQxZTQtODlkNC0yODlmNmNiMDZhYWQiLCJ0eXBlIjoiYWNjZXNzIiwic3ViIjoiZTU1YjYwMDEtZmZkMi00ZTY0LTgzOGEtYTA1NDk2MDdkYWE0IiwibmJmIjoxNzE4Njk1ODA2LCJleHAiOjE3MTg2OTk0MDYsImdyb3VwIjoiVVNFUiIsInNpZCI6ImU1NWI2MDAxLWZmZDItNGU2NC04MzhhLWEwNTQ5NjA3ZGFhNCIsInR5cCI6ImF0In0.oC6oBFScyPd11_KHtW_oYZP7v1IJ8Znv_QiCMeANOmY";
    String get getNewAccessTokenValue => _newAccessToken;
set setNewAccessToken(String val) {
  _newAccessToken = val;
}

bool _isNavigatedToNoInternet = false;
bool _isNavigatedToInternet = false;

Future<Dio> getAppInterceptor() async {
  try {
    var header = {'access-token': getNewAccessTokenValue, 'accept': 'application/json'};

    Duration timeoutDuration = const Duration(milliseconds: 30000);
    BaseOptions options = BaseOptions(
      receiveDataWhenStatusError: true,
      receiveTimeout: timeoutDuration,
      connectTimeout: timeoutDuration,
      headers: header,
    );

    Dio dio = Dio(options);
    //dio.interceptors.add(PrettyDioLogger());

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (RequestOptions options, handler) async {
        if (getNewAccessTokenValue != '') {
          DateTime expirationDate = JwtDecoder.getExpirationDate(getNewAccessTokenValue);

          // if (!expirationDate.isAfter(DateTime.now())) {
          if (expirationDate.difference(DateTime.now()).inMinutes <= 5) {
            debugPrint('Token expired. Refreshing token...');

            try {
              NativeMedium().getNewAccessToken(options, handler);
            } on DioException {
              debugPrint("=======DioException token expire====");
              rethrow;
            }
          }
        }

        return handler.next(options);
      },
      onResponse: (Response response, handler) async {
        return handler.next(response);
      },
      onError: (e, handler) async {
        if (e.response == null || e.response!.statusCode != 401) {
          debugPrint("---------onError $e---------");
          return handler.next(e);
        }
      },
    ));

    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      if (result == ConnectivityResult.none && !_isNavigatedToNoInternet) {
        _isNavigatedToNoInternet = true;
        _isNavigatedToInternet = false;
        CustomNavigation.pushNamed(NoInternetConnectionPage());
      } else if (result != ConnectivityResult.none && !_isNavigatedToInternet) {
        _isNavigatedToInternet = true;
        _isNavigatedToNoInternet = false;
        print("=======response![""]navigate===");
        print(response!["navigate"]);
        if(response!["navigate"]!=13 || response!["navigate"]!=14){
          print("============Network navigate");
          print(response!["navigate"]);
          CustomNavigation.pushAndRemoveUntil(NavigationScreen(navigate: response));
        }

      }
    });

    return dio;
  } catch (e) {
    rethrow;
  }
}
