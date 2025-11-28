import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/seller/billsellercontroller.dart';

import 'package:souq_elbalad/model/billmodel.dart';
import 'package:souq_elbalad/widget/materialaccount.dart';
import 'package:souq_elbalad/widget/rowresetwidget.dart';


class CardBillSeller extends GetView<Billsellercontroller> {
  final BillModel billModel;
  const CardBillSeller({super.key, required this.billModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller
            .photoview("${Linkip.imageproducations}/${billModel.imageName}");
      },
      child: Container(
        margin: EdgeInsets.all(getValueForScreenType<double>(
          context: context,
          mobile: 5,
          tablet: 15,
          desktop: 60,
        )),
        color: Appcolor.thirdcolor,
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: "${Linkip.imageproducations}/${billModel.imageName}",
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
            ),
            RowResetWidget(title: "154".tr, body: "${billModel.id}"),
            RowResetWidget(
                title: "40".tr,
                body:
                    "${billModel.nameAr!}"),
            RowResetWidget(title: "53".tr, body: " ${billModel.nameBuyer}"),
            RowResetWidget(title: "54".tr, body: "${billModel.adressBuyer}"),
            RowResetWidget(title: "55".tr, body: " 0${billModel.phoneBuyer}"),
             RowResetWidget(title: "34".tr, body: " ${billModel.priceone}"),
            RowResetWidget(
                title: "50".tr,
                body: controller.status(billModel.statusOrder!)),
            RowResetWidget(title: "32".tr, body: " ${billModel.sizeType}"),
            RowResetWidget(title: "155".tr, body: "${billModel.count}"),
            Row(
              children: [
                RowResetWidget(title: '51'.tr, body: "${billModel.price}  + "+"192".tr),
                const Spacer(),
                if (billModel.statusOrder == 0)
                  Materialaccount(
                    text: "108".tr,
                    onPressed: () {
                      controller.updatestatud(billModel.id!);
                     // controller.gettoken(billModel.buyerId!);
                    },
                  ),
                if (billModel.statusOrder == 1)
                  Materialaccount(
                    text: "109".tr,
                    onPressed: () {
                      controller.updatestatusarchieve(billModel.id!);
                    },
                  )
              ],
            ),
            Divider()
          ],
        ),
      ),
    );
  }
}
