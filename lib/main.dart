import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:getx/home_screen.dart';
import 'package:getx/localization/lan.dart';
import 'package:getx/navigation/screen1.dart';
import 'package:getx/resonsiveness/responsive.dart';
import 'package:getx/state_management/ui/counterexample.dart';
import 'package:getx/state_management/ui/slider_exampler.dart';

import 'localization/languages.dart';
import 'navigation/screen2.dart';
import 'navigation/screen3.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {


    return GetMaterialApp(
      title: 'Flutter Demo',
      translations: Languages(),
      locale: Locale('en', 'PK'),
      getPages: [
        GetPage(name: '/', page: ()=> SliderExampler()),
        GetPage(name: '/screen_2', page: ()=> Screen2()),
        GetPage(name: '/screen_3', page: ()=> Screen3()),

      ],
    );
  }
}
