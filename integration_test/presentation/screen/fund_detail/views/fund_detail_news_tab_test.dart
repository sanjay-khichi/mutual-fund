import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_view_all_screen.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';

/*
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Config.appFlavor = Flavor.UAT;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  group('Fund detail test', () {
    testWidgets('Fund detail news tab integration testing', (WidgetTester tester) async {
      await tester.pumpWidget(MultiProvider(
        providers: providers,
        child: MaterialApp(
          home: MutualFundsApp(dark: "dark"),
          // home:  Scaffold(body: NavigationScreen(navigate: {"navigate":0},)), navigatorKey: NavigationService.navigatorKey),
        ),
      ));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.dragUntilVisible(
          find.text("Popular funds"), find.byKey(const ValueKey("dashboard_scroll")), const Offset(-250, 0));

      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);

      // Tap on the "News" tab
      await tester.tap(find.text('News'));
      await tester.pumpAndSettle();
      await addDelay(1000);

      final customScrollViewFinder = find.byType(CustomScrollView);
      final screenHeight = tester.binding.window.physicalSize.height;
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customScrollViewFinder,
          screenHeight: screenHeight,
          offsetFraction: -0.5,
          velocity: 1000.0);
      await addDelay(1000);

      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customScrollViewFinder,
          screenHeight: screenHeight,
          offsetFraction: 0.5,
          velocity: 1000.0);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('Navigate to NewsDetailScreen')).first);
      await tester.pumpAndSettle();
      expect(find.byType(NewsDetailScreen), findsOneWidget);
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('newsDetailBack')));
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('Navigate to NewsViewAllScreen')).first);
      await tester.pumpAndSettle();
      expect(find.byType(NewsViewAllScreen), findsOneWidget);
      await addDelay(1000);

      final listViewBuilder = find.byType(ListView);
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: listViewBuilder,
          screenHeight: screenHeight,
          offsetFraction: -0.5,
          velocity: 1000.0);
      await addDelay(1000);

      await smoothScroll(
          tester: tester,
          customScrollViewFinder: listViewBuilder,
          screenHeight: screenHeight,
          offsetFraction: -0.5,
          velocity: 1000.0);
      await addDelay(1000);

      await smoothScroll(
          tester: tester,
          customScrollViewFinder: listViewBuilder,
          screenHeight: screenHeight,
          offsetFraction: 0.5,
          velocity: 1000.0);
      await addDelay(1000);

      await smoothScroll(
          tester: tester,
          customScrollViewFinder: listViewBuilder,
          screenHeight: screenHeight,
          offsetFraction: 0.5,
          velocity: 1000.0);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('back_news_key')));
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await addDelay(3000);
      await tester.pump();
    });
  });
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
*/
