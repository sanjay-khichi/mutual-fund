import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_graph_response.dart';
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
    testWidgets('Fund detail graph integration testing', (WidgetTester tester) async {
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
      await addDelay(3000);

      await tester.tap(find.byKey(const ValueKey('1 W')).first);
      await addDelay(2500);

      await tester.tap(find.byKey(const ValueKey('1 M')).first);
      await addDelay(2500);

      await tester.tap(find.byKey(const ValueKey('3 M')).first);
      await addDelay(2500);

      await tester.tap(find.byKey(const ValueKey('1 Y')).first);
      await addDelay(2500);

      await tester.tap(find.byKey(const ValueKey('5 Y')).first);
      await addDelay(2500);

      await tester.tap(find.byKey(const ValueKey('ALL')).first);
      await addDelay(2500);

      await tester.drag(find.byType(CustomScrollView), const Offset(0.0, -200.0));
      await tester.pumpAndSettle();
      await addDelay(2000);

      // Additional delay if needed
      await addDelay(2000);

      // Pump again if necessary
      await tester.pump();
    });

    // testWidgets('getTooltipItems block test', (WidgetTester tester) async {
    //   // Mock data for the test
    //   FundDetailGraphResponse mockGraphResponse = FundDetailGraphResponse(
    //     data: Data(
    //       graphData: [
    //         GraphDataItem(navdate: GraphDataNavDate(value: '2023-01-01'), navrs: GraphDataNavRs(value: 10)),
    //         GraphDataItem(navdate: GraphDataNavDate(value: '2023-02-01'), navrs: GraphDataNavRs(value: 15)),
    //         // Add more data as needed
    //       ],
    //       benchmarkName: GraphDataBenchmarkName(value: 'Mock Benchmark'),
    //     ),
    //   );
    //
    //   await tester.pumpWidget(
    //     MaterialApp(
    //       home: FundDetailLineGraph(
    //
    //         fundDetailGraphResponse: mockGraphResponse,
    //         callBackFunction: (String period, String periodVal) {},
    //         isLoading: false,
    //       ),
    //     ),
    //   );
    //
    //   // Tap on the chart to trigger tooltip
    //   await tester.tap(find.byType(LineChart));
    //   await tester.pump();
    //
    //   // Verify that the tooltip is displayed with the expected content
    //   expect(find.text('Benchmark: Mock Benchmark'), findsOneWidget);
    //   expect(find.text('This fund NAV : ₹10'), findsOneWidget);
    //   expect(find.text('01 Jan 2023'), findsOneWidget);
    //
    // });
  });
}

Future<void> mockGetFundGraphData({bool emptyResponse = false, Duration? delay}) async {
  // Simulate a delay if specified
  if (delay != null) {
    await Future.delayed(delay);
  }

  // Adjust the response based on your needs
  // For simplicity, returning an empty response by default
  if (emptyResponse) {
    return Future.value(FundDetailGraphResponse(
      status: true,
      data: Data(benchmarkName: BenchmarkName(unit: '', value: ''), graphData: []),
    ));
  } else {
    return Future.value(FundDetailGraphResponse(
      status: true,
      data: Data(
        benchmarkName: BenchmarkName(unit: "string", value: "CRISIL Hybrid 35+65 - Aggressive Index"),
        graphData: [
          GraphData(
            navdate: BenchmarkName(unit: "date", value: "2023-11-28T00:00:00"),
            navrs: Navrs(unit: "rupees", value: 48.5354),
          ),
          GraphData(
            navdate: BenchmarkName(unit: "date", value: "2023-11-24T00:00:00"),
            navrs: Navrs(unit: "rupees", value: 48.3447),
          ),
          GraphData(
            navdate: BenchmarkName(unit: "date", value: "2023-11-23T00:00:00"),
            navrs: Navrs(unit: "rupees", value: 48.2639),
          ),
          GraphData(
            navdate: BenchmarkName(unit: "date", value: "2023-11-22T00:00:00"),
            navrs: Navrs(unit: "rupees", value: 48.3253),
          ),
        ],
      ),
    ));
  }
}

// Helper function to tap the interval button
Future<void> tapIntervalButton(WidgetTester tester, String buttonLabel) async {
  // Wait for any ongoing animations or asynchronous operations
  await tester.pumpAndSettle();

  // Tap the interval button with the specified label
  await tester.tap(find.byKey(ValueKey('interval_button_$buttonLabel')));

  // Wait for animations/transitions to complete
  await tester.pumpAndSettle();
}
*/
