import 'package:flutter/material.dart';
import 'package:flutter_application_1/designData/controller/category_controller.dart';
import 'package:get/get.dart';

class CategoryScreens extends StatelessWidget {
  CategoryScreens({super.key});
  final CategoryController categoryController = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryController.Categories.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        onTap: () => categoryController.changeCategory(index),
                        child: Obx(() {
                          final isSelected =
                              categoryController.selectedIndex.value == index;
                          return Container(
                            width: 85,
                            margin: EdgeInsets.symmetric(horizontal: 3),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20)),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  categoryController.Categories[index],
                                  style: TextStyle(
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.blueAccent,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOut,
                                  height: 3,
                                  width: isSelected ? 50 : 0,
                                  decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(20)),
                                )
                              ],
                            ),
                          );
                        }));
                  },
                )),
          ],
        ),
      ),
    );
  }
}
