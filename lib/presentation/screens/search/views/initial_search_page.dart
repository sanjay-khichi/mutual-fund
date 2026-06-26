import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/common_card.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/recently_viewed_widget.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/search_appbar.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../widgets/custom_listview_tile.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class InitialSearchScreen extends StatefulWidget {
  const InitialSearchScreen(
      {super.key, required this.type, required this.value, required this.title, required this.mfSearchVM});
  final String type;
  final SearchFilterVM value;
  final String title;
  final SearchFilterVM mfSearchVM;

  @override
  State<InitialSearchScreen> createState() => _InitialSearchScreenState();
}

class _InitialSearchScreenState extends State<InitialSearchScreen> {
  RefreshController? _refreshController;
  void _onLoading() async {
    await widget.mfSearchVM.nextPage(widget.type);
    _refreshController!.loadComplete();
  }

  @override
  void initState() {
    _refreshController = RefreshController(initialRefresh: false);
    super.initState();
  }

  @override
  void dispose() {
    _refreshController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type.isNotEmpty) {
      return CommonResponse(
        responseData: widget.value.getPopularFundsList,
        child: Expanded(
          child:
              Column(
                  children: [
                    CustomListViewTitle(
                      title: widget.title != '' ? widget.title : 'Mutual Funds',
                      onTap: () {},
                      context: context,
                      value: widget.value,
                      length: isNotEmptyCondition(widget.value.getPopularFundsList.data)
                          ? widget.value.getPopularFundsList.data!.hits!.total!.value.toString()
                          : 0.toString(),
                      type: widget.type,
                    ),
                    widget.value.getPopularFundsList.data != null &&
                        widget.value.getPopularFundsList.data!.hits!.listOfHits!.isEmpty
                        ? NoDataText():
                    Expanded(
                      child: SmartRefresher(
                        key: ValueKey("search_scroll"),
                        enablePullDown: false,
                        enablePullUp: true,
                        scrollDirection: Axis.vertical,
                        footer: CustomFooter(
                          builder: (BuildContext? context, LoadStatus? mode) {
                            Widget body;
                            if (mode == LoadStatus.idle) {
                              body = Text("", style: TextStyle(fontSize: 16.sp));
                            } else if (mode == LoadStatus.loading) {
                              body = const CupertinoActivityIndicator();
                            } else if (mode == LoadStatus.failed) {
                              body =  Text("");
                            } else if (mode == LoadStatus.canLoading) {
                              body =  Text("");
                            } else {
                              body = Text(
                                "",
                                style: TextStyle(fontSize: 16.sp),
                              );
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Center(child: body),
                            );
                          },
                        ),
                        controller: _refreshController!,
                        onLoading: _onLoading,
                        child: ListView.separated(
                          separatorBuilder: (context, index) => SizedBox(
                            height: 16,
                          ),
                          padding: EdgeInsets.only(bottom: 16),
                          itemCount: isNotEmptyCondition(widget.value.getPopularFundsList.data)
                              ? widget.value.getPopularFundsList.data!.hits!.listOfHits!.length
                              : 0,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: CommonCard(
                                data: widget.value.getPopularFundsList.data!.hits?.listOfHits![index],
                                onTap: () => CustomNavigation.push(FundDetailScreen(
                                            isLastScreen: false,
                                            appreciateId: widget.value.getPopularFundsList.data!.hits
                                                    ?.listOfHits![index].sSource?.appreciateId ??
                                                ''))
                                        .then((value) {
                                      widget.mfSearchVM.recentlyViewData(
                                          widget.mfSearchVM.pageRecently.toString(),
                                          widget.mfSearchVM.pageCountRecently.toString());
                                    })),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
        ),
      );
    } else {
      return Expanded(
        child: CommonResponse(
            responseData: widget.value.recentlyViewedResponse,
            child: RecentlyViewedWidget(list: widget.value.recentlyViewedList ?? [])),
      );
    }
  }
}
