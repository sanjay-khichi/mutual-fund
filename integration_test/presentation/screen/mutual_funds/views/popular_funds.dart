import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';
import 'package:integration_test/integration_test.dart';
// Import your necessary files and classes here
/*

void main() {
  //WidgetsFlutterBinding.ensureInitialized();
  Config.appFlavor = Flavor.UAT;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  group('PopularFunds widget test', () {
    testWidgets('PopularFunds renders properly', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(
        MultiProvider(
          providers: providers,
          child: MaterialApp(
            home: NavigationScreen(
              navigate: {"navigate": 0},
            ),
            navigatorKey: NavigationService.navigatorKey,
          ),
        ),
      );
      await addDelay(1000);
      await tester.pump();
      await addDelay(1000);
      await tester.dragUntilVisible(
          find.text("Popular funds"), find.byKey(const ValueKey("dashboard_scroll")), const Offset(-250, 0));
      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('watch_like')).first);
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('common_list_view_all')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "XYZSDD  ");
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('clear_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "HDFC");
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('common_card')).first);
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();

      await addDelay(1000);
    });

    // Add more test cases for different scenarios and interactions within WatchListCardView
  });

  // Add more groups for testing other widgets
}
*/
