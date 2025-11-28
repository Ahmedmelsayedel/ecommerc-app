import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/core/localization.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/widget/elevated.dart';


class Languageview extends StatelessWidget {
  const Languageview({super.key});

  @override
  Widget build(BuildContext context) {
    Changelanguage controller = Get.put(Changelanguage());
    Myservcis myservcis = Get.find();

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Elevated(
                text: "عربي",
                onPressed: () {
                  controller.changelanguage("ar");
                  Get.offAllNamed(Pagename.showstore);
                  myservcis.sharedPreferences.getInt("sort") == 1
                      ? Get.offAllNamed(Pagename.showstore)
                      : Get.offAllNamed(Pagename.homescreen);
                },
              ),
              Elevated(
                text: "English",
                onPressed: () {
                  controller.changelanguage("en");
                  myservcis.sharedPreferences.getInt("sort") == 1
                      ? Get.offAllNamed(Pagename.showstore)
                      : Get.offAllNamed(Pagename.homescreen);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
