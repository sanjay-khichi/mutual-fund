import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mf_flutter/mixpanel.dart';
//import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_signature_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/country_birth_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/digilocker_web_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/esign_web_view.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/mutual_funds.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/watch_list_details.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_one.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/investment_order_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/portfolio_screen.dart';
import 'package:mf_flutter/presentation/screens/search/views/search_page.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/submit_issues.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:provider/provider.dart';
import 'presentation/utils/navigation_service.dart';

Map<String, dynamic>? response = {"navigate": 0};
class MutualFundsEntryPoint extends StatefulWidget {
   MutualFundsEntryPoint({super.key, this.response});
   Map<String, dynamic>? response;

  @override
  State<MutualFundsEntryPoint> createState() => _MutualFundsEntryPointState();
}

class _MutualFundsEntryPointState extends State<MutualFundsEntryPoint> with WidgetsBindingObserver {
  @override
  void initState() {
    print("============MutualFundsEntryPoint=======");
    MixPanel.initMixpanel(Config.appFlavor);
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }


  

  Future<void> buildType() async {
    try {
      if (Platform.isAndroid == true) {
        if (kReleaseMode == true) {
          MethodChannel methodChannel = const MethodChannel('getAccess');
          final String? result = await methodChannel.invokeMethod("build-type");
          if (isNotEmptyCondition(result)) {
            if (result == "uat") {
              Config.appFlavor = Flavor.UAT;
            } else if (result == "release") {
              Config.appFlavor = Flavor.PROD;
            } else if (result == "debug") {
              Config.appFlavor = Flavor.DEV;
            } else {
              Config.appFlavor = Flavor.UAT;
            }
          }
        }
      }
    } catch (e) {
      runApp( MutualFundsEntryPoint());
      rethrow;
    }
  }

  Future<void> mfCKYCFlag() async {
    try {
      if (Platform.isAndroid == true) {
        MethodChannel methodChannel = const MethodChannel('getAccess');
        methodChannel.setMethodCallHandler((call) async {
          print("=========Check OnResume Flag====");
          print(call.method);
          if (call.method == "ckyc") {
            Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context).fetchKycFlag();
            print("=========Check OnResume Flag for ====WatchListVM");
            Provider.of<WatchListVM>(NavigationService.navigatorKey.currentState!.context).fetchWatchList();
          }
        });
      }
    } catch (e) {
      rethrow;
    }
  }
  Future<void> accessToken() async {
    try {
      MethodChannel methodChannel = const MethodChannel('getAccess');
      final String? result = await methodChannel.invokeMethod("access-key");
      if (isNotEmptyCondition(result)) {
        setNewAccessToken = result!;
      }
    } catch (e) {
     // runApp( MutualFundsEntryPoint());
      rethrow;
    }
  }



  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
   // MixPanel.mixpanel.flush();
  }

//
  @override
  Widget build(BuildContext context) {
    return NavigationScreen(navigate: widget.response);
  }
}

// ignore: must_be_immutable
class NavigationScreen extends StatefulWidget {
  NavigationScreen({super.key, required this.navigate});

  Map<String, dynamic>? navigate;

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  @override
  void initState() {
    response = widget.navigate;
    Provider.of<NativeMedium>(context, listen: false).getAccessToken(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   return navigationRoute(widget.navigate);
  }

  Widget navigationRoute(Map<String, dynamic>? navigate) {
    print("==========navigation");
    print(navigate!["navigate"]);
    switch (navigate!["navigate"]) {
      case 0:
        return const MutualFunds();
      case 1:
        return SearchPage(
            key: ValueKey("mutual_fund_search"),
            type: navigate["type"],
            icon: navigate["icon"],
            isSearchBar: bool.parse(navigate["isSearchBar"].toString()),
            subTitle: navigate["subTitle"],
            title: navigate["title"]);
      case 2:
        return FundDetailScreen(isLastScreen: true, appreciateId: navigate["appreciateId"]);
      case 3:
        return WatchListDetails(
          otherData: OtherData(description: navigate["description"], icon: navigate["icon"]),
        );
      case 4:
        return CountryBirthView();
      case 5:
        return CaptureSelfieView();
      case 6:
        return CaptureSignatureView();
      case 7:
        return DigiLockerView(
          url: navigate["url"],
        );
      case 8:
        return ESignView(
          url: navigate["url"],
        );
      case 9:
        return AddUpdateNomineeScreenOne(
            isOnBoarding: true,
            action: AddUpdateEnum.add,
            list: [],
            onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {});
      case 10:
        return PortfolioScreen();

      case 11:
        return InvestmentOrderDetailScreen(orderId: navigate["id"],isLastScreen: true,);

      case 12:
        return SubmitIssues(isLastScreen: true);
      default:
        return const MutualFunds();
    }
  }
}



