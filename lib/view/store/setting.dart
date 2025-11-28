import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/handlingdataview.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/seller/settingstorecontroller.dart';

import 'package:souq_elbalad/view/store/changelogo.dart';
import 'package:souq_elbalad/widget/rowprofile.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Settingstorecontroller());

    return GetBuilder<Settingstorecontroller>(
        builder: (controller) => Handlingdataview(
            statesrequest: controller.statesrequest,
            widget: Scaffold(
              appBar: AppBar(
                actions: [
                  Text(
                    "${controller.storeModel!.views}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  const Icon(Icons.remove_red_eye_rounded)
                ],
              ),
              body: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: ListView(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => const Changelogo());
                      },
                      child: Center(
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          radius: 70,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(70),
                            child: controller.storeModel!.image != null
                                ? CachedNetworkImage(
                                    imageUrl:
                                        "${Linkip.storelogo}/${controller.storeModel!.image}",
                                    height: 200,
                                    width: 200,
                                    fit: BoxFit.cover,
                                  )
                                : Image.asset("image/icon/profile.png"),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    IconButton(
                        onPressed: () {
                          controller.goToUpdateStore(controller.storeModel!);
                        },
                        icon: const Icon(Icons.edit)),
                    Rowprofile(
                        icon: Icons.person,
                        name: "21".tr,
                        body: "${controller.storeModel!.personName}"),
                    Rowprofile(
                        icon: Icons.store,
                        name: "20".tr,
                        body:
                            "${controller.storeModel!.nameAr!}"),
                    Rowprofile(
                        icon: Icons.phone,
                        name: "22".tr,
                        body: "0${controller.storeModel!.phoneNumber}"),
                    Rowprofile(
                        icon: Icons.favorite,
                        name: "169".tr,
                        body: "${controller.storeModel!.followers}"),
                    //   Rowprofile(
                    //  icon: Icons.location_city,
                    //   name: "23".tr,
                    //  body: "${controller.storeModel!.countryName}"),
                    Rowprofile(
                        icon: Icons.location_history_rounded,
                        name: "24".tr,
                        body: "${controller.storeModel!.provinceName}"),
                    Rowprofile(
                        icon: Icons.location_on,
                        name: "25".tr,
                        body: "${controller.storeModel!.cityName}"),
                    Rowprofile(
                        icon: Icons.streetview_rounded,
                        name: "149".tr,
                        body: "${controller.storeModel!.street}"),
                    Rowprofile(
                        icon: Icons.production_quantity_limits,
                        name: "26".tr,
                        body: "${controller.storeModel!.productname}")
                  ],
                ),
              ),
            )));
  }
}
