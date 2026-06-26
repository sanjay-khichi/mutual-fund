import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/add_upi_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/upi_page.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/custom_container_form_field.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';


/*
void main() {
  Config.appFlavor = Flavor.DEV;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  int orderId = DateTime.now().millisecondsSinceEpoch;
  group('One Time test', () {


    testWidgets('One Time checkout renders properly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: providers,
          child: ScreenUtilInit(
              designSize: const Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_, child) {
                return MaterialApp(
                  home: Scaffold(
                    body: NavigationScreen(
                      navigate: {"navigate": 0},
                    ),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await tester.pumpAndSettle();
      await addDelay(3000);
      final nomineeVM =
      Provider.of<NomineeListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
      await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_key')));
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await addDelay(2000);
      await tester.enterText(
          find.byKey(const ValueKey('search_text_field')), "Aditya Birla SL Equity Hybrid '95 Fund (G)");
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('common_card')).first);
      await addDelay(2000);
      await tester.pumpAndSettle();
      await addDelay(7000);
      // Simulate a scroll by using gesture
      await tester.drag(
        find.byKey(const ValueKey('one_time')),
        const Offset(-250, 0),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.ensureVisible(find.byKey(const ValueKey('one_time')));
      await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('one_time')));
      // await addDelay(12000);
      await tester.pumpAndSettle();
      nomineeVM.getIsNomineeInvested();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('try_return_calculator')));
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.pumpAndSettle();

      ////////////SCROLL  DOWN ///////////////////////
      final sliderFinder = find.byType(FlutterSlider);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(100, 0));
      await addDelay(3000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(50, 0));
      await addDelay(3000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(70, 0));
      await tester.pump();
      await addDelay(3000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(10, 0));
      await tester.pump();
      await addDelay(3000);

      // Drag the slider
      await tester.drag(sliderFinder, const Offset(30, 0));
      await tester.pump();
      await addDelay(3000);
      Navigator.of(NavigationService.navigatorKey.currentContext!).pop();

      await addDelay(5000);
      await tester.tap(find.byKey(ValueKey('quick_fund_bottomsheet')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('quick_find_subtitle')));
      await tester.ensureVisible(find.byKey(const ValueKey('year_return')));
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('year_return')));
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('year_return')));
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('year_return')));
      await addDelay(3000);
      Navigator.of(NavigationService.navigatorKey.currentContext!).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('invest'))); // will show error
      await addDelay(3000);
      await tester.tap(find.text('+5,000'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('+2,000'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('+1,000'));
      await tester.pumpAndSettle();

      // Tap on the 'Invest' button
      await tester.tap(find.byKey(ValueKey('invest')));
      await tester.pumpAndSettle();
      await addDelay(8000);
      //expect(find.byKey(const ValueKey("resend_otp_text")), findsOneWidget);
      //await addDelay(3000);
      tester.widget(find.byKey(ValueKey('confirm_otp_btn'))); //should throw error
      await tester.pumpAndSettle();
      Finder customContainerTestFieldFinder = find.byType(CustomContainerTestField);
      await tester.tap(customContainerTestFieldFinder);
      await tester.pump();
      await tester.tap(find.byKey(ValueKey('otp_text_field')));
      await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '111111');
      tester.widget(find.byKey(ValueKey('confirm_otp_btn'))); //should work
      await addDelay(3000);
    });
    testWidgets('Payment flow Intent fire', (WidgetTester tester) async {
      await tester.pumpWidget(MultiProvider(
          providers: providers,
          child: ScreenUtilInit(
              designSize: const Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_, child) {
                return MaterialApp(
                    home: Scaffold(body: UpiPaymentSelectPage(orderId: "$orderId", amount: '1')),
                    navigatorKey: NavigationService.navigatorKey);
              })));

      await addDelay(3000);
      await addDelay(4000);
      await tester.tap(find.byKey(const ValueKey('addViaUpiApps')).first);
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('confirmButton')));

      await addDelay(5000);
      await tester.tapAt(Offset(74.9, 663.8));
      await addDelay(10000);

      await addDelay(10000);
    });

    testWidgets('Payment flow Accept Request', (WidgetTester tester) async {
      await tester.pumpWidget(MultiProvider(
          providers: providers,
          child: ScreenUtilInit(
              designSize: const Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_, child) {
                return MaterialApp(
                    home:
                    Scaffold(body: UpiPaymentSelectPage(orderId: (orderId + 1).toString(), amount: '1')),
                    navigatorKey: NavigationService.navigatorKey);
              })));

      await addDelay(3000);

      await addDelay(4000);

      await tester.tap(find.byKey(const ValueKey('upiEnterBottomSheet')));
      await addDelay(2000);
      await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('close_bottom_sheet')));
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('confirmButton')));
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('upiEnterBottomSheet')).first);
      await addDelay(2000);
      await tester.enterText(
          find.byKey(const ValueKey('upi_text_field')), "${DateTime.now().millisecondsSinceEpoch}@upi");
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('upiSubmitButton')).first);
      await addDelay(2000);
      await addDelay(2000);
      // await tester.ensureVisible(find.byKey(const ValueKey('upiList')));

      //await addDelay(2000);
      // await tester.tap(find.byKey(const ValueKey('upiListItem')).first);
      debugPrint('tapped on upiListItem');
      // await addDelay(2000);
      // await tester.tap(find.byKey(const ValueKey('addViaUpiApps')).first);
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('confirmButton')));
      await addDelay(10000);
    });

  });
}
*/
