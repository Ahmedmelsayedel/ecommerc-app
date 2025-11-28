import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/scorllclass.dart';
import 'package:souq_elbalad/core/localization.dart';
import 'package:souq_elbalad/core/translation.dart';
import 'package:souq_elbalad/funcation/binding.dart';
import 'package:souq_elbalad/funcation/curd.dart';
import 'package:souq_elbalad/routes.dart';

import 'package:souq_elbalad/servcis/myservcis.dart';






void main() async {
  try {
    await _initializeApp();
    runApp(const MyApp());
  } catch (e) {
    print('Error initializing app: $e');
  }
}

Future<void> _initializeApp() async {
 
 
  await initialservcis();


  HttpOverrides.global = MyHttpOverrides();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Changelanguage controller = Get.put(Changelanguage());
    return GetMaterialApp(
      theme: ThemeData(
          scaffoldBackgroundColor: Appcolor.thirdcolor,
          appBarTheme:  AppBarTheme(
            titleTextStyle: TextStyle(color: Colors.white, fontSize:getValueForScreenType<double>(
            context: context,
            mobile: 20,
            tablet: 20,
            desktop: 30,
          )),
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: Appcolor.scondcolor,
          )),
      locale: controller.language,
      initialBinding: Binding(),
      translations: Mytranslation(),
      debugShowCheckedModeBanner: false,
  
// home:DataAnalysisPageprice() ,
scrollBehavior: MyCustomScrollBehavior(),
  
    getPages: routes,
    );
    // This trailing comma makes auto-formatting nicer for build m);
  }
}
