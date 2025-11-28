import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/mainpagefolder/personusedclothcontroller.dart';
import 'package:souq_elbalad/widget/cardpersonusedclothe.dart';

class PersonUsedColth extends StatelessWidget {
  const PersonUsedColth({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(Personusedclothcontroller());
    return GetBuilder<Personusedclothcontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(),
              body: Container(
                color: Colors.white,
                padding: EdgeInsets.all(15),
                child: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    return Cardpersonusedclothe(
                        usedclotheModel: controller.data[index]);
                  },
                ),
              ),
            )));
  }
}
