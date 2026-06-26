import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/upi_page.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';

import '../fund_detail/views/fund_detail_news_tab_test.dart';

/*
void main() {
  Config.appFlavor = Flavor.UAT;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  group('Payment Flow Test', () {
    testWidgets('Payment flow testing', (WidgetTester tester) async {
      await tester.pumpWidget(MultiProvider(
          providers: providers,
          child: ScreenUtilInit(
              designSize: const Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_, child) {
                return MaterialApp(
                    home: Scaffold(body: UpiPaymentSelectPage(orderId: "3251365", amount: '1')),
                    navigatorKey: NavigationService.navigatorKey);
              })));
      await addDelay(4000);
      await tester.tap(find.byKey(const ValueKey('addViaUpiApps')).first);
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('upiEnterBottomSheet')));
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('close_bottom_sheet')));
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('confirmButton')));
      await addDelay(2000);
      // await tester.tap(find.byKey(const ValueKey('upiEnterBottomSheet')).first);
      // await addDelay(2000);
      // await tester.enterText(find.byKey(const ValueKey('upi_text_field')), '12356783@upi');
      // await addDelay(2000);
      // await tester.tap(find.byKey(const ValueKey('upiSubmitButton')).first);
      // await addDelay(2000);
      // await tester.enterText(find.byKey(const ValueKey('upi_text_field')), '1236783@upi');
      // await addDelay(2000);
      // await tester.tap(find.byKey(const ValueKey('upiSubmitButton')).first);
      await addDelay(2000);
      await tester.ensureVisible(find.byKey(const ValueKey('upiList')));

      final listViewBuilder = find.byType(SingleChildScrollView);
      final screenHeight = tester.binding.window.physicalSize.height;
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: listViewBuilder,
          screenHeight: screenHeight,
          offsetFraction: -0.5,
          velocity: 1000.0);
      await addDelay(1000);

      debugPrint('scrolling down');

      await smoothScroll(
          tester: tester,
          customScrollViewFinder: listViewBuilder,
          screenHeight: screenHeight,
          offsetFraction: 0.5,
          velocity: 1000.0);
      await addDelay(1000);

      debugPrint('scrolling up');

      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('upiListItem')).first);
      debugPrint('tapped on upiListItem');
      // await addDelay(2000);
      // await tester.tap(find.byKey(const ValueKey('addViaUpiApps')).first);
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('confirmButton')));
    });
  });
}
*/
