import 'dart:io';

import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/utils/app_logger.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';

//f1880129c5d794a1be3799e97cec0d96 - Prod
//3302dad3bb50c61a410060836d0034c2 - uat
class MixPanel {
  MixPanel._();

  static late Mixpanel _mixpanel;

  static Mixpanel get mixpanel => _mixpanel;

  static Future<void> initMixpanel(Flavor flavour) async {
    if (flavour == Flavor.PROD) {
      _mixpanel = await Mixpanel.init("0d35a28dacc58a7220e9122db4efe14d", trackAutomaticEvents: false);
    } else {
      _mixpanel = await Mixpanel.init("8f6723b34db4df10d871f978c2a7af90", trackAutomaticEvents: false);
    }
    mixpanel.setLoggingEnabled(true);
  }

  static void mixpanelTrack(String eventName, bool status, String screenName,
      {Map<String, dynamic>? extraData, String? errorResponse}) {
    try {
      if (extraData != null && extraData.isNotEmpty) {
        extraData
            .addAll({'device_type': Platform.operatingSystem, 'section_tag': screenName, 'status': status});
      } else {
        extraData = {'device_type': Platform.operatingSystem, 'section_tag': screenName, 'status': status};
      }
      if (errorResponse != null && errorResponse.isNotEmpty) {
        extraData.addAll({'error_response': errorResponse});
      }
      AppLogger.log('MixPanel Data: $eventName: $extraData');
      _mixpanel.track(eventName, properties: extraData);
    } catch (e) {
      print('Mix panel: $e');
    }
  }
}
