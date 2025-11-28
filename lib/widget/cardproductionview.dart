import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/user/favouritecontorller.dart';
import 'package:souq_elbalad/controller/user/userproductionviewcontroller.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/widget/rowpricebeforediscount.dart';
import 'package:souq_elbalad/widget/rowpriceproduction.dart';
import 'package:souq_elbalad/widget/unavaiable.dart';


class Cardproductionview extends GetView<Userproductionviewcontroller> {
  final ViewprodcationModel viewprodcationModel;
  const Cardproductionview({super.key, required this.viewprodcationModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToProductionsdetails(viewprodcationModel);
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
            Text(
              Jiffy.parse("${viewprodcationModel.time}").fromNow(),
              style: const TextStyle(color: Appcolor.scondcolor),
            ),
            Expanded(
              flex: 20,
              child: CachedNetworkImage(
                height: double.infinity,
                width: double.infinity,
                imageUrl:
                    "${Linkip.imageproducations}/${viewprodcationModel.imageName}",
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
            Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child: viewprodcationModel.count == 0
                            ? const Unavaiable()
                            : Row(
                              children: [
                                Rowpriceproduction(
                                    title: "34".tr,
                                    body:
                                        "${viewprodcationModel.price! - viewprodcationModel.price! * viewprodcationModel.discount! / 100}"),
                                                 SizedBox(width:8),
            if(viewprodcationModel.discount!=0)          Rowpricebeforediscount(title: "173".tr, body: viewprodcationModel.price.toString()),
                              ],
                            )),
                    Expanded(
                      flex: 0,
                      child: GetBuilder<Favouritecontorller>(
                        builder: (favcontroller) => IconButton(
                          onPressed: () {
                            favcontroller.changfavourite(
                                viewprodcationModel.id!,
                                viewprodcationModel.id!);
                          },
                          icon: Icon(favcontroller
                                      .isfavourite[viewprodcationModel.id] ==
                                  1
                              ? Icons.favorite
                              : Icons.favorite_outline),
                          color: Colors.red,
                        ),
                      ),
                    )
                  ],
                )),
            const Divider()
          ],
        ),
      ),
    );
  }
}
