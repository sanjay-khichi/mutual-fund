import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/submit_issues.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:responsive_framework/responsive_framework.dart';
// Import your necessary files and classes here

void main() {
  //WidgetsFlutterBinding.ensureInitialized();
  Config.appFlavor = Flavor.UAT;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  int orderId = DateTime.now().millisecondsSinceEpoch;
  group('Combine Test', () {
    testWidgets('Submit Test ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('submit_3rd_option')));
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('issue_type')).first);
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('submit_1st_option')).first);
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('sub_issue')), 'Title');
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('msg_issue')), 'Subtitle');
      await addDelay(1000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('CupertinoBtn')));
      await addDelay(5000);
    });
  });

  // Add more groups for testing other widgets
}

Future<void> smoothScroll({
  required WidgetTester tester,
  required Finder customScrollViewFinder,
  required double screenHeight,
  required double offsetFraction,
  required double velocity,
}) async {
  await tester.fling(
    customScrollViewFinder,
    Offset(0.0, screenHeight * offsetFraction),
    velocity,
  );
  await tester.pumpAndSettle();
}

Widget initialWidget() {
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
            themeMode: result == "dark" ? ThemeMode.dark : ThemeMode.light,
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
            //home: const WithdrawalPage(),
            //home: const MutualFunds(),
            locale: Locale("en"),
            localeResolutionCallback: (locale, supportedLocales) {
              for (var supportedLocale in supportedLocales) {
                if (supportedLocale.languageCode == locale?.languageCode) {
                  return supportedLocale;
                }
              }
              // If the locale is not supported, use the first one
              return supportedLocales.first;
            },
            builder: (context, child) => ResponsiveBreakpoints.builder(child: child!, breakpoints: [
              const Breakpoint(start: 0, end: 450, name: MOBILE),
              const Breakpoint(start: 451, end: 800, name: TABLET),
            ]),
            home: SubmitIssues(isLastScreen: false,),
          );
        }),
  );
}
