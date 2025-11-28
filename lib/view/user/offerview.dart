import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/controller/user/favouritecontorller.dart';
import 'package:souq_elbalad/controller/user/offercontroller.dart';


import 'package:souq_elbalad/widget/newcardproduction.dart';

class Offerview extends StatelessWidget {
  const Offerview({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Offercontroller());
    Favouritecontorller fav = Get.put(Favouritecontorller());

    return GetBuilder<Offercontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              
              appBar: AppBar(
                title: Text("141".tr),
              ),
              body: Container(
  color: Colors.white,

                padding: const EdgeInsets.all(15),
                child: ListView(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2),
                      itemCount: controller.offer.length,
                      itemBuilder: (context, index) {
                        if (controller.offer.isNotEmpty) {
                          fav.isfavourite[controller.offer[index].id] =
                              controller.offer[index].fav;

                          return Newcardproduction(
                              viewprodcationModel: controller.offer[index]);
                        } else {
                          return const Text("no data");
                        }
                      },
                    )
                  ],
                ),
              ),
            )));
  }
}
