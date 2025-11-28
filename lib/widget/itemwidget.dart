import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/user/favouritecontorller.dart';
import 'package:souq_elbalad/controller/user/userproductionviewcontroller.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';


class Itemwidget extends GetView<Userproductionviewcontroller> {
   final ViewprodcationModel viewprodcationModel;
  const Itemwidget( {super.key,required this.viewprodcationModel });

  @override
  Widget build(BuildContext context) {
    Get.put(Userproductionviewcontroller());

    return InkWell(
        onTap: () {
       controller.goToProductionsdetails(viewprodcationModel);
        },
        child: Stack(children: [
          Card(
            child: Column(
              children: [
                CachedNetworkImage(
                height: double.infinity,
                width: double.infinity,
                imageUrl:
                    "${Linkip.imageproducations}/${viewprodcationModel.imageName}",
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
                Row(
                  children: [
                    const Text(
                      "Rating",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                    const SizedBox(
                      width: 50,
                    ),
                    ...List.generate(
                        5,
                        (index) => const Icon(
                              Icons.star,
                              size: 12,
                            ))
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${viewprodcationModel.price!-viewprodcationModel.price!*viewprodcationModel.discount!/100}",
                      style: const TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                    GetBuilder<Favouritecontorller>(
                        builder: (favcontroller) => IconButton(
                              onPressed: () {
                             favcontroller.changfavourite(
                                viewprodcationModel.id!,
                                viewprodcationModel.id!);
                              },
                              icon: Icon(
                                  favcontroller.isfavourite[viewprodcationModel.id] == 1
                                      ? Icons.favorite
                                      : Icons.favorite_outline),
                              color: Colors.red,
                            ))
                  ],
                )
              ],
            ),
          ),
       
          
      
        ]));
  }
}