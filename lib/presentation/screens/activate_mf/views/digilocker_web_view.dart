// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

class DigiLockerView extends StatefulWidget {
  DigiLockerView({super.key, this.url});
  String? url;

  @override
  State<DigiLockerView> createState() => _DigiLockerViewState();
}

class _DigiLockerViewState extends State<DigiLockerView> {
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
            onUrlChange(Uri.parse(change.url!));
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

  void onUrlChange(Uri uri) {
    // Check if the URL contains the identity_document parameter
    if (uri.queryParameters.containsKey('identity_document')) {
      // Extract the value of the identity_document parameter
      String? identityDocument = uri.queryParameters['identity_document'];
      // Now you can use the identityDocument variable as needed
      digiLocker.digiLockerStatus(identityDocument: identityDocument!);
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
