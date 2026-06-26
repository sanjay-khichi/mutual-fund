import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';

// void main() {
//   // WidgetsFlutterBinding.ensureInitialized();
//   Config.appFlavor = Flavor.DEV;
//   final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
//   binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
//   group('Combine Test', () {
//     testWidgets('Portfolio Module renders properly', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         MultiProvider(
//           providers: providers,
//           child: MaterialApp(
//             // home: PortfolioScreen(),
//             home: NavigationScreen(
//               navigate: {"navigate": 0},
//             ),
//             navigatorKey: NavigationService.navigatorKey,
//           ),
//         ),
//       );
//
//       await addDelay(10000);
//       await tester.tap(find.byKey(const ValueKey('view investments')).first);
//       await tester.pumpAndSettle();
//       await addDelay(2000);
//
//       final tabPortfolioBarFinder = find.byKey(ValueKey('plTabBar'));
//       await tester.tapAt(tester.getCenter(tabPortfolioBarFinder) + const Offset(50.0, 0.0));
//       await tester.pump();
//       await addDelay(2000);
//
//       await tester.fling(find.byKey(ValueKey('portfolioScroll')), Offset(0, -200), 1000);
//       await tester.pumpAndSettle();
//
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('myMutualFundItemTap')).first);
//       await tester.pumpAndSettle();
//       await addDelay(2000);
//
//       await tester.tap(find.byKey(const ValueKey('backButton')));
//       await tester.pumpAndSettle();
//
//       await tester.tap(find.byKey(const ValueKey('myMutualFundItemTap')).first);
//       await tester.pumpAndSettle();
//       await addDelay(2000);
//
//       final tabBarFinder = find.byKey(ValueKey('myTabBar'));
//       await tester.tapAt(tester.getCenter(tabBarFinder) + const Offset(50.0, 0.0));
//       await tester.pump();
//       await addDelay(2000);
//
//       await tester.tap(find.byKey(const ValueKey('goForDetail')).first);
//       await tester.pumpAndSettle();
//       await addDelay(2000);
//
//       await tester.tap(find.byKey(const ValueKey('backButton')));
//       await tester.pumpAndSettle();
//       await addDelay(2000);
//
//       await tester.fling(find.byKey(ValueKey('mySingleChildScrollView')), Offset(0, -200), 1000);
//       await tester.pumpAndSettle();
//
//       await tester.tap(find.byKey(const ValueKey('viewAll')));
//       await tester.pumpAndSettle();
//       await addDelay(2000);
//
//       final allTransactionTabBarFinder = find.byKey(ValueKey('tabBar'));
//       await tester.tapAt(tester.getCenter(allTransactionTabBarFinder) + const Offset(50.0, 0.0));
//       await tester.pump();
//       await addDelay(2000);
//
//       await tester.tap(find.byKey(const ValueKey('investmentOrderItem')).first);
//       await tester.pumpAndSettle();
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('backButton')));
//       await tester.pumpAndSettle();
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('filterButton')));
//       await tester.pumpAndSettle();
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('clearAll')));
//       await tester.pumpAndSettle();
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderStatusFilterItem')).first);
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderFilterRight')).first);
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderFilterRight')).at(1));
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderFilterRight')).at(3));
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderFilterRight')).first);
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderStatusFilterItem')).at(1));
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('orderFilterDate')).first);
//       await addDelay(1000);
//
//       await tester.tap(find.byKey(const ValueKey('apply')));
//       await tester.pumpAndSettle();
//       await addDelay(3000);
//     });
//   });
// }
//
// Future<void> smoothScroll({
//   required WidgetTester tester,
//   required Finder customScrollViewFinder,
//   required double screenHeight,
//   required double offsetFraction,
//   required double velocity,
// }) async {
//   await tester.fling(customScrollViewFinder, Offset(0.0, screenHeight * offsetFraction), velocity);
//   await tester.pumpAndSettle();
// }
