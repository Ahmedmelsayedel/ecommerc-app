import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:souq_elbalad/controller/mainpagefolder/profilecontroller.dart';
import 'package:souq_elbalad/widget/rowprofile.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    Profilecontroller controller = Get.put(Profilecontroller());
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            const SizedBox(
              height: 60,
            ),
            Rowprofile(
                icon: Icons.person,
                name: "29".tr,
                body:
                    "${controller.myservcis.sharedPreferences.getString("name")}"),
            Rowprofile(
                icon: Icons.email,
                name: "118".tr,
                body:
                    "${controller.myservcis.sharedPreferences.getString("email")}"),
            Rowprofile(
                icon: Icons.phone,
                name: "42".tr,
                body:
                    "0${controller.myservcis.sharedPreferences.getInt("phone")}"),
            Rowprofile(
                icon: Icons.wallet,
                name: "177".tr,
                body:
                    "0${controller.myservcis.sharedPreferences.getInt("number_pay")}"),
          ],
        ),
      ),
    );
  }
}
