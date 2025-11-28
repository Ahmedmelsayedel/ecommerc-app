import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/login/verifyauthcontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';
import 'package:souq_elbalad/widget/titlepage.dart';

class Verifycodesignin extends StatelessWidget {
  const Verifycodesignin({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Verifyauthcontroller());
    return GetBuilder<Verifyauthcontroller>(
        builder: (controller) => Handlingdataview(
              statesrequest: controller.statesrequest,
              widget: Scaffold(
                body: Form(
                  key: controller.formstate,
                  child: Container(
                       decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('image/icon/background.jpg')
                  ,fit:BoxFit.cover),
                  
            ),
                    //  color: Colors.white,
                      padding: const EdgeInsets.all(15),
                      child: Center(
                        child: Container(
                          width: 300,
                          child: ListView(
                            children: [
                              const SizedBox(
                                height: 30,
                              ),
                              Titlepage(title: "71".tr),
                              Text("72".tr),
                              Textformentername(
                                  hint: "",
                                  controller: controller.code,
                                  validator: (val) {
                                    return valdator(val!, 5, 5, "");
                                  }),
                              Elevated(
                                text: "120".tr,
                                onPressed: () {
                                  controller.entercode();
                                },
                              )
                            ],
                          ),
                        ),
                      )),
                ),
              ),
            ));
  }
}
