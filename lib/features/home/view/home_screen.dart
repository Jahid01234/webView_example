import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_view_example/core/style/global_text_style.dart';
import 'package:web_view_example/features/home/controller/home_controller.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

   final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
            "Home",
            style: globalTextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Text field............
            TextField(
              controller: controller.searchEditingController,
              cursorColor: Colors.grey,
              decoration: InputDecoration(
                hintText: "Enter search or url",
                hintStyle: globalTextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontWeight: FontWeight.w400,
                ),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color:  Colors.teal)
                ),
                suffixIcon:  IconButton(
                    icon: Icon(Icons.clear),
                    onPressed: controller.clearText
                ),
              ),
            ),
            SizedBox(height: 30),
            GestureDetector(
              onTap: controller.onSearchPressed,
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "Search",
                    style: globalTextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
