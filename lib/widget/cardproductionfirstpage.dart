import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/controller/user/favouritecontorller.dart';
import 'package:souq_elbalad/controller/mainpagefolder/firstpagecontroller.dart';

import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/widget/unavaiable.dart';

class Cardproductionfirstpage extends GetView<Firstpagecontroller> {
  final ViewprodcationModel viewprodcationModel;
  const Cardproductionfirstpage({super.key, required this.viewprodcationModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.goToProductionsdetails(viewprodcationModel);
      },
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Container(
          decoration: BoxDecoration(
              color: Color.fromARGB(255, 219, 221, 219),
              borderRadius: BorderRadius.circular(15)),
          height: 300,
          width: 200,
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Expanded(
                flex: 3,
                child: CachedNetworkImage(
                  fit: BoxFit.fitHeight,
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
                  flex: 1,
                  child: Row(
                    children: [
                      GetBuilder<Favouritecontorller>(
                          builder: (favcontroller) => IconButton(
                                onPressed: () {
                                  favcontroller.checkauthtofav(
                                      viewprodcationModel.id!,
                                      viewprodcationModel.id!);
                                },
                                icon: Icon(favcontroller.isfavourite[
                                            viewprodcationModel.id] ==
                                        1
                                    ? Icons.favorite
                                    : Icons.favorite_outline),
                                color: Colors.red,
                              )),
                      Spacer(),
                      viewprodcationModel.count == 0
                          ? Unavaiable()
                          : viewprodcationModel.discount != 0
                              ? Column(
                                  children: [
                                    Text(
                                      "${viewprodcationModel.price! - viewprodcationModel.price! * viewprodcationModel.discount! / 100}EGP",
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      "${viewprodcationModel.price}EGP",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        decoration: TextDecoration.lineThrough,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  ],
                                )
                              : Text(
                                  "${viewprodcationModel.price! - viewprodcationModel.price! * viewprodcationModel.discount! / 100}EGP",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
