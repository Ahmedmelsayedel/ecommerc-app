import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/user/billbuyercontroller.dart';

import 'package:souq_elbalad/model/billmodel.dart';
import 'package:souq_elbalad/widget/materialaccount.dart';
import 'package:souq_elbalad/widget/rowresetwidget.dart';

class CardBillBuyer extends GetView<Billbuyercontroller> {
  final BillModel billModel;
  const CardBillBuyer({super.key, required this.billModel});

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
            RowResetWidget(title: "41".tr, body: billModel.personName!),
            RowResetWidget(title: "154".tr, body: "${billModel.id}"),
            Row(
              children: [
                RowResetWidget(title: "40".tr, body: "  ${billModel.nameAr!}"),
              //  IconButton(
                //  onPressed: () {

               //   },
               //   icon: const Icon(
               //     Icons.login,
               //     size: 30,
               //     color: Colors.green,
               //   ),
        //    )
              ],
            ),
            RowResetWidget(
                title: "42".tr, body: "0${billModel.phoneSeller.toString()}"),
            RowResetWidget(title: "34".tr, body: " ${billModel.priceone}"),
            RowResetWidget(
                title: "50".tr,
                body: controller.status(billModel.statusOrder!)),
            RowResetWidget(title: "32".tr, body: "  ${billModel.sizeType}"),
            RowResetWidget(title: "155".tr, body: "${billModel.count}"),
            Row(
              children: [
                RowResetWidget(
                    title: "51".tr,
                    body: "  ${billModel.price}   +  " + "192".tr),
                const Spacer(),
                if (billModel.statusOrder == 0)
                  Materialaccount(
                    text: "28".tr,
                    onPressed: () {
                      controller.showdilog(billModel.id.toString());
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
