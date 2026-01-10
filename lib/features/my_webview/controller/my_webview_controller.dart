import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MyWebViewController extends GetxController{
  late final String url;
  late final WebViewController webViewController;

  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeWebView();
  }

  // WebView setup function....................
  void _initializeWebView() {
    url = Get.arguments["url"] as String;

    webViewController = WebViewController()
      ..loadRequest(Uri.parse(url))
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            isLoading.value = true;
          },
          onPageFinished: (_) {
            isLoading.value = false;
          },
          onWebResourceError: (_) {
            isLoading.value = false;
          },
        ),
      );
  }


  Future<bool> handleBack() async {
    if (await webViewController.canGoBack()) {
      await webViewController.goBack();
      return false;
    }
    return true;
  }
}