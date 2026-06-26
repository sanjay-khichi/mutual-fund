import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/main.dart';
import 'navigation_service.dart';

class CustomNavigation {
  static Future<dynamic> push(Widget navigation, {bool fullScreenDialog = false,Function? then}) async {
    return Navigator.push(
      NavigationService.navigatorKey.currentContext!,
      CupertinoPageRoute(
        builder: (context) => navigation,
        fullscreenDialog: fullScreenDialog,
      ),
    ).then((value) {
      print("=====popValue");
      print(value);
      if(then!=null){
        then();
      }

    },);
  }

  static Future<dynamic> pushAndRemoveUntil(Widget navigation) async {
    return Navigator.of(NavigationService.navigatorKey.currentContext!).pushAndRemoveUntil(
        CupertinoPageRoute(builder: (context) => navigation), (Route<dynamic> route) => false);
  }

  static Future<dynamic> pushNamed(Widget navigation) {
    return Navigator.pushReplacement(
      NavigationService.navigatorKey.currentContext!,
      CupertinoPageRoute(
        builder: (context) => navigation,
      ),
    );
  }

  static Future<dynamic> pop({bool closeOverlay = false, dynamic data}) async {
    return Navigator.pop(NavigationService.navigatorKey.currentContext!);
  }

  static Future<dynamic> pushUntilRemove({bool closeOverlay = false, dynamic data}) async {
    return Navigator.pushAndRemoveUntil(
        NavigationService.navigatorKey.currentContext!,
        CupertinoPageRoute(
          builder: (context) => NavigationScreen(
            navigate: {"navigate": 0},
          ),
          fullscreenDialog: true,
        ),
        (route) => false);
  }
}
