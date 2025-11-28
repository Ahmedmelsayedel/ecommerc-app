import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/mainpagefolder/personusedclothcontroller.dart';
import 'package:souq_elbalad/controller/mainpagefolder/selectuseclothecontroller.dart';

import 'package:souq_elbalad/model/usedclothemodel.dart';

import 'package:souq_elbalad/widget/rowpriceproduction.dart';

class Cardpersonusedclothe extends StatelessWidget {
  final UsedclotheModel usedclotheModel;
  const Cardpersonusedclothe({
    super.key,
    required this.usedclotheModel,
  });

  @override
  Widget build(BuildContext context) {
    Personusedclothcontroller controller = Get.put(Personusedclothcontroller());
    return InkWell(
        onTap: () {
          controller
              .photoview("${Linkip.imageuesdcloth}/${usedclotheModel.image}");
        },
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: getValueForScreenType<double>(
            context: context,
            mobile: 25,
            tablet: 70,
            desktop: 60,
          )),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  Jiffy.parse("${usedclotheModel.time}").fromNow(),
                  style: const TextStyle(color: Appcolor.scondcolor),
                ),
              ),
              CachedNetworkImage(
                imageUrl: "${Linkip.imageuesdcloth}/${usedclotheModel.image}",
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              Row(
                children: [
                  Rowpriceproduction(
                      title: "207".tr, body: "0${usedclotheModel.phone}"),
                  Spacer(),
                  IconButton(
                      onPressed: () {
                        controller.deletepersonusedclothe(
                            usedclotheModel.id!, usedclotheModel.image!);
                      },
                      icon: Icon(Icons.delete))
                ],
              ),
              const Divider()
            ],
          ),
        ));
  }
}
