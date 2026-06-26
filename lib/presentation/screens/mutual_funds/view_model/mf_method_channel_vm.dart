import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_signature_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/country_birth_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/digilocker_web_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/esign_web_view.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/watch_list_details.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_one.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/portfolio_screen.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/presentation/screens/search/views/search_page.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/submit_issues.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

class MfMethodChannel {
  Future<void> searchNativeNavigation(
      {required bool isSearchBar,
      required String icon,
      required type,
      required String title,
      required String subTitle}) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {
          "type": type,
          "icon": icon,
          "subTitle": subTitle,
          "title": title,
          "isSearchBar": isSearchBar,
          "navigate": 1
        };
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("search-page", param);

      } else {
        CustomNavigation.push(SearchPage(
          key: ValueKey("mutual_fund_search"),
          type: type,
          icon: icon,
          isSearchBar: isSearchBar,
          subTitle: subTitle,
          title: title,
        ));
      }
    }
  }

  Future<void> watchListNativeNavigation(OtherData? parameters) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {
          "description": parameters?.description ?? '',
          "icon": parameters?.icon ?? '',
          "navigate": 3
        };
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("watch-list", param);
      } else {
        CustomNavigation.push(WatchListDetails(
          otherData: parameters,
        ));
      }
    } else {
      CustomNavigation.push(WatchListDetails(otherData: parameters));
    }
  }

  Future<void> fundDetailsNativeNavigation(Source? parameters) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {
          "risk": parameters?.risk ?? '',
          "type": parameters?.type ?? '',
          "category": parameters?.cmotsCategory ?? '',
          "fundName": parameters?.name ?? '',
          "fundImage": parameters?.image ?? '',
          "appreciateId": parameters?.appreciateId ?? '',
          "navigate": 2
        };
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("fund-details", param);
      } else {
        CustomNavigation.push(
            FundDetailScreen(isLastScreen: true, appreciateId: parameters?.appreciateId ?? ''));
      }
    } else {
      CustomNavigation.push(
          FundDetailScreen(isLastScreen: true, appreciateId: parameters?.appreciateId ?? ''));
    }
  }

  Future<void> countryNativeNavigation() async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {"navigate": 4};
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("country-birth", param);
      } else {
        CustomNavigation.push(CountryBirthView());
      }
    } else {
      CustomNavigation.push(CountryBirthView());
    }
  }

  Future<void> selfieNativeNavigation() async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {"navigate": 5};
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("selfie", param);
      } else {
        CustomNavigation.pop();
        CustomNavigation.push(const CaptureSelfieView());
      }
    } else {
      CustomNavigation.pop();
      CustomNavigation.push(const CaptureSelfieView());
    }
  }

  Future<void> signatureNativeNavigation() async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {"navigate": 6};
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("signature", param);
      } else {
        CustomNavigation.push(CaptureSignatureView());
      }
    } else {
      CustomNavigation.push(CaptureSignatureView());
    }
  }

  Future<void> digiLockerNativeNavigation(bool isLastScreen, String url) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        if (isLastScreen == true) {
          Map<String, dynamic> param = {"url": url, "navigate": 7};
          MethodChannel methodChannel = const MethodChannel('getAccess');
          await methodChannel.invokeMethod("digilocker", param);
        } else {
          CustomNavigation.push(DigiLockerView(url: url));
        }
      } else {
        CustomNavigation.push(DigiLockerView(url: url));
      }
    } else {
      CustomNavigation.push(DigiLockerView(url: url));
    }
  }

  Future<void> eSignNativeNavigation(bool isLastScreen, String url) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        if (isLastScreen == true) {
          Map<String, dynamic> param = {"url": url, "navigate": 8};
          MethodChannel methodChannel = const MethodChannel('getAccess');
          await methodChannel.invokeMethod("eSign", param);
        } else {
          CustomNavigation.push(ESignView(url: url));
        }
      } else {
        CustomNavigation.push(ESignView(url: url));
      }
    } else {
      CustomNavigation.push(ESignView(url: url));
    }
  }
  Future<void> submitIssues(bool isLastScreen) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        if (isLastScreen == true) {
          Map<String, dynamic> param = { "navigate": 12};
          MethodChannel methodChannel = const MethodChannel('getAccess');
          await methodChannel.invokeMethod("eSign", param);
        } else {
          CustomNavigation.push(SubmitIssues(isLastScreen: isLastScreen,));
        }
      } else {
        CustomNavigation.push(SubmitIssues(isLastScreen: isLastScreen,));
      }
    } else {
      CustomNavigation.push(SubmitIssues(isLastScreen: isLastScreen,));
    }
  }

  Future<void> nomineeNativeNavigation(bool isLastScreen) async {
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        if (isLastScreen == true) {
          Map<String, dynamic> param = {"navigate": 9};
          MethodChannel methodChannel = const MethodChannel('getAccess');
          await methodChannel.invokeMethod("nominee", param);
        } else {
          CustomNavigation.push(AddUpdateNomineeScreenOne(
              isOnBoarding:true,
              action: AddUpdateEnum.add,
              list: [],
              onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}));
        }
      } else {
        CustomNavigation.push(AddUpdateNomineeScreenOne(
            isOnBoarding:true,
            action: AddUpdateEnum.add,
            list: [],
            onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}));
      }
    } else {
      CustomNavigation.push(AddUpdateNomineeScreenOne(
          isOnBoarding:true,
          action: AddUpdateEnum.add,
          list: [],
          onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}));
    }
  }

  Future<void> portfolioNativeNavigation() async {
    //PortfolioScreen()
    if (Platform.isAndroid) {
      if (kReleaseMode) {
        Map<String, dynamic> param = {"navigate": 10};
        MethodChannel methodChannel = const MethodChannel('getAccess');
        await methodChannel.invokeMethod("portfolio", param);
      } else {
        CustomNavigation.push(PortfolioScreen());
      }
    } else {
      CustomNavigation.push(PortfolioScreen());
    }
  }
}
