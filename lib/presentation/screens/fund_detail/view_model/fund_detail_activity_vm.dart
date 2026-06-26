import 'dart:math';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view/all_order_and_transaction_history_screen.dart';

class FundDetailActivityVM extends ChangeNotifier {
  int selectedTabIndex = 0;
  final List<MutualFund> mutualFundList = generateRandomData(4);

  static List<MutualFund> generateRandomData(int count) {
    final List<MutualFund> portfolioData = [];
    final Random random = Random();

    final List<String> fundNames = [
      "Quant Small Cap Fund Direct Plan Growth",
      "Axis Growth Opportunities Fund",
      "Quant Small Cap Fund Direct Plan Growth",
      "Another Fund Name",
    ];

    for (int i = 0; i < count; i++) {
      final String name = fundNames[random.nextInt(fundNames.length)];
      final String price = '₹${(1000 + random.nextInt(10000)).toStringAsFixed(2)}';
      final String returnPercentage = '${(10 + random.nextDouble() * 90).toStringAsFixed(2)}%';
      final bool isActiveSIP = random.nextBool();

      portfolioData.add(MutualFund(
        name: name,
        price: price,
        returnPercentage: returnPercentage,
        isActiveSIP: isActiveSIP,
      ));
    }
    return portfolioData;
  }

  void setTabIndex(int index) {
    selectedTabIndex = index;
    notifyListeners();
  }
}
