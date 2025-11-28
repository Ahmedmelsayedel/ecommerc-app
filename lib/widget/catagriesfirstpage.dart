import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/controller/mainpagefolder/firstpagecontroller.dart';
import 'package:souq_elbalad/widget/catagriescolumn.dart';

class Catagriesfirstpage extends GetView<Firstpagecontroller> {
  const Catagriesfirstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 150,
        width: double.infinity,
        child: ListView(
            controller: controller.scrollController1,
            reverse: true,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            children: [
                 Catagriescolumn(
                image: "image/icon/Gemini_Generated_Image_p81mbkp81mbkp81m.jpg",
                title: "203".tr,
                onTap: () {
                  Get.toNamed(Pagename.colthesuse);
                },
              ),
              Catagriescolumn(
                  onTap: () {
                    controller.gotoviewstore(1);
                  },
                  image: "image/icon/manwear.png",
                  title: "195".tr),
              Catagriescolumn(
                  onTap: () {
                    controller.gotoviewstore(2);
                  },
                  image: "image/icon/Gemini_Generated_Image_ljo8xtljo8xtljo8.jpg",
                  title: "196".tr),
              Catagriescolumn(
                  onTap: () {
                    controller.gotoviewstore(3);
                  },
                  image:  "image/icon/Gemini_Generated_Image_ha85gnha85gnha85.jpg",
                  title: "197".tr),
              Catagriescolumn(
                  onTap: () {
                    controller.gotoviewstore(4);
                  },
                  image: "image/icon/Gemini_Generated_Image_56kkn456kkn456kk.jpg",
                  title: "198".tr),
              Catagriescolumn(
                  onTap: () {
                    controller.gotoviewstore(5);
                  },
                  image: "image/icon/Gemini_Generated_Image_yb0la6yb0la6yb0l.jpg",
                  title: "199".tr),
              Catagriescolumn(
                  onTap: () {
                    controller.gotoviewstore(7);
                  },
                  image: "image/icon/Gemini_Generated_Image_5m2vu25m2vu25m2v.jpg",
                  title: "200".tr),
            ]));
  }
}
