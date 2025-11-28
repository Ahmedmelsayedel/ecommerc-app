import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/login/checkemailcontroller.dart';
import 'package:souq_elbalad/funcation/validate.dart';
import 'package:souq_elbalad/widget/elevated.dart';
import 'package:souq_elbalad/widget/textentername.dart';
import 'package:souq_elbalad/widget/titlepage.dart';

class Checkemail extends StatelessWidget {
  const Checkemail({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Checkemailcontroller());
    return GetBuilder<Checkemailcontroller>(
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
                //    color: Colors.white,
                    padding: const EdgeInsets.all(15),
                    child: Center(
                      child: Container(
                        width: 300,
                        child: ListView(
                          children: [
                            const SizedBox(
                              height: 30,
                            ),
                            Titlepage(title: "73".tr),
                            Container(
                                padding: const EdgeInsets.only(bottom: 30),
                                child: Text("74".tr)),
                            Textformentername(
                              controller: controller.email,
                              validator: (val) {
                                return valdator(val!, 5, 50, "email");
                              },
                              hint: "59".tr,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 70),
                              child: Elevated(
                                text: "75".tr,
                                onPressed: () {
                                  controller.checkeamil();
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ));
  }
}
