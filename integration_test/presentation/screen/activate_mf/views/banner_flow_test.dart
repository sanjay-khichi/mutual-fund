/*void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  Config.appFlavor = Flavor.DEV;
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  group("KycCheckView UI Test", () {
    testWidgets("Banner Flow Integration test", (WidgetTester tester) async{
      await tester.pumpWidget(
        MultiProvider(
          providers: providers,

          child: ScreenUtilInit(
              designSize: const Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_ , child) {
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
                  home: NavigationScreen(navigate: {"navigate":0},),


                );
              }
          ),
        ),
      );
      availableCameras();
      await tester.pumpAndSettle();
      await addDelay(3000);
      var activeMfVM = Provider.of<ActiveMfVm>(NavigationService.navigatorKey.currentState!.context,listen: false);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(2000);
      //banner_title

      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      activeMfVM.getActivateStatusUnderProcess();
      await tester.pumpAndSettle();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(2000);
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
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await addDelay(2000);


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
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      await tester.pumpAndSettle();


      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateStatusUnderRejected();
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bottom_sheet_ok')));
      await addDelay(3000);
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      await tester.pumpAndSettle();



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
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      await tester.pumpAndSettle();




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
      activeMfVM.getMfBanner();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('do_later')));
      await tester.pumpAndSettle();



      await tester.tap(find.byKey(const ValueKey('activate_mf')));
      await addDelay(10000);
      await tester.pumpAndSettle();
      activeMfVM.getActivateCountryBirth();
      await addDelay(3000);
      await addDelay(3000);
      await tester.pumpAndSettle();
      await addDelay(3000);
      await addDelay(3000);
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
      await addDelay(2000);
      await tester.tap(find.byKey(const ValueKey('back_key')));
      await tester.pumpAndSettle();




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
      await addDelay(4000);
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(10000);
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
      await addDelay(5000);
      await tester.tap(find.byKey(const ValueKey('tradeButton')));
      await tester.pumpAndSettle();
      await addDelay(5000);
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

    });
  });
}
*/
