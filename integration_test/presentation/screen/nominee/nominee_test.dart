import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_one.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/custom_container_form_field.dart';
import 'package:mf_flutter/presentation/utils/config.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/utils/providers.dart';
import 'package:provider/provider.dart';
import 'package:integration_test/integration_test.dart';
// Import your necessary files and classes here

// void main() {
//   Config.appFlavor = Flavor.DEV;
//   final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
//   binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
//
//   testWidgets('Add Nominee', (WidgetTester tester) async {
//     await tester.pumpWidget(
//       MultiProvider(
//         providers: providers,
//         child: ScreenUtilInit(
//             designSize: const Size(360, 690),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (_, child) {
//               return MaterialApp(
//                 home: Scaffold(
//                   body: AddUpdateNomineeScreenOne(
//                       action: AddUpdateEnum.add,
//                       list: [],
//                       onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
//                 ),
//                 navigatorKey: NavigationService.navigatorKey,
//               );
//             }),
//       ),
//     );
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('why_add_nominee')));
//     await tester.pumpAndSettle();
//     expect(find.text(whyNominee), findsOneWidget);
//     expect(find.text(whyNomineeDes), findsOneWidget);
//     await tester.tap(find.byKey(const ValueKey('ok')));
//     await tester.pumpAndSettle();
//     //add first nominee
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
//     await tester.pumpAndSettle(const Duration(seconds: 4));
//     await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
//     if (!Platform.isIOS) {
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(3000);
//       await tester.tap(find.text("2020"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await tester.pumpAndSettle();
//     }
//     await tester.pumpAndSettle();
//     final NavigatorState navigator = tester.state(find.byType(Navigator));
//     navigator.pop();
//     await tester.pump();
//
//     if (!Platform.isIOS) {
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2000"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await addDelay(5000);
//     await tester.pumpAndSettle();
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); //here
//     await tester.pumpAndSettle();
//
//     //second nominee
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('back_key')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); //here
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('why_add_nominee')));
//     await tester.pumpAndSettle();
//     expect(find.text(whyNominee), findsOneWidget);
//     expect(find.text(whyNomineeDes), findsOneWidget);
//     await tester.tap(find.byKey(const ValueKey('ok')));
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     //need scroll here
//     await tester.tap(find.byKey(const ValueKey('proceed')));
//     await tester.pumpAndSettle();
//     await addDelay(500);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('nominee_name')));
//     await addDelay(3000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee2');
//     await tester.pumpAndSettle(const Duration(seconds: 8));
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
//     await addDelay(3000);
//     if (!Platform.isIOS) {
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2001"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
//     await addDelay(3000);
//     await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-350, 250));
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//
//     //third nominee
//     await addDelay(5000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(const ValueKey('nominee_name')));
//     await addDelay(3000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee3');
//     await tester.pumpAndSettle(const Duration(seconds: 5));
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
//     if (!Platform.isIOS) {
//       await addDelay(2000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(2000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.tap(find.text("2020"));
//       await addDelay(2000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//     }
//     //guardian flow
//     await tester.pumpAndSettle();
//     expect(find.text("Guardian Details"), findsOneWidget);
//     expect(find.text("What is the relationship of guardian with nominee?"), findsOneWidget);
//     await tester.enterText(find.byKey(const ValueKey('guardian_name')), 'GuardianName');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.enterText(find.byKey(const ValueKey('guardian_pan')), 'ALGPJ3319N');
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('proceed')));
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('select_relation_guardian')).first);
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//
//     //continue third
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
//     await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.enterText(find.byKey(const ValueKey('allocation_per')), '10');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed')));
//
//     //nominee list
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('why_add_nominee')));
//     await tester.pumpAndSettle();
//     expect(find.text(whyNominee), findsOneWidget);
//     expect(find.text(whyNomineeDes), findsOneWidget);
//     await tester.tap(find.byKey(const ValueKey('ok')));
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(const ValueKey('edit_nominee0')));
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.enterText(find.byKey(ValueKey('allocation_per')), '');
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('add_update_button')));
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.enterText(find.byKey(ValueKey('allocation_per')), '80');
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await addDelay(1000);
//     await tester.tap(find.byKey(ValueKey('add_update_button')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('edit_nominee1')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     // await tester.enterText(find.byKey(ValueKey('allocation_per')), '80');
//     await tester.pumpAndSettle();
//     await addDelay(1000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     // await tester.drag(
//     //     find.byKey(ValueKey('nominee_scroll')), const Offset(400, 300));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed')));
//     await tester.pumpAndSettle();
//     await addDelay(1000);
//     await tester.tap(find.byKey(const ValueKey('edit_nominee2')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     // await tester.enterText(find.byKey(ValueKey('allocation_per')), '80');
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     // await tester.drag(
//     //     find.byKey(ValueKey('nominee_scroll')), const Offset(400, 300));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('back_key')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed')));
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('allocation2')));
//     // await tester.enterText(find.byKey(ValueKey('allocation2')), '20');
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('verify_otp'))); // should throw error
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('share_allocation_work')));
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(const ValueKey('done')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('allocation0')));
//     await tester.enterText(find.byKey(ValueKey('allocation0')), '40');
//     await tester.pumpAndSettle();
//     await addDelay(1000);
//     await tester.tap(find.byKey(ValueKey('allocation1')));
//     await tester.enterText(find.byKey(ValueKey('allocation1')), '40');
//     await tester.pumpAndSettle();
//     await addDelay(1000);
//     await tester.tap(find.byKey(ValueKey('allocation2')));
//     await tester.enterText(find.byKey(ValueKey('allocation2')), '20');
//     await tester.pumpAndSettle();
//     await addDelay(1000);
//     await tester.tap(find.byKey(ValueKey('verify_otp'))); // should run success
//     await tester.pumpAndSettle();
//     await addDelay(4000);
//     expect(find.text("Confirm OTP"), findsOneWidget);
//     await addDelay(2000);
//     // Finder customContainerTestFieldFinder =
//     //     find.byType(CustomContainerTestField);
//     // await tester.tap(customContainerTestFieldFinder);
//     // await tester.pump();
//     await tester.tap(find.byKey(ValueKey('otp_text_field')));
//     await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '111111');
//     await addDelay(2000);
//     await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '999999');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     tester.tap(find.byKey(ValueKey('confirm_otp_btn'))); //should work*/
//     // await tester.pumpAndSettle();
//     await addDelay(2000);
//     tester.widget(find.byKey(ValueKey('done'))); //should work*/
//
//     //  }
//   });
//
//   testWidgets('Add Nominee 2nd add Flow', (WidgetTester tester) async {
//     await tester.pumpWidget(
//       MultiProvider(
//         providers: providers,
//         child: ScreenUtilInit(
//             designSize: const Size(360, 690),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (_, child) {
//               return MaterialApp(
//                 home: Scaffold(
//                   body: AddUpdateNomineeScreenOne(
//                       action: AddUpdateEnum.add,
//                       list: [],
//                       onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
//                 ),
//                 navigatorKey: NavigationService.navigatorKey,
//               );
//             }),
//       ),
//     );
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('why_add_nominee')));
//     await tester.pumpAndSettle();
//     expect(find.text(whyNominee), findsOneWidget);
//     expect(find.text(whyNomineeDes), findsOneWidget);
//     await tester.tap(find.byKey(const ValueKey('ok')));
//     await tester.pumpAndSettle();
//     //add first nominee
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
//     await tester.pumpAndSettle(const Duration(seconds: 4));
//     await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
//     if (!Platform.isIOS) {
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(3000);
//       await tester.tap(find.text("2020"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await tester.pumpAndSettle();
//     }
//     await tester.pumpAndSettle();
//     final NavigatorState navigator = tester.state(find.byType(Navigator));
//     navigator.pop();
//     await tester.pump();
//     if (!Platform.isIOS) {
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2000"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await addDelay(5000);
//     await tester.pumpAndSettle();
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.tap(find.byKey(ValueKey('add_update_button')));
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//
//     //second nominee
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.pumpAndSettle();
//     await addDelay(500);
//     await tester.tap(find.byKey(const ValueKey('nominee_name')));
//     await addDelay(3000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee2');
//     await tester.pumpAndSettle(const Duration(seconds: 8));
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
//     await addDelay(3000);
//     if (!Platform.isIOS) {
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2001"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false); // validation check
//     await addDelay(3000);
//     await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-350, 250));
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('proceed')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//
//     //third nominee
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('edit_nominee0')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee3');
//     await tester.pumpAndSettle(const Duration(seconds: 5));
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('proceed'))); // validation check
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(1));
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     tester.widget(find.byKey(ValueKey('proceed'))); // validation check
//     //continue third
//
//     //  }
//   });
//
//   testWidgets('Add Nominee 3rd Flow expand view more', (WidgetTester tester) async {
//     await tester.pumpWidget(
//       MultiProvider(
//         providers: providers,
//         child: ScreenUtilInit(
//             designSize: const Size(360, 690),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (_, child) {
//               return MaterialApp(
//                 home: Scaffold(
//                   body: AddUpdateNomineeScreenOne(
//                       action: AddUpdateEnum.add,
//                       list: [],
//                       onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
//                 ),
//                 navigatorKey: NavigationService.navigatorKey,
//               );
//             }),
//       ),
//     );
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     //add first nominee
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(3));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(4));
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
//     await tester.pumpAndSettle(const Duration(seconds: 4));
//     await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
//     if (!Platform.isIOS) {
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2000"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await addDelay(5000);
//     await tester.pumpAndSettle();
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.tap(find.byKey(ValueKey('add_update_button')));
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(3));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(8));
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('back_key'))); // validation
//   });
//
//   testWidgets('OPT out from nominee', (WidgetTester tester) async {
//     await tester.pumpWidget(
//       MultiProvider(
//         providers: providers,
//         child: ScreenUtilInit(
//             designSize: const Size(360, 690),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (_, child) {
//               return MaterialApp(
//                 home: Scaffold(
//                   body: AddUpdateNomineeScreenOne(
//                       action: AddUpdateEnum.add,
//                       list: [],
//                       onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
//                 ),
//                 navigatorKey: NavigationService.navigatorKey,
//               );
//             }),
//       ),
//     );
//     await tester.pumpAndSettle();
//     await addDelay(5000);
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await addDelay(5000);
//     await tester.pumpAndSettle();
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await tester.tap(find.byKey(ValueKey('opt_out_text')));
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('verify_opt_out')));
//     await addDelay(5000);
//     expect(find.text("Confirm OTP"), findsOneWidget);
//     await addDelay(5000);
//     tester.widget(find.byKey(ValueKey('confirm_otp_btn'))); //should throw error
//     await tester.pumpAndSettle();
//     Finder customContainerTestFieldFinder = find.byType(CustomContainerTestField);
//     await tester.tap(customContainerTestFieldFinder);
//     await tester.pump();
//     await tester.tap(find.byKey(ValueKey('otp_text_field')));
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('confirm_otp_btn')));
//
//     await tester.pumpAndSettle();
//     await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '111111');
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('confirm_otp_btn')));
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('otp_text_field')));
//     Provider.of<ConfirmOtpVM>(NavigationService.navigatorKey.currentState!.context, listen: false)
//         .textEditingController
//         .clear();
//     await addDelay(3000);
//     await tester.enterText(find.byKey(const ValueKey('otp_text_field')), '999999');
//     await tester.pumpAndSettle();
//     await tester.tap(find.byKey(ValueKey('confirm_otp_btn')));
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('done')));
//   });
//
//   testWidgets('nominee back test', (WidgetTester tester) async {
//     await tester.pumpWidget(
//       MultiProvider(
//         providers: providers,
//         child: ScreenUtilInit(
//             designSize: const Size(360, 690),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (_, child) {
//               return MaterialApp(
//                 home: Scaffold(
//                   body: AddUpdateNomineeScreenOne(
//                       action: AddUpdateEnum.add,
//                       list: [],
//                       onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
//                 ),
//                 navigatorKey: NavigationService.navigatorKey,
//               );
//             }),
//       ),
//     );
//     await tester.pumpAndSettle();
//     await addDelay(5000);
//     await tester.tap(find.byKey(ValueKey('back_key')));
//   });
//
//   testWidgets('Add Nominee 3rd Screen back Flow expand view', (WidgetTester tester) async {
//     await tester.pumpWidget(
//       MultiProvider(
//         providers: providers,
//         child: ScreenUtilInit(
//             designSize: const Size(360, 690),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (_, child) {
//               return MaterialApp(
//                 home: Scaffold(
//                   body: AddUpdateNomineeScreenOne(
//                       action: AddUpdateEnum.add,
//                       list: [],
//                       onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {}),
//                 ),
//                 navigatorKey: NavigationService.navigatorKey,
//               );
//             }),
//       ),
//     );
//     await addDelay(3000);
//     await tester.pumpAndSettle();
//     //add first nominee
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(2));
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee1');
//     await tester.pumpAndSettle(const Duration(seconds: 4));
//     await tester.tap(find.byKey(ValueKey('add_update_button')), warnIfMissed: false); //validation check
//     if (!Platform.isIOS) {
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2000"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await addDelay(5000);
//     await tester.pumpAndSettle();
//     await tester.ensureVisible(find.byKey(const ValueKey('opt_out_text')));
//     await tester.pumpAndSettle();
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.tap(find.byKey(ValueKey('add_update_button')));
//     await tester.pumpAndSettle();
//     await addDelay(3000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//
//     //second nominee
//     await addDelay(3000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await addDelay(1000);
//     await tester.tap(find.byKey(const ValueKey('nominee_name')));
//     await addDelay(2000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee2');
//     await tester.pumpAndSettle(const Duration(seconds: 5));
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await addDelay(2000);
//     if (!Platform.isIOS) {
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2001"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await addDelay(2000);
//     await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
//     await addDelay(1000);
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await addDelay(1000);
//     await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.tap(find.byKey(ValueKey('proceed')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('add_another_nominee')), warnIfMissed: false);
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).first);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(3));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('select_relation')).at(4));
//     await addDelay(2000);
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.drag(find.byKey(ValueKey('nominee_scroll')), const Offset(-300, 250));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(const ValueKey('nominee_name')));
//     await addDelay(2000);
//     await tester.enterText(find.byKey(const ValueKey('nominee_name')), 'Nominee3');
//     await tester.pumpAndSettle(const Duration(seconds: 5));
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await addDelay(2000);
//     if (!Platform.isIOS) {
//       await addDelay(3000);
//       await tester.tap(find.byKey(const ValueKey('dob_text_field')));
//       await addDelay(3000);
//       expect(find.text("February 2024"), findsOneWidget);
//       await addDelay(3000);
//       await tester.tap(find.text("February 2024"));
//       await addDelay(2000);
//       await tester.drag(find.text("2024"), const Offset(300, 250));
//       await addDelay(3000);
//       await tester.tap(find.text("2002"));
//       await addDelay(3000);
//       await tester.tap(find.text("OK"));
//       await tester.pumpAndSettle();
//       FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     }
//     await addDelay(3000);
//     await tester.ensureVisible(find.byKey(const ValueKey('allocation_per')));
//     await tester.tap(find.byKey(const ValueKey('allocation_per')));
//     await tester.enterText(find.byKey(const ValueKey('allocation_per')), '50');
//     FocusScope.of(NavigationService.navigatorKey.currentState!.context).unfocus();
//     await tester.tap(find.byKey(ValueKey('proceed')), warnIfMissed: false);
//     await tester.tap(find.byKey(ValueKey('back_key')));
//     await tester.pumpAndSettle();
//     await addDelay(2000);
//     await tester.tap(find.byKey(ValueKey('back_key')));
//   });
// }
