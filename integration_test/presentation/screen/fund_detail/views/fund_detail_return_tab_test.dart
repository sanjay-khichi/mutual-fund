import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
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
    testWidgets('Fund detail return tab integration testing', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: providers,
          child: MaterialApp(
            home: Scaffold(
                body: NavigationScreen(
              navigate: {"navigate": 0},
            )),
            navigatorKey: NavigationService.navigatorKey,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.dragUntilVisible(
          find.text("Popular funds"), find.byKey(const ValueKey("dashboard_scroll")), const Offset(-250, 0));

      // Tap on the first card with the key 'common_list_card'
      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);

      // Tap on the "Return" tab
      await tester.tap(find.text('Return'));
      await tester.pumpAndSettle(); // Wait for animations to complete

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
      await addDelay(2000);

      ////////////CALCULATOR  ///////////////////////
      await tester.tap(find.byKey(const ValueKey("1Y")));
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("3Y")));
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("5Y")));
      await addDelay(1000);

      ////////////SCROLL  DOWN ///////////////////////
      final sliderFinder = find.byType(FlutterSlider);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(100, 0));
      await addDelay(1000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(50, 0));
      await addDelay(1000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(10, 0));
      await tester.pump();
      await addDelay(1000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(30, 0));
      await tester.pump();
      await addDelay(1000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
      await tester.pumpAndSettle();
      await addDelay(2000);

      // ////////////KNOW MORE ///////////////////////
      // await tester.tap(find.text(knowMore));
      // await tester.pumpAndSettle();
      // await addDelay(3000);
      //
      // await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      // await tester.pumpAndSettle();
      // await addDelay(2000);

      await tester.pump();
    });
  });
}
*/
