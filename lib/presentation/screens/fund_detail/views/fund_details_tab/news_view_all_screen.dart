import 'package:flutter/material.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_news_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_details_tab/news_tile.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';

import '../../../../../mixpanel.dart';

class NewsViewAllScreen extends StatefulWidget {
  const NewsViewAllScreen({super.key});

  @override
  State<NewsViewAllScreen> createState() => _NewsViewAllScreenState();
}

class _NewsViewAllScreenState extends State<NewsViewAllScreen> {
  late FundDetailNewsVM fundDetailNewsVM;

  @override
  void initState() {
    fundDetailNewsVM = FundDetailNewsVM();
    fundDetailNewsVM.getFundDetailNewsData(
        record: fundDetailNewsVM.record.toString(), pageSize: fundDetailNewsVM.pageSize.toString());
    fundDetailNewsVM.scrollController = ScrollController()..addListener(fundDetailNewsVM.loadMore);
    super.initState();
    MixPanel.mixpanelTrack('view all news screen', true, 'fund detail screen');
  }

  @override
  void dispose() {
    fundDetailNewsVM.scrollController.removeListener(fundDetailNewsVM.loadMore);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height;
    final width = mediaQuery.size.width;
    return ChangeNotifierProvider<FundDetailNewsVM>(
      create: (_) => fundDetailNewsVM,
      builder: (context, child) => Consumer<FundDetailNewsVM>(builder: (context, value, child) {
        return Scaffold(
          body: CommonResponse(
            responseData: value.fundDetailNewsResponse,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 60, left: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          commonBack(key: ValueKey("back_news_key"), isLastScreen: false),
                          const SizedBox(height: 15),
                          Text(
                            newsTab,
                            style: textTheme().titleMedium?.copyWith(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: setColor(light: lightTextColor, dark: darkTextColor)),
                          ),
                          const SizedBox(height: 5)
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 80,
                          height: MediaQuery.of(context).size.width / 2.8,
                          decoration: BoxDecoration(
                              color:
                                  setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor),
                              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30))),
                        ),
                        Positioned(
                          right: MediaQuery.of(context).size.width / 8,
                          top: MediaQuery.of(context).size.height * 0.075,
                          child: Image.asset(
                              Assets.packages_mf_flutter_icons_mutual_funds_reverse_announcement_png,
                              height: 60,
                              width: 60),
                        )
                      ],
                    ),

                    /* Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: MediaQuery.of(context).size.width / 2.5,
                          decoration: BoxDecoration(
                              color:
                                  setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor),
                              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30))),
                        ),
                        Positioned(
                            right: MediaQuery.of(context).size.width / 7,
                            child: Image.asset( Assets.packages_mf_flutter_icons_mutual_funds_reverse_announcement_png,width: 60,
                              height: 60,))
                      ],
                    )*/
                  ],
                ),
                const SizedBox(
                  height: 7,
                ),
                Expanded(
                  child: ListView.builder(
                    controller: value.scrollController,
                    padding: const EdgeInsets.only(top: 12, left: 20, right: 20),
                    itemCount: value.newsDataList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        key: const ValueKey('navigate_to_newsDetailScreen'),
                        onTap: () {
                          CustomNavigation.push(NewsDetailScreen(
                              id: value.newsDataList[index].serialNumber?.value.toString() ?? ''));
                        },
                        child: Padding(
                            padding: EdgeInsets.only(bottom: height * 0.02),
                            child: NewsTile(
                                width: width,
                                height: height,
                                image: '',
                                title: value.newsDataList[index].heading?.value ?? '',
                                subtitle: value.showDate(value.newsDataList[index].date?.value ?? ''),
                                newsID: '',
                                isNews: true)),
                      );
                    },
                  ),
                ),
                if (value.isLoadMoreRunning == true)
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 40),
                    child: Center(
                      child: CircularProgressIndicator.adaptive(
                          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary)),
                    ),
                  )
              ],
            ),
          ),
        );
      }),
    );
  }
}
