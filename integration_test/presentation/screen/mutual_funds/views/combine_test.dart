import 'dart:io';
import 'package:camera/camera.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/common/custom_container_form_field.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_view_all_screen.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_one.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/upi_page.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';
import 'package:integration_test/integration_test.dart';
import 'package:responsive_framework/responsive_framework.dart';
// Import your necessary files and classes here

void main() {
  //WidgetsFlutterBinding.ensureInitialized();
  Config.appFlavor = Flavor.UAT;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  int orderId = DateTime.now().millisecondsSinceEpoch;
  group('Combine Test', () {
//Nominee
    testWidgets('Add Nominee', (WidgetTester tester) async {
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
                    body: AddUpdateNomineeScreenOne(
                        isOnBoarding: true,
                        action: AddUpdateEnum.add,
                        list: [],
                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('why_add_nominee')));
      await tester.pumpAndSettle();
      expect(find.text(whyNominee), findsOneWidget);
      expect(find.text(whyNomineeDes), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('ok')));
      await tester.pumpAndSettle();
      //add first nominee
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
      await tester.pumpAndSettle(const Duration(seconds: 4));
      await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
      if (!Platform.isIOS) {
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(3000);
        await tester.tap(find.text("2020"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await tester.pumpAndSettle();
      }
      await tester.pumpAndSettle();
      final NavigatorState navigator = tester.state(find.byType(Navigator));
      navigator.pop();
      await tester.pump();

      if (!Platform.isIOS) {
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2003"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 350));
      await addDelay(5000);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); //here
      await tester.pumpAndSettle();

      //second nominee
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); //here
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('why_add_nominee')));
      await tester.pumpAndSettle();
      expect(find.text(whyNominee), findsOneWidget);
      expect(find.text(whyNomineeDes), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('ok')));
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      //need scroll here
      await tester.tap(find.byKey(const ValueKey('proceed')));
      await tester.pumpAndSettle();
      await addDelay(500);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('nominee_name')));
      await addDelay(3000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee2');
      await tester.pumpAndSettle(const Duration(seconds: 8));
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
      await addDelay(3000);
      if (!Platform.isIOS) {
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2003"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
      await addDelay(3000);
      await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-350, 250));
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
      await tester.pumpAndSettle();

      //third nominee
      await addDelay(5000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('nominee_name')));
      await addDelay(3000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee3');
      await tester.pumpAndSettle(const Duration(seconds: 5));
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
      if (!Platform.isIOS) {
        await addDelay(2000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(2000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.tap(find.text("2020"));
        await addDelay(2000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
      }
      //guardian flow
      await tester.pumpAndSettle();
      expect(find.text("Guardian Details"), findsOneWidget);
      expect(find.text("What is the relationship of guardian with nominee?"), findsOneWidget);
      await tester.enterText(find.byKey(const ValueKey('guardian_name')), 'GuardianName');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.enterText(find.byKey(const ValueKey('guardian_pan')), 'ALGPJ3319N');
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('proceed')));
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('select_relation_guardian')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed')));
      await tester.pumpAndSettle();
      await addDelay(2000);

      //continue third
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
      await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.enterText(find.byKey(const ValueKey('allocation_per')), '10');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await tester.pumpAndSettle();
      await addDelay(3000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed')));

      //nominee list
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('why_add_nominee')));
      await tester.pumpAndSettle();
      expect(find.text(whyNominee), findsOneWidget);
      expect(find.text(whyNomineeDes), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('ok')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('edit_nominee0')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.enterText(find.byKey(ValueKey('allocation_per')), '');
      await tester.pumpAndSettle();
      await addDelay(3000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('add_update_button')));
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.enterText(find.byKey(ValueKey('allocation_per')), '80');
      await tester.pumpAndSettle();
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await addDelay(10000);
      await tester.tap(find.byKey(ValueKey('add_update_button')));
      await addDelay(10000);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('edit_nominee1')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      // await tester.enterText(find.byKey(ValueKey('allocation_per')), '80');
      await tester.pumpAndSettle();
      await addDelay(1000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      // await tester.drag(
      //     find.byKey(ValueKey('nominee_scroll')), const Offset(400, 300));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed')));
      await tester.pumpAndSettle();
      await addDelay(10000);
      await tester.tap(find.byKey(const ValueKey('edit_nominee2')));
      await tester.pumpAndSettle();
      await addDelay(10000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      // await tester.enterText(find.byKey(ValueKey('allocation_per')), '80');
      await tester.pumpAndSettle();
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      // await tester.drag(
      //     find.byKey(ValueKey('nominee_scroll')), const Offset(400, 300));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed')));
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('allocation2')));
      // await tester.enterText(find.byKey(ValueKey('allocation2')), '20');
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('verify_otp'))); // should throw error
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('share_allocation_work')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('done')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('allocation0')));
      await tester.enterText(find.byKey(ValueKey('allocation0')), '40');
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(ValueKey('allocation1')));
      await tester.enterText(find.byKey(ValueKey('allocation1')), '40');
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(ValueKey('allocation2')));
      await tester.enterText(find.byKey(ValueKey('allocation2')), '20');
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(ValueKey('verify_otp'))); // should run success
      await tester.pumpAndSettle();
      await addDelay(4000);
      expect(find.text("Confirm OTP"), findsOneWidget);
      await addDelay(2000);
      // Finder customContainerTestFieldFinder =
      //     find.byType(CustomContainerTestField);
      // await tester.tap(customContainerTestFieldFinder);
      // await tester.pump();
      await tester.tap(find.byKey(ValueKey('otp_text_field')));
      await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '111111');
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '999999');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await addDelay(2000);
      tester.tap(find.byKey(ValueKey('confirm_otp_btn'))); //should work*/
      // await tester.pumpAndSettle();
      await addDelay(2000);
      tester.widget(find.byKey(ValueKey('done'))); //should work*/

      //  }
    });

    testWidgets('Second Add Nominee', (WidgetTester tester) async {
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
                    body: AddUpdateNomineeScreenOne(
                        action: AddUpdateEnum.add,
                        list: [],
                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}, isOnBoarding: true,),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('why_add_nominee')));
      await tester.pumpAndSettle();
      expect(find.text(whyNominee), findsOneWidget);
      expect(find.text(whyNomineeDes), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('ok')));
      await tester.pumpAndSettle();
      //add first nominee
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
      await tester.pumpAndSettle(const Duration(seconds: 4));
      await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
      if (!Platform.isIOS) {
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(3000);
        await tester.tap(find.text("2020"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await tester.pumpAndSettle();
      }
      await tester.pumpAndSettle();
      final NavigatorState navigator = tester.state(find.byType(Navigator));
      navigator.pop();
      await tester.pump();

      if (!Platform.isIOS) {
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2003"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 350));
      await addDelay(5000);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(10000);
      await tester.tap(find.byKey(ValueKey('add_update_button')));
      await addDelay(10000);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
      await tester.pumpAndSettle();

      //second nominee
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.pumpAndSettle();
      await addDelay(500);
      await tester.tap(find.byKey(const ValueKey('nominee_name')));
      await addDelay(3000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee2');
      await tester.pumpAndSettle(const Duration(seconds: 8));
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
      await addDelay(3000);
      if (!Platform.isIOS) {
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2001"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
      await addDelay(3000);
      await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-350, 250));
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('proceed')), warnIfMissed: false);
      await tester.pumpAndSettle();

      //third nominee
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('edit_nominee0')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee3');
      await tester.pumpAndSettle(const Duration(seconds: 5));
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
      await addDelay(3000);
      await tester.pumpAndSettle();
      tester.widget(find.byKey(ValueKey('proceed'))); // validation check
      //continue third

      //  }
    });

    testWidgets('Add Nominee 3rd Flow expand view more', (WidgetTester tester) async {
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
                    body: AddUpdateNomineeScreenOne(
                        action: AddUpdateEnum.add,
                        list: [],
                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}, isOnBoarding: true,),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await addDelay(3000);
      await tester.pumpAndSettle();
      //add first nominee
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(3));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(4));
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
      await tester.pumpAndSettle(const Duration(seconds: 4));
      await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
      if (!Platform.isIOS) {
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2000"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await addDelay(5000);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.tap(find.byKey(ValueKey('add_update_button')));
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(3));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(8));
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('back_key'))); // validation
    });

    testWidgets('OPT out from nominee', (WidgetTester tester) async {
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
                    body: AddUpdateNomineeScreenOne(
                        isOnBoarding: true,
                        action: AddUpdateEnum.add,
                        list: [],
                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await addDelay(5000);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await tester.tap(find.byKey(ValueKey('opt_out_text')));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('verify_opt_out')));
      await addDelay(5000);
      expect(find.text("Confirm OTP"), findsOneWidget);
      await addDelay(5000);
      tester.widget(find.byKey(ValueKey('confirm_otp_btn'))); //should throw error
      await tester.pumpAndSettle();
      Finder customContainerTestFieldFinder = find.byType(CustomContainerTestField);
      await tester.tap(customContainerTestFieldFinder);
      await tester.pump();
      await tester.tap(find.byKey(ValueKey('otp_text_field')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('confirm_otp_btn')));

      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '111111');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('confirm_otp_btn')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('otp_text_field')));
      Provider.of<ConfirmOtpVM>(NavigationService.navigatorKey.currentState!.context, listen: false)
          .textEditingController
          .clear();
      await addDelay(3000);
      await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '999999');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('confirm_otp_btn')));
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('done')));
    });

    testWidgets('nominee back test', (WidgetTester tester) async {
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
                    body: AddUpdateNomineeScreenOne(
                        isOnBoarding: true,
                        action: AddUpdateEnum.add,
                        list: [],
                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.tap(find.byKey(ValueKey('back_key')));
    });

    testWidgets('Add Nominee 3rd Screen back Flow expand view', (WidgetTester tester) async {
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
                    body: AddUpdateNomineeScreenOne(
                        isOnBoarding: true,
                        action: AddUpdateEnum.add,
                        list: [],
                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                );
              }),
        ),
      );
      await addDelay(3000);
      await tester.pumpAndSettle();
      //add first nominee
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(2));
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
      await tester.pumpAndSettle(const Duration(seconds: 4));
      await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
      if (!Platform.isIOS) {
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2000"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await addDelay(5000);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
      await tester.pumpAndSettle();
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.tap(find.byKey(ValueKey('add_update_button')));
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
      await tester.pumpAndSettle();

      //second nominee
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('nominee_name')));
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee2');
      await tester.pumpAndSettle(const Duration(seconds: 5));
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(2000);
      if (!Platform.isIOS) {
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2001"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await addDelay(2000);
      await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await addDelay(1000);
      await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.tap(find.byKey(ValueKey('proceed')), warnIfMissed: false);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).first);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(3));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('select_relation')).at(4));
      await addDelay(2000);
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('nominee_name')));
      await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee3');
      await tester.pumpAndSettle(const Duration(seconds: 5));
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await addDelay(2000);
      if (!Platform.isIOS) {
        await addDelay(3000);
        await tester.tap(find.byKey(const ValueKey('dob_text_field')));
        await addDelay(3000);
        expect(find.text("February 2024"), findsOneWidget);
        await addDelay(3000);
        await tester.tap(find.text("February 2024"));
        await addDelay(2000);
        await tester.drag(find.text("2024"), const Offset(300, 250));
        await addDelay(3000);
        await tester.tap(find.text("2002"));
        await addDelay(3000);
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();
        FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      }
      await addDelay(3000);
      await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
      await tester.tap(find.byKey(const ValueKey('allocation_per')));
      await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
      FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
      await tester.tap(find.byKey(ValueKey('proceed')), warnIfMissed: false);
      await tester.tap(find.byKey(ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('back_key')));
    });

