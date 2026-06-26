import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
    testWidgets('Fund detail research tab integration testing', (WidgetTester tester) async {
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
      await tester.tap(find.text('Research'));
      await tester.pumpAndSettle();
      await addDelay(2000);

      ////////////CALCULATOR  ///////////////////////
      await tester.tap(find.byKey(const ValueKey("Equity")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Debt")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Other")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Equity")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Debt")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      ////////////SCROLL DOWN ///////////////////////
      // Get the screen height
      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -200));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -300));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -600));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -100));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.pump();
    });
  });
}
*/
