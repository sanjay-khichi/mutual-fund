import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'dart:io' show Platform;
import 'navigation_service.dart';

dynamic showLoader() {
  Widget progressIndicator;

  progressIndicator = Platform.isAndroid
      ? CircularProgressIndicator(

          valueColor: AlwaysStoppedAnimation<Color>(setColor(light: lightPrimary, dark: darkPrimary)),
        )
      : const CupertinoActivityIndicator(
          radius: 14,
        );

  return showDialog(

    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.2),
    context: NavigationService.navigatorKey.currentContext!,
    builder: (_) => PopScope(
      canPop: false,
        child: Center(child: progressIndicator)),
  );
}

void closeLoader() {
  CustomNavigation.pop();
}
