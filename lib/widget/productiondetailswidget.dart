import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';

import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/seller/productionsellercontorller.dart';

import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/widget/rowresetwidget.dart';

class Productiondetailswidget extends GetView<Userproductiondetailscontroller> {
  final ViewprodcationModel viewprodcationModel;
  const Productiondetailswidget({super.key, required this.viewprodcationModel});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      InkWell(
        onTap: () {
          controller.photoview(
            "${Linkip.imageproducations}/${viewprodcationModel.imageName}",
          );
        },
        child: Center(
          child: Container(
            alignment: Alignment.center,
            height: getValueForScreenType<double>(
              context: context,
              mobile: 500,
              tablet: 600,
              desktop: 900,
            ),
            decoration: const BoxDecoration(
                border: Border(bottom: BorderSide()),
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50))),
            child: CachedNetworkImage(
              height: getValueForScreenType<double>(
                context: context,
                mobile: 400,
                tablet: 500,
                desktop: 700,
              ),
              imageUrl:
                  "${Linkip.imageproducations}/${viewprodcationModel.imageName}",
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
      const SizedBox(
        height: 10,
      ),
      RowResetWidget(title: "31".tr, body: " ${viewprodcationModel.nameAr!}"),
      RowResetWidget(title: "34".tr, body: " ${viewprodcationModel.price}"),
      RowResetWidget(title: "32".tr, body: "${viewprodcationModel.sizeType}"),
      Row(
        children: [
          RowResetWidget(
              title: "33".tr, body: "${viewprodcationModel.discount}"),
          const Spacer(),
          controller.type == true
              ? MaterialButton(
                  onPressed: () {
                    controller.gotoaddDiscount(viewprodcationModel);
                  },
                  color: Appcolor.appcolor,
                  child: Text(
                    "170".tr,
                    style: TextStyle(color: Colors.white),
                  ),
                )
              : SizedBox()
        ],
      ),
      RowResetWidget(
          title: "44".tr,
          body:
              "${controller.priceproduct(viewprodcationModel, controller.price) - controller.priceproduct(viewprodcationModel, controller.price) * viewprodcationModel.discount! / 100}"),
      RowResetWidget(
          title: "43".tr, body: "${viewprodcationModel.anotherDetails}"),
      Row(
        children: [
          RowResetWidget(title: "155".tr, body: "${viewprodcationModel.count}"),
          Spacer(),
          if (controller.type == false)
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(
              onPressed: () {
                controller.counter >= viewprodcationModel.count!
                    ? controller.showsnakbart()
                    : controller.increase();
              },
              icon: Icon(Icons.add),
            ),
            Text(
              "${controller.counter}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () {
                controller.counter != 1 ? controller.decrease() : null;
              },
              icon: Icon(Icons.remove),
            ),
          ]),
        ),
        ],
      ),
     
      
    ]);
  }
}
