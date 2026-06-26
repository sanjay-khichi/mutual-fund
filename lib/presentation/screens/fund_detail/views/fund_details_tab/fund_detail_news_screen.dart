import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_news_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_tile.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_view_all_screen.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../mixpanel.dart';

class FundDetailNewsScreen extends StatefulWidget {
  final String appreciateId;

  const FundDetailNewsScreen({super.key, required this.appreciateId});

  @override
  State<FundDetailNewsScreen> createState() => _FundDetailNewsScreenState();
}

class _FundDetailNewsScreenState extends State<FundDetailNewsScreen> {
  late FundDetailNewsVM fundDetailNewsVM;

  @override
  void initState() {
    fundDetailNewsVM = FundDetailNewsVM();
    fundDetailNewsVM.getFundDetailNewsData(
        record: fundDetailNewsVM.record.toString(), pageSize: fundDetailNewsVM.pageSize.toString());
    super.initState();
    MixPanel.mixpanelTrack('view fund detail news tab', true, 'fund detail screen');
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height;
    final width = mediaQuery.size.width;
    return ChangeNotifierProvider<FundDetailNewsVM>(
      create: (_) => fundDetailNewsVM,
      builder: (context, child) => Consumer<FundDetailNewsVM>(builder: (context, value, child) {
        return CommonResponse(
            responseData: value.fundDetailNewsResponse,
            padding: EdgeInsets.only(top: 100),
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(children: [
                  SizedBox(
                    height: 30,
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(newsTab,
                          style: textTheme().bodyLarge?.copyWith(
                              color: setColor(light: lightTextColor, dark: darkTextColor),
                              fontWeight: FontWeight.w800)),
                      InkWell(
                          key: const ValueKey('Navigate to NewsViewAllScreen'),
                          onTap: () => Navigator.push(
                              context, MaterialPageRoute(builder: (context) => const NewsViewAllScreen())),
                          child: Text(
                              AppLocalizations.of(context)!.view_all,
                              style: textTheme()
                                  .bodyMedium
                                  ?.copyWith(color: setColor(light: lightTitleColor, dark: darkTitleColor))))
                    ]),
                  ),
                  ListView.builder(
                      padding: const EdgeInsets.only(top: 12),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: value.fundDetailNewsResponse.data?.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                            padding: EdgeInsets.only(bottom: height * 0.02),
                            child: NewsTile(
                                key: const ValueKey('Navigate to NewsDetailScreen'),
                                onTap: () {
                                  CustomNavigation.push(NewsDetailScreen(
                                      id: value.fundDetailNewsResponse.data?[index].serialNumber?.value
                                              .toString() ??
                                          ''));
                                },
                                width: width,
                                height: height,
                                image: '',
                                title: value.fundDetailNewsResponse.data?[index].heading?.value ?? '',
                                subtitle: value
                                    .showDate(value.fundDetailNewsResponse.data?[index].date?.value ?? ''),
                                newsID: '',
                                isNews: true));
                      }),
                  const SizedBox(height: 5),
                ])));
      }),
    );
  }
}
