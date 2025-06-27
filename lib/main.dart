import 'package:flutter/material.dart';
import 'package:flutter_application_1/designData/screens/category_screens.dart';
import 'package:flutter_application_1/designData/screens/homepage.dart';
import 'package:flutter_application_1/designData/screens/notespag.dart';
import 'package:flutter_application_1/designData/screens/page_screens.dart';
import 'package:flutter_application_1/getx/ui/list_screen.dart';
import 'package:flutter_application_1/getx/ui/loginForm_screen.dart';
import 'package:flutter_application_1/getx/ui/tabbar_screen.dart';
import 'package:flutter_application_1/ui/ui.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => PageScreens()),
        GetPage(name: '/notes', page: () => Notespage()),
      ],
    );
  }
}