//===========================

//======Onetime and payment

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

    //====================End Onetime

    //==========Portfolio

    testWidgets('Portfolio Module renders properly', (WidgetTester tester) async {
      await tester.pumpWidget(
        ScreenUtilInit(
            designSize: const Size(360, 690),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (_, child) {
              return MultiProvider(
                providers: providers,
                child: MaterialApp(
                  // home: PortfolioScreen(),
                  home: NavigationScreen(
                    navigate: {"navigate": 0},
                  ),
                  navigatorKey: NavigationService.navigatorKey,
                ),
              );
            }
        ),
      );

      await addDelay(10000);
      await tester.tap(find.byKey(const ValueKey('view investments')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);

      final tabPortfolioBarFinder = find.byKey(ValueKey('plTabBar'));
      await tester.tapAt(tester.getCenter(tabPortfolioBarFinder) + const Offset(50.0, 0.0));
      await tester.pump();
      await addDelay(2000);

      await tester.fling(find.byKey(ValueKey('portfolioScroll')), Offset(0, -200), 1000);
      await tester.pumpAndSettle();

      await tester.fling(find.byKey(ValueKey('portfolioScroll')), Offset(0, 200), 1000);
      await tester.pumpAndSettle();

      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('myMutualFundItemTap')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);

      // await tester.tap(find.byKey(const ValueKey('back_key')));
      // await tester.pumpAndSettle();
      //
      // await tester.tap(find.byKey(const ValueKey('myMutualFundItemTap')).first);
      // await tester.pumpAndSettle();
      // await addDelay(2000);

      final tabBarFinder = find.byKey(ValueKey('myTabBar'));
      await tester.tapAt(tester.getCenter(tabBarFinder) + const Offset(50.0, 0.0));
      await tester.pump();
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('goForDetail')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(2000);

      await tester.fling(find.byKey(ValueKey('mySingleChildScrollView')), Offset(0, -200), 1000);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('viewAll')));
      await tester.pumpAndSettle();
      await addDelay(2000);

      final allTransactionTabBarFinder = find.byKey(ValueKey('tabBar'));
      await tester.tapAt(tester.getCenter(allTransactionTabBarFinder) + const Offset(50.0, 0.0));
      await tester.pump();
      await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('investmentOrderItem')).first);
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('filterButton')));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('clearAll')));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderStatusFilterItem')).first);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderFilterRight')).first);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderFilterRight')).at(1));
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderFilterRight')).at(3));
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderFilterRight')).first);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderStatusFilterItem')).at(1));
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('orderFilterDate')).first);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(3000);
    });


    //end portfolio

    testWidgets('DashboardModule Module renders properly', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('camera_view')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      //await tester.tap(find.byKey(const ValueKey('capture_tourch')));
      // await tester.pumpAndSettle();
      await addDelay(2000);
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('capture_selfie')));
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('cancel_selfie')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('capture_selfie')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(20000);

      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(4000);
      await tester.tap(find.byKey(const ValueKey('signature')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('clear')));
      await tester.pumpAndSettle();
      await addDelay(4000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('showBottomSheet')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('gallery_tap')));
      await tester.pumpAndSettle();
      await addDelay(15000);
      await tester.tap(find.byKey(const ValueKey('CupertinoBtn')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(20000);
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(20000);
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(20000);
      //await tester.;
      await tester.tapAt(Offset(12.5, 60));
      // await tester.tap(find.textContaining("Allow"));
      await tester.pumpAndSettle();
      await addDelay(40000);
      await tester.tapAt(Offset(188.0, 272.9));
      await tester.pumpAndSettle();
      await addDelay(40000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(6000);
      activeMfVM.getNomineeBanner();
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getAccountCreationInProgress();
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMapping();
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingAccountCreationInProgress();
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingDeactivated();
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNull();
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNull(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullOnHold(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullLegacy(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullUnknown(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullRejected(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNull(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullESignRequired(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullESignRequired(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullPending(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullExpired(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullSubmitted(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullSuccessful(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullReject(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullKycRejected(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullKycOnhold(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullKycUnknown(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);
      activeMfVM.getActionReasonMappingKYCStatusNotNullKycDeactivated(tester);
      await tester.pumpAndSettle();
      await addDelay(3000);

      ///End of CKYC flow
    });

    testWidgets('11KYC Check ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(1000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateStatusUnderRejected();
      await addDelay(10000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);

      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      await tester.pumpAndSettle();
    });

    testWidgets('KYC Check1 ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      activeMfVM.getActivateStatusUnderProcess();
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
    });

    testWidgets('KYC Check2 ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateStatusUnderDeactivated();
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
    });

    testWidgets('KYC Check3 ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateStatusUnderOnHold();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);
    });

    testWidgets('KYC Check4 ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateStatusUnderUnknown();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      await tester.pumpAndSettle();
    });

    testWidgets('KYC Check5 ', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title
      await tester.pumpAndSettle();
      await addDelay(3000);

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateStatusUnderLegacy();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
    });

    testWidgets('CountryAdd', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      ///Start KYC
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM =
          Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context, listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(5000);
      //banner_title

      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateCountryBirth();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(6000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('country_sheet')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('close_bottom_sheet')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('country_sheet')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "In");
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('country_list')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();

      ///End of CKYC flow
    });

    testWidgets('Fund detail Research tab integration testing', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);

      await tester.tap(find.byKey(const ValueKey('search_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.enterText(
          find.byKey(const ValueKey('search_text_field')), "SBI Equity Hybrid Fund - Direct(IDCW)");
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('common_card')).first);
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.pumpAndSettle();
      // await addDelay(2000);

      // Tap on the "Research" tab
      await tester.tap(find.text('Research'));
      await tester.pumpAndSettle();
      //await addDelay(2000);

      ////////////CALCULATOR  ///////////////////////
      await tester.tap(find.byKey(const ValueKey("Equity")));
      await tester.pumpAndSettle();
      //await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Debt")));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -600));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("view_all_fund_holdings")));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("search_bottom_sheet_close")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -300));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey("view_all_instrument")));
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey("search_bottom_sheet_close")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -300));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("view_all_advanced_ratio")));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("close_bottom_sheet")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -600));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("view_all_exit")));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("close_bottom_sheet")));
      await tester.pumpAndSettle();
      await addDelay(1000);
      // await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Other")));
      await tester.pumpAndSettle();
      // await addDelay(1000);
      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, 2000));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey("Equity")));
      await tester.pumpAndSettle();
      // await addDelay(1000);
      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -600));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("view_all0")));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey("search_bottom_sheet_close")));
      await tester.pumpAndSettle();
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("Debt")));
      await tester.pumpAndSettle();
      //await addDelay(1000);

      ////////////SCROLL DOWN ///////////////////////
      // Get the screen height
      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -200));
      await tester.pumpAndSettle();
      // await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -300));
      await tester.pumpAndSettle();
      // await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -600));
      await tester.pumpAndSettle();
      // await addDelay(1000);

      await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -100));
      await tester.pumpAndSettle();
      // await addDelay(1000);
      // await tester.pump();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
    });

    testWidgets('Fund detail news tab integration testing', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      final customScrollViewFinder2 = find.byKey(ValueKey("dashboard_scroll"));
      final screenHeight = tester.binding.window.physicalSize.height;

      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);

      //Fund detail overview tab integration testing==========================

      // await tester.pumpAndSettle();
      //await addDelay(2000);

      // Tap on the first card with the key 'common_list_card'
      await tester.tap(find.byKey(const ValueKey('search_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "HDFC Liquid Fund (IDCW-W)");
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('common_card')).first);
      await tester.pumpAndSettle();
      await addDelay(5000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
      await tester.pumpAndSettle();
      // await addDelay(2000);

      ////////////EXPENSE RATIO ///////////////////////
      await tester.tap(find.byKey(ValueKey(expenseRatio)));
      await tester.pumpAndSettle();
      //await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      // await addDelay(2000);

      ////////////LOCK IN PERIOD ///////////////////////
      await tester.tap(find.byKey(ValueKey(lockInPeriod)));
      await tester.pumpAndSettle();
      // await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      //await addDelay(2000);

      ////////////LOCK IN PERIOD ///////////////////////

      /* await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -100.0));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(ValueKey('Fund Benchmark')));
      await tester.pumpAndSettle();
      // await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();*/
      //await addDelay(2000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -400.0));
      await tester.pumpAndSettle();
      await addDelay(2000);

      ////////////DIVIDEND YIELD ///////////////////////
      /*await tester.tap(find.byKey(ValueKey(dividendYield)));
      await tester.pumpAndSettle();
      // await addDelay(2000);

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();*/

      await tester.tap(find.byKey(ValueKey("know more")).first);
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await addDelay(2000);
      final customCalculatorScrollViewFinder1 = find.byType(CustomScrollView);
      final screenHeightCalculator1 = tester.binding.window.physicalSize.height;
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customCalculatorScrollViewFinder1,
          screenHeight: screenHeightCalculator1,
          offsetFraction: -6,
          velocity: 4000.0);
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      //await addDelay(2000);

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -400.0));
      await tester.pumpAndSettle();
      //await addDelay(2000);

      // Tap on the first card with the key 'common_list_card'
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customScrollViewFinder2,
          screenHeight: screenHeight,
          offsetFraction: -0.5,
          velocity: 1000.0);
      await tester.pumpAndSettle();
      await addDelay(1000);

      // await addDelay(2000);
      //============Fund detail return tab integration testing

      // Tap on the first card with the key 'common_list_card'
      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await tester.pumpAndSettle();
      //await addDelay(2000);

      // Tap on the "Return" tab
      await tester.tap(find.text('Return'));
      await tester.pumpAndSettle(); // Wait for animations to complete

      ////////////SCROLL DOWN ///////////////////////
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -300.0));
      await tester.pumpAndSettle();
      //await addDelay(2000);

      ////////////CALCULATOR  ///////////////////////
      //"1 Y", "3 Y", "5 Y"
      await tester.tap(find.byKey(const ValueKey("1 Y")).first);
      await tester.pumpAndSettle();
      //await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("3 Y")).first);
      await tester.pumpAndSettle();
      //await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("5 Y")).first);
      await tester.pumpAndSettle();
      final lineChartFinder =
          find.byType(LineChart).first; // Replace LineChart with the actual type of your chart widget

      // Simulate a hover action on the LineChart
      await tester.ensureVisible(lineChartFinder);
      await tester.longPress(lineChartFinder);
      // await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey("expansionTile")).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey("expansionTile")).at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey("expansionTile")).at(2));
      await tester.pumpAndSettle();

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
      await tester.tap(find.byKey(const ValueKey('back_key')));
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

      ///Investment Calculator
      ///

      await tester.tap(find.byKey(const ValueKey('back_key')));
      await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mf_ic_search')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await addDelay(2000);
      await tester.pumpAndSettle();
      final customScrollViewFinder1 = find.byKey(ValueKey("dashboard_scroll"));
      final screenHeight1 = tester.binding.window.physicalSize.height;
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customScrollViewFinder1,
          screenHeight: screenHeight1,
          offsetFraction: 0.8,
          velocity: 1000.0);
      await addDelay(1000);
    });

    testWidgets('Investment calculator', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      final customScrollViewFinder2 = find.byKey(ValueKey("dashboard_scroll"));
      final screenHeight = tester.binding.window.physicalSize.height;

      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(2000);

      ///Investment Calculator
      ///

      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mf_ic_search')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.pumpAndSettle();
      final customScrollViewFinder1 = find.byKey(ValueKey("dashboard_scroll"));
      final screenHeight1 = tester.binding.window.physicalSize.height;
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customScrollViewFinder1,
          screenHeight: screenHeight1,
          offsetFraction: 0.8,
          velocity: 1000.0);
      await addDelay(1000);

      await tester.tap(find.byKey(const ValueKey('knowInvestmentAmount')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('totalInvestment')), "1000");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('totalInvestment')), "5");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('totalInvestment')), "2500");
      await tester.pumpAndSettle();
      final sliderFinder12 = find.byType(FlutterSlider).first;
      await tester.drag(sliderFinder12, const Offset(100, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder12, const Offset(50, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder12, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('timePeriodInvestment')), "3");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('timePeriodInvestment')), "0");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('timePeriodInvestment')), "2");
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      final sliderFinder1 = find.byType(FlutterSlider).at(1);

      await tester.drag(sliderFinder1, const Offset(100, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder1, const Offset(50, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder1, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('rateInvestment')), "10");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('rateInvestment')), "0");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('rateInvestment')), "7");
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      final sliderFinder2 = find.byType(FlutterSlider).last;

      await tester.drag(sliderFinder2, const Offset(100, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder2, const Offset(50, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder2, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);
      await tester.pumpAndSettle();

      //=========
      final singleChildScroll = find.byType(SingleChildScrollView).first;
      await tester.drag(singleChildScroll, const Offset(0, 50));
      await tester.tap(find.byKey(const ValueKey('knowTargetAmount')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('targetInvestment')), "1000");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('targetInvestment')), "5");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('targetInvestment')), "2500");
      await tester.pumpAndSettle();
      final sliderFinder3 = find.byType(FlutterSlider).first;
      await tester.drag(sliderFinder3, const Offset(100, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder3, const Offset(50, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder3, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('timePeriodInvestment')), "3");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('timePeriodInvestment')), "0");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('timePeriodInvestment')), "2");
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      final sliderFinder4 = find.byType(FlutterSlider).at(1);

      await tester.drag(sliderFinder4, const Offset(100, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder4, const Offset(50, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder4, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('rateInvestment')), "10");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('rateInvestment')), "0");
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('rateInvestment')), "7");
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();
      final sliderFinder5 = find.byType(FlutterSlider).last;

      await tester.drag(sliderFinder5, const Offset(100, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder5, const Offset(50, 0));
      await addDelay(1000);
      // Drag the slider
      await tester.drag(sliderFinder5, const Offset(70, 0));
      await tester.pump();
      await addDelay(1000);
      await tester.pump();
      final singleChildScroll1 = find.byType(SingleChildScrollView).first;
      await tester.drag(singleChildScroll1, const Offset(0, 100));
      await addDelay(3000);
      await tester.pumpAndSettle();
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customScrollViewFinder2,
          screenHeight: screenHeight,
          offsetFraction: 0.5,
          velocity: 1000.0);
      await addDelay(1000);

      ///End of CKYC flow
    });

    testWidgets('Dashboard, News Section', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(2000);
      final customScrollViewFinder = find.byType(CustomScrollView);
      final screenHeight = tester.binding.window.physicalSize.height;
      await tester.dragUntilVisible(
          find.text("Popular funds"), find.byKey(const ValueKey("dashboard_scroll")), const Offset(-250, 0));
      await addDelay(2000);
      //===============Fund detail news tab integration testing

      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await tester.pumpAndSettle();
      //await addDelay(2000);

      // Tap on the "News" tab
      await tester.tap(find.text('News'));
      await tester.pumpAndSettle();
      //await addDelay(1000);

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
      // await tester.pumpAndSettle();
      // expect(find.byType(NewsDetailScreen), findsOneWidget);
      // await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      //await addDelay(1000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('Navigate to NewsViewAllScreen')).first);
      await tester.pumpAndSettle();
      expect(find.byType(NewsViewAllScreen), findsOneWidget);
      // await addDelay(1000);
      await tester.pumpAndSettle();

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

      await tester.tap(find.byKey(const ValueKey('navigate_to_newsDetailScreen')).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();

      ///End of CKYC flow
    });

    testWidgets('Dashboard,  and Search', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(2000);
      //await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('search_key')));
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('recent_view_all')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('search_bottom_sheet_fund_details')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_bottom_sheet_close')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "XYZSD  ");
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('clear_button')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "HDFC");
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('common_card')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('watch_like')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('snackbar')));
      await tester.pumpAndSettle();

      // await tester.tap(find.byKey(const ValueKey('back_key')));
      // await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('search_sort')));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('clear_all')));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('close_bottom_sheet')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_filter')));
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('parent_category')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('search_multi_option')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('search_multi_option')).at(2));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('search_multi_option')).at(3));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('parent_category')).last);
      await tester.pumpAndSettle();
      //watch_single_sublist_option

      await tester.tap(find.byKey(const ValueKey('search_single_option')).first);
      await tester.pumpAndSettle();

      // await tester.tap(find.byKey(const ValueKey('search_single_sublist_option')).first);
      //  await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await addDelay(1000);
    });

    testWidgets('Dashboard, WatchList', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(2000);
      //await addDelay(2000);

      //WatchList===========

      await tester.tap(find.byKey(const ValueKey('watch_list_card')).first);
      await tester.pumpAndSettle();
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_like')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_list_view_all')));
      await tester.pumpAndSettle();
      await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('watch_filter')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('clear_all')));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('parent_category')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_multi_option')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_multi_option')).at(2));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('watch_multi_option_checkbox')).at(2));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('parent_category')).last);
      await tester.pumpAndSettle();
      //watch_single_sublist_option

      await tester.tap(find.byKey(const ValueKey('watch_single_option')).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('watch_single_option_radio')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_single_sublist_option')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_sort')));
      await tester.pumpAndSettle();
      await addDelay(1000);
      await tester.tap(find.byKey(const ValueKey('parent_category')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_multi_option')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_multi_option')).at(2));
      await tester.pumpAndSettle();
      // await tester.tap(find.byKey(const ValueKey('watch_multi_option')).at(3));
      // await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('parent_category')).last);
      await tester.pumpAndSettle();
      //watch_single_sublist_option

      await tester.tap(find.byKey(const ValueKey('watch_single_option')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_single_sublist_option')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('bottomSheetOkay')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('watch_fund_detail')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('see_more')));
      await tester.pumpAndSettle();
      //await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('search_bottom_sheet_close')));
      await tester.pumpAndSettle();
      // await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('see_more')));
      await tester.pumpAndSettle();
      // await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('fund_bottom_sheet')).first);
      await tester.pumpAndSettle();
      //await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('search_text_field')));
      await tester.pumpAndSettle();
      // await addDelay(5000);
      await tester.enterText(find.byKey(const ValueKey('search_text_field')), "HDFC ");
      await tester.pumpAndSettle();
      await addDelay(1500);
      await tester.tap(find.byKey(const ValueKey('watch_like')).first);
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('fund_search')).first);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();

      ///End of CKYC flow
    });

    testWidgets('Dashboard, Popular Funds', (WidgetTester tester) async {
      // Build the WatchListCardView widget
      await tester.pumpWidget(initialWidget());

      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(2000);
      //await addDelay(2000);

      // await addDelay(5000);
      await tester.dragUntilVisible(
          find.text("Popular funds"), find.byKey(const ValueKey("dashboard_scroll")), const Offset(-250, 0));
      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      //await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('watch_like')).at(1));
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('common_list_view_all')));
      await tester.pumpAndSettle();
      await addDelay(2000);
      final customCalculatorScrollViewFinder1 = find.byType(CustomScrollView);
      final screenHeightCalculator1 = tester.binding.window.physicalSize.height;
      await smoothScroll(
          tester: tester,
          customScrollViewFinder: customCalculatorScrollViewFinder1,
          screenHeight: screenHeightCalculator1,
          offsetFraction: -0.5,
          velocity: 1000.0);
      await addDelay(1000);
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
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('common_card')).first);
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      // await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      //await addDelay(2000);
      await tester.pumpAndSettle();
      //==========Fund detail graph integration testing=================
      // Tap on the first card with the key 'common_list_card'
      await tester.tap(find.byKey(const ValueKey('common_list_card')).first);
      //await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('1 M')).first);
      // await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('3 M')).first);
      //await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('1 Y')).first);
      //await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('1 Y')).first);
      //await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('5 Y')).first);
      //await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('ALL')).first);
      //await addDelay(2000);
      await tester.pumpAndSettle();
      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -200.0));
      await tester.pumpAndSettle();
      // await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      // await addDelay(2000);
      //await tester.pump();
      await tester.pumpAndSettle();

      ///End of CKYC flow
    });

    // Nominee Flow

    // Add more test cases for different scenarios and interactions within WatchListCardView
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
              DefaultMaterialLocalizations.delegate,
              DefaultWidgetsLocalizations.delegate,
              DefaultCupertinoLocalizations.delegate
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('hi'),
              Locale('gu'),
              Locale('be'),
            ],
            //home: const WithdrawalPage(),
            //home: const MutualFunds(),
            builder: (context, child) => ResponsiveBreakpoints.builder(child: child!, breakpoints: [
              const Breakpoint(start: 0, end: 450, name: MOBILE),
              const Breakpoint(start: 451, end: 800, name: TABLET),
            ]),
            home: NavigationScreen(
              navigate: {"navigate": 0},
            ),
          );
        }),
  );
}
