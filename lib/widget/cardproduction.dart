import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';

import 'package:souq_elbalad/controller/seller/viewproductioncontroller.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/widget/rowpricebeforediscount.dart';
import 'package:souq_elbalad/widget/rowpriceproduction.dart';
import 'package:souq_elbalad/widget/unavaiable.dart';

class Cardproduction extends StatelessWidget {
  final ViewprodcationModel producaionModel;
  const Cardproduction({super.key, required this.producaionModel});

  @override
  Widget build(BuildContext context) {
    Viewproductioncontroller controller = Get.put(Viewproductioncontroller());
    return InkWell(
        onTap: () {
          controller.goToProductionsDetails(producaionModel);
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
                  Jiffy.parse("${producaionModel.time}").fromNow(),
                  style: const TextStyle(color: Appcolor.scondcolor),
                ),
              ),
              CachedNetworkImage(
                imageUrl:
                    "${Linkip.imageproducations}/${producaionModel.imageName}",
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              Row(
                children: [
                  producaionModel.count == 0
                      ? Unavaiable()
                      : Rowpriceproduction(
                          title: "34".tr,
                          body:
                              "${producaionModel.price! - producaionModel.price! * producaionModel.discount! / 100}"),
                  SizedBox(
                    width: 10,
                  ),
                  if (producaionModel.discount != 0)
                    Rowpricebeforediscount(
                        title: "173".tr,
                        body: producaionModel.price.toString()),
                  const Spacer(),
                  IconButton(
                      onPressed: () {
                        controller.showdilog(producaionModel.id.toString(),
                            producaionModel.imageName!);
                      },
                      icon: const Icon(Icons.delete))
                ],
              ),
              const Divider()
            ],
          ),
        ));
  }
}
