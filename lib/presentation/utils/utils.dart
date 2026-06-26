import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';

bool isNotEmptyCondition(condition) {
  return condition.toString().trim().toLowerCase() != 'null' && condition.toString().trim() != '';
}

bool isUnder18(DateTime dateTime) {
  final currentDate = DateTime.now();
  final ageLimitDate = currentDate.subtract(const Duration(days: 365 * 18));
  return dateTime.isAfter(ageLimitDate);
}

extension Ex on double {
  double toPrecision(int n) => double.parse(toStringAsFixed(n));
}

String commaValue(double value){
  String result = NumberFormat.simpleCurrency( name: "").format(value.toPrecision(2));
  return result;
}
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1).toLowerCase()}";
  }
}

String calculateAge(String birthdate) {
  DateTime today = DateTime.now();
  DateTime birthDate = DateTime.parse(birthdate);

  int age = today.year - birthDate.year;

  if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
    age--;
  }

  return age.toString();
}

Future<void> addDelay(int ms) async {
  await Future<void>.delayed(Duration(milliseconds: ms));
}

Widget commonImage({required String image, double height = 32, double width = 32}) {
  return Image.network(
    image,
    errorBuilder: (context, error, stackTrace) {
      return SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_mf_search_item_place_holder_svg);
    },
    loadingBuilder: (BuildContext? context, Widget? child, ImageChunkEvent? loadingProgress) {
      if (loadingProgress == null) return child!;
      return SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_mf_search_item_place_holder_svg);
    },
    height: height,
    width: width,
  );
}

Widget commonBack({required ValueKey key, required bool isLastScreen, onTap}) {
  return InkWell(
    key: ValueKey("back_key"),
    onTap: onTap ?? () {
      if (Platform.isAndroid) {
        if (kReleaseMode) {
          NativeMedium().popLastScreen(isLastScreen: isLastScreen);
        } else {
          Navigator.maybePop(NavigationService.navigatorKey.currentState!.context);
          //  Scaffold.of(NavigationService.navigatorKey.currentState!.context).openDrawer;
          // CustomNavigation.pop();
        }
      } else {
        Navigator.maybePop(NavigationService.navigatorKey.currentState!.context);
      }
    },
    child: Image.asset(
      height: 24,
      width: 24,
      Assets.packages_mf_flutter_icons_mutual_funds_back_button_png,
      color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
    ),
  );
}

void commonKycBack({required ValueKey key, required bool isLastScreen}) {
  if (Platform.isAndroid) {
    if (kReleaseMode) {
      NativeMedium().popLastScreen(isLastScreen: isLastScreen);
    } else {
      CustomNavigation.pushUntilRemove();
    }
  } else {
    Navigator.maybePop(NavigationService.navigatorKey.currentState!.context);
  }
}

String formatPercent(dynamic value) {
  if (value != null && value is num) {
    return value.toStringAsFixed(2);
  } else {
    return "-";
  }
}

Map<String, dynamic> orderStatus(String systemText) {
  // Define the mappings for statuses
  const Map<String, List<String>> statusMappings = {
    'pending': ['pending', 'payment_pending', 'payment_initiated'],
    'processing': ['confirmed', 'processing','payment_completed'],
    'success': ['successful','success'],
    'failed': ['failed', 'payment_failed'],
  };

  // Define the color mappings for statuses
  Map<String, Map<String, Color>> colorMappings = {
    'pending': {'textColor': setColor(light: lightPendingTextColor, dark: darkPendingTextColor), 'bgColor': setColor(light: instantWithdrawLightBackground.withOpacity(0.5), dark: instantWithdrawDarkBackground.withOpacity(0.5))},
    'processing': {'textColor': setColor(light: lightPendingTextColor, dark: darkPendingTextColor), 'bgColor': setColor(light: instantWithdrawLightBackground.withOpacity(0.5), dark: instantWithdrawDarkBackground..withOpacity(0.5))},
    'success': {'textColor': setColor(light: lightFillSuccessBackground, dark: darkFillSuccessBackground), 'bgColor': setColor(light: lightFillSuccessBackground.withOpacity(0.05), dark: darkFillSuccessBackground.withOpacity(0.05))},
    'failed': {'textColor': setColor(light: lightWarningTextColor, dark: darkWarningTextColor), 'bgColor': setColor(light: lightWarningTextColor.withOpacity(0.05), dark: darkWarningTextColor.withOpacity(0.05))},
  };

  // Find the corresponding status
  for (var entry in statusMappings.entries) {
    if (entry.value.contains(systemText)) {
      String status = entry.key;
      return {
        'status': status,
        'textColor': colorMappings[status]?['textColor'],
        'bgColor': colorMappings[status]?['bgColor']
      };
    }
  }

  // Return 'unknown' status with default colors if no match is found
  return {
    'status': 'pending',
    'textColor': setColor(light: lightPendingTextColor, dark: darkPendingTextColor),
    'bgColor': setColor(light: instantWithdrawLightBackground, dark: instantWithdrawDarkBackground)
  };
}

String orderType(String orderType,String paymentType){
  if(orderType == "mf_redemption"){
    return  "WITHDRAW";
  }else{
    if(paymentType =="one_time_payment"){
      return "ONE TIME";
    }else {
      return "SIP";
    }
  }


}

Color portfolioBg({required double val,required double successOpacity,required double failOpacity,required double neutralOpacity }){
print("=======val");print(val);
  if(val < 0){
    return setColor(
        light:
        lightWarningTextColor.withOpacity(failOpacity),
        dark: darkWarningTextColor.withOpacity(failOpacity));
  }else if(val >0){
    return setColor(
        light: lightSuccessTextColor.withOpacity(successOpacity),
        dark: darkSuccessTextColor.withOpacity(successOpacity));
  }else{
    return setColor(light: lightPrimary.withOpacity(neutralOpacity), dark: darkPrimary.withOpacity(neutralOpacity));
  }

}

String commonWeekName(int val) {
  switch (val) {
    case 1:
      return "M";  // Monday
    case 2:
      return "T";  // Tuesday
    case 3:
      return "W";  // Wednesday
    case 4:
      return "T";  // Thursday
    case 5:
      return "F";  // Friday
    case 6:
      return "S";  // Saturday
    case 7:
      return "S";  // Sunday
    default:
      return "Invalid";  // For any other value
  }
}

