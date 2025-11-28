import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/controller/login/signincontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';

import 'package:souq_elbalad/widget/buttontextlogin.dart';

import 'package:souq_elbalad/widget/elevatedlogin.dart';

import 'package:souq_elbalad/widget/textformenternamelogin.dart';

import 'package:souq_elbalad/widget/titlesignin.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Signincontroller());

    return GetBuilder<Signincontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('image/icon/background.jpg'),
                      fit: BoxFit.cover),
                ),

                //  color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: Form(
                  key: controller.fomstate,
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.only(right: 50, left: 50),
                      color: Appcolor.mixedColor,
                      width: 500,
                      height: 600,
                      child: ListView(
                        children: [
                          //    Center( child: Image.asset("image/icon/icon.png",
                          //   height: 150,),
                          //   ),
                          Center(child: const Titlesignin()),
                          //   Bodylogin(
                          //    text: "65".tr,
                          //   ),
                          Textformenternamelogin(
                            validator: (val) {
                              return valdator(val!, 5, 20, "username");
                            },
                            controller: controller.username,
                            hint: "66".tr,
                          ),
                          Textformenternamelogin(
                            validator: (val) {
                              return valdator(val!, 5, 50, "email");
                            },
                            controller: controller.email,
                            hint: "59".tr,
                          ),
                          Textformenternamelogin(
                            isnumber: true,
                            validator: (val) {
                              return valdator(val!, 3, 15, "phone");
                            },
                            controller: controller.phone,
                            hint: "67".tr,
                          ),
                          Textformenternamelogin(
                            onPressedicon: () {
                              controller.changehidepass();
                            },
                            obscureText: controller.ishide,
                            validator: (val) {
                              return valdator(val!, 6, 20, "password");
                            },
                            controller: controller.password,
                            hint: "60".tr,
                            iconData: controller.ishide == true
                                ? Icons.visibility_off
                                : Icons.remove_red_eye,
                          ),
                          Column(
                            children: [
                              RadioListTile(
                                  title: Text("137".tr),
                                  value: "0",
                                  groupValue: controller.type,
                                  onChanged: (val) {
                                    controller.changeval(val);
                                  }),
                              RadioListTile(
                                  title: Text("138".tr),
                                  value: "1",
                                  groupValue: controller.type,
                                  onChanged: (val) {
                                    controller.changeval(val);
                                  }),
                            ],
                          ),
                          Elevatedlogin(
                            text: "68".tr,
                            onPressed: () {
                              try {
                                controller.creataccoutn();
                              } catch (e) {
                                print("erorr $e");
                              }
                            },
                          ),
                          Buttontextlogin(
                            text: "69".tr,
                            title: "61".tr,
                            onpressed: () {
                              Get.offAllNamed(Pagename.login);
                            },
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
