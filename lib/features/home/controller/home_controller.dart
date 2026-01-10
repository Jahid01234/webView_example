import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:web_view_example/core/routes/routes.dart';


class HomeController extends GetxController{
  final TextEditingController searchEditingController = TextEditingController();



  // URL check...........
  bool _isValidUrl(String text) {
    final uri = Uri.tryParse(text);
    return uri != null && uri.hasScheme;
  }

  // URL format fix (google.com → https://google.com).........
  String _fixUrl(String text) {
    if (text.startsWith("http://") || text.startsWith("https://")) {
      return text;
    }
    return "https://$text";
  }

  // Final search / url generate...............
  String _generateFinalUrl(String text) {
    if (_isValidUrl(text)) {
      return text;
    }

    // google.com type....
    if (text.contains(".") && !text.contains(" ")) {
      return _fixUrl(text);
    }

    // normal search text
    return "https://www.google.com/search?q=$text";
  }

  // Search button click handler.....................
  void onSearchPressed() {
    final input = searchEditingController.text.trim();

    if (input.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter search or url",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final url = _generateFinalUrl(input);

    clearText();

    Get.toNamed(
      AppRoutes.myWebView,
      arguments: {
        "url": url,
      },
    );
  }

  // Clear text field....................
  void clearText() {
    searchEditingController.clear();
  }

  @override
  void onClose() {
    searchEditingController.dispose();
    super.onClose();
  }
}

