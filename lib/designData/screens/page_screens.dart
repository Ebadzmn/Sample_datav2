import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/designData/controller/page_controller.dart';
import 'package:get/get.dart';

class PageScreens extends StatelessWidget {
  PageScreens({super.key});
  final Page1Controller controller = Get.put(Page1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(
          child: Text('This is Appbar'),
        ),
      ),
      body: SizedBox(
        height: 200,
        child: Column(
          children: [
            Expanded(
                child: PageView(
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              children: [
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.amberAccent),
                  child: Center(
                    child: Text('This Is page one'),
                  ),
                ),
                Container(
                  color: Colors.red,
                  child: Center(
                    child: Text('This Is page one'),
                  ),
                ),
                Container(
                  color: Colors.amber,
                  child: Center(
                    child: Text('This Is page one'),
                  ),
                )
              ],
            )),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                    onPressed: () {
                      controller.previousPage();
                    },
                    child: Text('Previous Page')),
                Obx(() => Text('Page ${controller.currentPage.value}')),
                ElevatedButton(
                    onPressed: () {
                      controller.nextPage();
                    },
                    child: Text('Next Page'))
              ],
            )
          ],
        ),
      ),
    );
  }
}
