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
    testWidgets('Fund detail tabs integration testing', (WidgetTester tester) async {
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

      // Tap on the first card with the key 'common_list_card'
      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('tabKey')));
      await tester.pumpAndSettle();

      // Tap on the "Return" tab
      await tester.tap(find.text('Return'));
      await tester.pumpAndSettle(); // Wait for animations to complete

      // Tap on the "Research" tab
      await tester.tap(find.text('Research'));
      await tester.pumpAndSettle();

      // Tap on the "News" tab
      await tester.tap(find.text('News'));
      await tester.pumpAndSettle();

      // Add assertions or further interactions after switching to the "News" tab

      // Optionally, test switching back to another tab
      await tester.tap(find.text('Overview'));
      await tester.pumpAndSettle();
      await addDelay(2000);

      // Pump again if necessary
      await tester.pump();
    });
  });
}
*/
