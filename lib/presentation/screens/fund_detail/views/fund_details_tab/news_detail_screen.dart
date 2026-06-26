import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_news_vm.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';

import '../../../../../mixpanel.dart';

class NewsDetailScreen extends StatefulWidget {
  final String id;

  const NewsDetailScreen({super.key, required this.id});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  late FundDetailNewsVM fundDetailNewsVM;

  @override
  void initState() {
    fundDetailNewsVM = FundDetailNewsVM();
    fundDetailNewsVM.getNewsDetailById(id: widget.id);
    super.initState();
    MixPanel.mixpanelTrack('view fund news detail tab', true, 'fund detail screen');
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<FundDetailNewsVM>(
      create: (_) => fundDetailNewsVM,
      builder: (context, child) => Consumer<FundDetailNewsVM>(builder: (context, value, child) {
        return Scaffold(
          backgroundColor: setColor(light: lightFillBackground, dark: darkFillBackground),
          appBar: AppBar(
            backgroundColor: setColor(light: lightFillBackground, dark: darkFillBackground),
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
              child: commonBack(key: ValueKey("back_key"), isLastScreen: false),
            ),
          ),
          body: CommonResponse(
            responseData: value.newsDetailResponse,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    Text(value.newsDetailResponse.data?.first.heading?.value ?? '',
                        style: textTheme().titleLarge?.copyWith(
                            color: setColor(light: lightTextColor, dark: darkTextColor), fontSize: 24.sp)),
                    const SizedBox(height: 20),
                    if (value.newsDetailResponse.data != null &&
                        value.newsDetailResponse.data!.first.description!.value!.isNotEmpty)
                      HtmlWidget(value.newsDetailResponse.data?.first.description?.value ?? ''),
                    /*if (value.newsDetailResponse.data !=null&& value.newsDetailResponse.data!.first.url!.value!.isNotEmpty)
                                SizedBox(
                                  height: MediaQuery.sizeOf(context).height,
                                  width: MediaQuery.sizeOf(context).width,
                                  child: value.isLoading
                                      ?  CircularProgressIndicator.adaptive(backgroundColor: setColor(light: lightPrimary, dark: darkPrimary))
                                      : WebViewWidget(
                                          controller: value.controller ?? WebViewController(),
                                          gestureRecognizers: Set()
                                            ..add(Factory<VerticalDragGestureRecognizer>(
                                                () => VerticalDragGestureRecognizer()))),
                                )*/
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
