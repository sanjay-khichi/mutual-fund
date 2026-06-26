import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_news_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/news_detail_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_news_service.dart';
import 'package:webview_flutter/webview_flutter.dart';

class FundDetailNewsVM extends ChangeNotifier {
  FundDetailNewsSC fundDetailNewsSC = FundDetailNewsSC();
  FundDetailNewsResponse fundDetailNewsResponse = FundDetailNewsResponse();
  NewsDetailResponse newsDetailResponse = NewsDetailResponse();
  late ScrollController scrollController;
  List<NewsData> newsDataList = [];
  bool isFirstLoadRunning = false;
  bool isLoadMoreRunning = false;
  bool hasNextPage = true;
  int pageSize = 1;
  int record = 10;
  bool _disposed = false;
  bool isLoading = false;

  WebViewController? controller;

  void webViewInitialize(String url) {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(NavigationDelegate(
          onProgress: (int progress) {
            isLoading = true;
            notifyListeners();
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            isLoading = false;
            notifyListeners();
          },
          onWebResourceError: (WebResourceError error) {}))
      ..loadRequest(Uri.parse(url));
  }

  Future<void> getFundDetailNewsData({required String pageSize, required String record}) async {
    isLoading = true;
    isFirstLoadRunning = true;
    try {
      FundDetailNewsResponse response = await fundDetailNewsSC.getNewsApi(pageSize: pageSize, record: record);
      if (response.status == true) {
        isLoading = false;
        isFirstLoadRunning = false;
        fundDetailNewsResponse = response;
        newsDataList.addAll(fundDetailNewsResponse.data ?? []);
      } else {
        isLoading = false;
        isFirstLoadRunning = false;
        final response = FundDetailNewsResponse(status: false);
        fundDetailNewsResponse = response;
      }
    } catch (e) {
      newsDataList = [];
      isLoading = false;
      final response = FundDetailNewsResponse(status: false, message: e.toString());
      fundDetailNewsResponse = response;
      isFirstLoadRunning = false;
    }
    notifyListeners();
  }

  void loadMore() async {
    if (hasNextPage == true &&
        isFirstLoadRunning == false &&
        isLoadMoreRunning == false &&
        scrollController.position.extentAfter < 300) {
      isLoadMoreRunning = true;

      pageSize += 1;
      try {
        FundDetailNewsResponse response =
            await fundDetailNewsSC.getNewsApi(pageSize: pageSize.toString(), record: record.toString());
        if (response.data!.isNotEmpty) {
          newsDataList.addAll(response.data ?? []);
          notifyListeners();
        } else {
          hasNextPage = false;
          notifyListeners();
        }
      } catch (err) {
        debugPrint(err.toString());
      }

      isLoadMoreRunning = false;
      notifyListeners();
    }
  }

  Future<void> getNewsDetailById({required String id}) async {
    isLoading = true;
    try {
      NewsDetailResponse response = await fundDetailNewsSC.newsDetailApi(id: id);
      if (response.status == true) {
        isLoading = false;
        newsDetailResponse = response;
        if (newsDetailResponse.data!.first.url!.value!.isNotEmpty) {
          webViewInitialize(newsDetailResponse.data!.first.url?.value ?? '');
        }
      } else {
        isLoading = false;
      }
    } on Exception {
      newsDetailResponse = NewsDetailResponse();
      isLoading = false;
    }
    notifyListeners();
  }

  String showDate(String value) {
    String formattedDate = '';
    if (value != '') {
      DateTime dateTime = DateTime.parse(value);
      formattedDate = DateFormat("d MMM, yyyy hh:mm a").format(dateTime);
    }
    return formattedDate;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }
}
