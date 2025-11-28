import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/controller/mainpagefolder/firstpagecontroller.dart';


import 'package:souq_elbalad/widget/listtiledrawer.dart';
import 'package:souq_elbalad/widget/titledrawer.dart';

class Drawerstor extends GetView<Firstpagecontroller> {
  const Drawerstor({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const Titledrawer(),
        //   Listtiledrawer(
        //  icon: Icons.language,
        //   title: "56".tr,
        //    onTap: () {
        //     controller.goToChangeLanguage();
        //    },
        //  ),

        Listtiledrawer(
          icon: Icons.person,
          title: '143'.tr,
          onTap: () {
            controller.goToProfile();
          },
        ),
        Listtiledrawer(
          title: "168".tr,
          icon: Icons.store,
          onTap: () {
            controller.goToStoreFollow();
          },
        ),

        Listtiledrawer(
          title: "133".tr,
          icon: Icons.favorite,
          onTap: () {
            controller.gotofav();
          },
        ),
        Listtiledrawer(
          title: "144".tr,
          icon: Icons.shopping_basket,
          onTap: () {
            controller.goToBasket();
          },
        ),
        Listtiledrawer(
          title: "156".tr,
          icon: Icons.phone,
          onTap: () {
            controller.contactus();
          },
        ),
        Listtiledrawer(
          title: "174".tr,
          icon: Icons.message,
          onTap: () {
            controller.gotosendmessage();
          },
        ),
        const Divider(),
        Listtiledrawer(
          icon: Icons.logout,
          title: "19".tr,
          onTap: () {
            controller.logout();
          },
        )
      ],
    );
  }
}
