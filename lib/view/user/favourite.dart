import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/addfavcontroller.dart';
import 'package:souq_elbalad/controller/user/userproductionviewcontroller.dart';

import 'package:souq_elbalad/widget/newcardproductionfav.dart';

class Favourite extends StatelessWidget {
  const Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Addfavcontroller());
    
    return GetBuilder<Addfavcontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(
                title: Text("133".tr),
              ),
              body: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(15),
                  child: GridView.builder(
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2),
                      itemCount: controller.getfav.length,
                      itemBuilder: (context, index) {
                        if (controller.getfav.isNotEmpty) {
                          return Newcardproductionfav(
                              viewprodcationModel: controller.getfav[index]);
                        } else {
                          return const Center(
                            child: Text(""),
                          );
                        }
                      })),
            )));
  }
}
