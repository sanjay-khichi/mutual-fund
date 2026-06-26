import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_signature_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/country_birth_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/digilocker_web_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/esign_web_view.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/view/all_transaction_list.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/other_data_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/mutual_funds.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/watch_list_details.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_one.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/payment_screen_view.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/portfolio_screen.dart';
import 'package:mf_flutter/presentation/screens/search/views/search_page.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/model/withdraw_response.dart';
import 'package:mf_flutter/presentation/screens/withdrawal/view/withdrawal_request_submitted_page.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/services/interceptor_dio.dart';
import 'package:provider/provider.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'presentation/common/themes.dart';
import 'presentation/screens/bank_details/view/screens/bank_list.dart';
import 'presentation/screens/one_time_investement/views/screens/upi_page.dart';
import 'presentation/utils/navigation_service.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MutualFundsApp extends StatefulWidget {
  const MutualFundsApp({super.key, this.dark});

  final String? dark;

  @override
  State<MutualFundsApp> createState() => _MutualFundsAppState();
}

class _MutualFundsAppState extends State<MutualFundsApp> with WidgetsBindingObserver {
  @override
  void initState() {
    MixPanel.initMixpanel(Config.appFlavor);
    WidgetsBinding.instance.addObserver(this);
    screenUtil();
    setState(() {
      if (Platform.isIOS) {
        result = widget.dark;
      }
    });
    super.initState();
  }

  Future<void> screenUtil() async {
    await ScreenUtil.ensureScreenSize();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    MixPanel.mixpanel.flush();
  }

//
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);

    return MultiProvider(
      providers: providers,
      child: ScreenUtilInit(
          designSize: const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp(
                navigatorKey: NavigationService.navigatorKey,
                debugShowCheckedModeBanner: false,
                themeMode: result != "dark" ? ThemeMode.dark : ThemeMode.light,
                theme: Themes().lightTheme,
                darkTheme: Themes().darkTheme,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('en'),
                  Locale('hi'),
                ],
                locale: Locale(lang!),
                // locale: Locale('en'),
                localeResolutionCallback: (locale, supportedLocales) {
                  for (var supportedLocale in supportedLocales) {
                    if (supportedLocale.languageCode == locale?.languageCode) {
                      return supportedLocale;
                    }
                  }
                  // If the locale is not supported, use the first one
                  return supportedLocales.first;
                },
                //home: const WithdrawalPage(),
                //home: const MutualFunds(),
                builder: (context, child) => ResponsiveBreakpoints.builder(child: child!, breakpoints: [
                      const Breakpoint(start: 0, end: 450, name: MOBILE),
                      const Breakpoint(start: 451, end: 800, name: TABLET),
                    ]),


               //home :PaymentScreenView(orderId: "2a74890a-64f3-4330-a7e0-52ae3bd769b5", amount: (5000).toString())
              home: NavigationScreen(navigate: response)
               // home:StartPage()

            ,
            );
          }),
    );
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
    Provider.of<NativeMedium>(context, listen: false).getAccessToken(context);
    mfCKYCFlag();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return navigationRoute(widget.navigate);
  }

  Widget navigationRoute(Map<String, dynamic>? navigate) {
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
      default:
        return const MutualFunds();
    }
  }
}

String? result;
String? lang = "en";
//int navigate = 0;
Map<String, dynamic>? response = {"navigate": 0};

Future<void> getTheme() async {
  try {
    MethodChannel methodChannel = const MethodChannel('getAccess');
    result = await methodChannel.invokeMethod("isDarkTheme");
  } catch (e) {
    runApp(const MutualFundsApp());
    rethrow;
  }
}

Future<void> getNavigation() async {
  try {
    MethodChannel methodChannel = const MethodChannel('getAccess');
    String res = await methodChannel.invokeMethod("navigation");
    response = json.decode(res);
  } catch (e) {
    runApp(const MutualFundsApp());
    rethrow;
  }
}

Future<void> currentLang() async {
  try {
    MethodChannel methodChannel = const MethodChannel('getAccess');
    lang = await methodChannel.invokeMethod("current-lang");
    print("==========current-lang====");
    print(await methodChannel.invokeMethod("current-lang"));
  } catch (e) {
    runApp(const MutualFundsApp());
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
    runApp(const MutualFundsApp());
    rethrow;
  }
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
    runApp(const MutualFundsApp());
    rethrow;
  }
}

Future<void> mfPop(String val) async {
  try {
    if (Platform.isAndroid == true) {
      MethodChannel methodChannel = const MethodChannel('getAccess');
      result = await methodChannel.invokeMethod(val.toString());
    }
  } catch (e) {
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

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kReleaseMode) {
    if (Platform.isAndroid == true) {
      await mfCKYCFlag();
      await buildType();
      await getTheme();
      await currentLang();
      await accessToken();
      await getNavigation();
    }
  }
  runApp(MutualFundsApp());
}
