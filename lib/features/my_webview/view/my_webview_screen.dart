import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_view_example/core/style/global_text_style.dart';
import 'package:web_view_example/features/my_webview/controller/my_webview_controller.dart';
import 'package:web_view_example/features/my_webview/view/widgets/shimmer_loader_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MyWebViewScreen extends StatelessWidget {
  MyWebViewScreen({super.key});

   final MyWebViewController controller = Get.put(MyWebViewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
            "My WebView",
            style: globalTextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          if (didPop) return;

          final shouldPop = await controller.handleBack();
          if (shouldPop) {
            Get.back();
          }
        },
        child: Obx(
              () => controller.isLoading.value
              ? const ShimmerLoaderWidget()
              : WebViewWidget(
                 controller: controller.webViewController,
          ),
        ),
      ),
    );
  }
}

