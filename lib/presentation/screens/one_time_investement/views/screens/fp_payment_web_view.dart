// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/polling_screen.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

class FpPaymentView extends StatefulWidget {
  FpPaymentView({super.key, this.url,this.orderId});
  String? url,orderId;

  @override
  State<FpPaymentView> createState() => _FpPaymentViewState();
}

class _FpPaymentViewState extends State<FpPaymentView> {
  late final WebViewController _controller;

  final digiLocker =
      Provider.of<UploadDocumentVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  @override
  void initState() {
    super.initState();

    // #docregion platform_features
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller = WebViewController.fromPlatformCreationParams(params);
    // #enddocregion platform_features

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
          onUrlChange: (UrlChange change) {
            print("===========on urlchange");
            print(change.url);
            onUrlChange(change.url!);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url!));

    // #docregion platform_features
    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController).setMediaPlaybackRequiresUserGesture(false);
    }
    // #enddocregion platform_features

    _controller = controller;
  }

  void onUrlChange(String uri) {
    print("===========uri=========");
    print(uri);
    if (uri.contains('/fp_redirect/')) {
       CustomNavigation.pop();
       CustomNavigation.push(PollingScreen(orderId: widget.orderId!,));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        backAlert(context);
      },
      child: SafeArea(
        child: Scaffold(
          body: Center(child: WebViewWidget(controller: _controller)),
        ),
      ),
    );
  }
}
