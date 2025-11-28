
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/seller/settingstorecontroller.dart';
import 'package:souq_elbalad/widget/elevated.dart';

class Changelogo extends StatelessWidget {
  const Changelogo({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Settingstorecontroller());
    return GetBuilder<Settingstorecontroller>(
        builder: (controller) => Scaffold(
              appBar: AppBar(),
              body: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: ListView(
                  children: [
                    Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 170,
                            backgroundColor: Colors.black,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(170),
                              child: controller.files != null
                                  ? Image.memory(
                                      Uint8List.fromList(
                                        controller.files!.bytes!,
                                      ),
                                      height: getValueForScreenType<double>(
                                        context: context,
                                        mobile: 400,
                                        tablet: 400,
                                        desktop: 400,
                                      ),
                                      width: getValueForScreenType<double>(
                                        context: context,
                                        mobile: 400,
                                        tablet: 400,
                                        desktop: 400,
                                      ),
                                    )
                                  : controller.storeModel!.image != null
                                      ? CachedNetworkImage(
                                          imageUrl:
                                              "${Linkip.storelogo}/${controller.storeModel!.image}",
                                          height: 400,
                                          width: 400,
                                          fit: BoxFit.cover)
                                      : Image.asset("image/icon/profile.png"),
                            ),
                          ),
                          Positioned(
                              right: 0,
                              bottom: 0,
                              child: IconButton(
                                  onPressed: () {
                                    controller.choosefile();
                                  },
                                  icon: const Icon(
                                    Icons.camera_alt,
                                    size: 50,
                                    color: Appcolor.scondcolor,
                                  )))
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Elevated(
                      text: "115".tr,
                      onPressed: () {
                        controller.addlogo();
                      },
                    )
                  ],
                ),
              ),
            ));
  }
}
