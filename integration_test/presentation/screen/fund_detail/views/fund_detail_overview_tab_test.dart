import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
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
    testWidgets('Fund detail overview tab integration testing', (WidgetTester tester) async {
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

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
      await addDelay(2000);

      ////////////EXPENSE RATIO ///////////////////////
      await tester.tap(find.byKey(ValueKey(expenseRatio)));
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await addDelay(2000);

      ////////////LOCK IN PERIOD ///////////////////////
      await tester.tap(find.byKey(ValueKey(lockInPeriod)));
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await addDelay(2000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -400.0));
      await addDelay(2000);

      ////////////DIVIDEND YIELD ///////////////////////
      await tester.tap(find.byKey(ValueKey(dividendYield)));
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      await addDelay(2000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -400.0));
      await tester.pumpAndSettle();
      await addDelay(2000);

      ////////////KNOW MORE OF FUND MANAGER ///////////////////////
      await tester.tap(find.text('know more').first);
      await tester.pumpAndSettle();
      await addDelay(3000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      await addDelay(2000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.pump();
    });
  });
}
*/
