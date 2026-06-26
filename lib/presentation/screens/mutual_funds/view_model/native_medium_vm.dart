import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mf_flutter/presentation/common/event_bus/event_bus.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mutual_fund_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';

class NativeMedium extends ChangeNotifier {
  final Completer completer = Completer();
  MethodChannel methodChannel = const MethodChannel('getAccess');

  Completer<String> accessTokenCompleter = Completer<String>();
  Future<void> getAccessToken(BuildContext context) async {
    try {
      final mutualVM =
          Provider.of<MutualFundsVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
      if (kDebugMode) {
        mutualVM.dashboardApiCalls(context);
      }
      if (Platform.isAndroid) {
        if (kReleaseMode) {
          final String? result = await methodChannel.invokeMethod('access-key');
          if (isNotEmptyCondition(result)) {
            accessTokenCompleter.complete(result);
            setNewAccessToken = result!;
          }
          setNewAccessToken = await accessTokenCompleter.future;
          mutualVM.dashboardApiCalls(context);
        }
      } else if (Platform.isIOS) {
        BuildContext context = NavigationService.navigatorKey.currentState!.context;
        final mutualVM = Provider.of<MutualFundsVM>(context, listen: false);
        await EventBus().publish(RequestData(key: 'access-key', value: null));
        EventBus().accessTokenStream.listen((accessToken) async {
          if (isNotEmptyCondition(accessToken)) {
            accessTokenCompleter.complete(accessToken);
            setNewAccessToken = accessToken;
          }
        });
        setNewAccessToken = await accessTokenCompleter.future;
        mutualVM.dashboardApiCalls(context);
      }
    } catch (e) {
      rethrow;
    }
  }

  Completer<String> refreshTokenCompleter = Completer<String>();
  Future<void> getNewAccessToken(RequestOptions options, var handler,
      {bool isError = false, DioException? error, Dio? dio}) async {
    try {
      if (Platform.isAndroid) {
        if (kReleaseMode) {
          final String? result = await methodChannel.invokeMethod('new-token');
          if (result!.isNotEmpty) {
            refreshTokenCompleter.complete(result);
            setNewAccessToken = result;
          }
          setNewAccessToken = await refreshTokenCompleter.future;
          options.headers = {
            'access-token': result.toString(),
            'accept': 'application/json',
          };
          if (isError == true) {
            print('=======error==========');
            final opts = Options(
              method: options.method,
              headers: options.headers,
            );
            final cloneReq = await dio?.request(
              error!.requestOptions.path,
              options: opts,
              data: error.requestOptions.data,
              queryParameters: error.requestOptions.queryParameters,
            );
            handler.resolve(cloneReq);
          }
          else {
            handler.next();
          }
        } else {
          final String? result = await methodChannel.invokeMethod('new-token');
          debugPrint("=====token");
          debugPrint(result);
          if (result!.isNotEmpty) {
            refreshTokenCompleter.complete(result);
            setNewAccessToken = result;
          }
          setNewAccessToken = await refreshTokenCompleter.future;
          options.headers = {
            'access-token': result.toString(),
            'accept': 'application/json',
          };
          handler.next();
        }
      } else if (Platform.isIOS) {
        await EventBus().publish(RequestData(key: 'new-token', value: null));
        EventBus().refreshTokenStream.listen((accessToken) async {
          if (accessToken.isNotEmpty) {
            refreshTokenCompleter.complete(accessToken);
            setNewAccessToken = accessToken;
          }
          options.headers = {
            'access-token': accessToken.toString(),
            'accept': 'application/json',
          };
          if (isError == true) {
            print('=======error==========');
            final opts = Options(
              method: options.method,
              headers: options.headers,
            );
            final cloneReq = await dio?.request(
              error!.requestOptions.path,
              options: opts,
              data: error.requestOptions.data,
              queryParameters: error.requestOptions.queryParameters,
            );
            handler.resolve(cloneReq);
          } else {
            handler.next();
          }
          // Provider.of<MutualFundsVM>(NavigationService.navigatorKey.currentState!.context, listen: false).fetchCategoryList();
        });
        setNewAccessToken = await refreshTokenCompleter.future;
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> popLastScreen({bool isLastScreen = false}) async {
    if (Platform.isAndroid) {
      if (isLastScreen == true) {
        await methodChannel.invokeMethod('popLastScreen');
        methodChannel.setMethodCallHandler((call) async {
          if (call.method == "ckyc") {
            ActiveMfVm().fetchKycFlag();
          }
        });
      } else {
        CustomNavigation.pop();
      }
    }else{
      CustomNavigation.pop();
    }
  }
}
