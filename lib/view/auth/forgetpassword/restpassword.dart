import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/login/resetpasswordcontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';
import 'package:souq_elbalad/widget/titlepage.dart';


class Restpassword extends StatelessWidget {
  const Restpassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Resetpasswordcontroller());
    return GetBuilder<Resetpasswordcontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Form(
              key: controller.fomstate,
              child: Scaffold(
                body: Container(
                     decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('image/icon/background.jpg')
                  ,fit:BoxFit.cover),
                  
            ),
            //      color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: Center(
                    child: Container(
                      width: 300,
                      child: ListView(
                        children: [
                          const SizedBox(
                            height: 30,
                          ),
                          Titlepage(title: "76".tr),
                          Container(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Text("77".tr),
                          ),
                          Textformentername(
                            obscureText: controller.ishide,
                            validator: (val) {
                              return valdator(val!, 6, 20, "password");
                            },
                            controller: controller.password,
                            hint: "60".tr,
                            iconData: controller.ishide == true
                                ? Icons.visibility_off
                                : Icons.remove_red_eye,
                            onPressedicon: () {
                              controller.changehidepass();
                            },
                          ),
                          Textformentername(
                            obscureText: controller.ishide2,
                            validator: (val) {
                              return valdator(val!, 6, 20, "password");
                            },
                            controller: controller.password2,
                            hint: "78".tr,
                            iconData: controller.ishide2 == true
                                ? Icons.visibility_off
                                : Icons.remove_red_eye,
                            onPressedicon: () {
                              controller.changehidepass2();
                            },
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 70),
                            child: Elevated(
                              text: "79".tr,
                              onPressed: () {
                                controller.resetpass();
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )));
  }
}
