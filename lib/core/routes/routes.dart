import 'package:get/get.dart';
import 'package:web_view_example/features/home/view/home_screen.dart';
import 'package:web_view_example/features/my_webview/view/my_webview_screen.dart';

class AppRoutes {
  // Get routes name here.......
  static const String home = '/home';
  static const String myWebView = '/myWebView';




  // Get routes here.......
  static List<GetPage> routes = [
    GetPage(
      name: home,
      page: ()=> HomeScreen(),
      transition: Transition.leftToRight,
    ),
    GetPage(
      name: myWebView,
      page: ()=> MyWebViewScreen(),
      transition: Transition.leftToRight,
    ),

  ];
}