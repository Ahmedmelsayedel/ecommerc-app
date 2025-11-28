import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/controller/seller/showstorecontroller.dart';

import 'package:souq_elbalad/widget/listtiledrawer.dart';
import 'package:souq_elbalad/widget/titledrawer.dart';

class Drawerhome extends GetView<Showstorecontroller> {
  const Drawerhome({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const Titledrawer(),
        Listtiledrawer(
          icon: Icons.person,
          title: "112".tr,
          onTap: () {
            Get.toNamed(Pagename.profile);
          },
        ),
        Listtiledrawer(
          icon: Icons.receipt_sharp,
          title: "17".tr,
          onTap: () {
            controller.goToBillseller();
          },
        ),
        Listtiledrawer(
          title: "179".tr,
          icon: Icons.payment_outlined,
          onTap: () {
            controller.getcommssion();
          },
        ),
        Listtiledrawer(
          title: "180".tr,
          icon: Icons.account_balance_wallet_outlined,
          onTap: () {
            controller.gotoChangeNumberPay();
          },
        ),
     //   Listtiledrawer(
       //   icon: Icons.language,
       ///   title: "56".tr,
       //   onTap: () {
       //     controller.goToChangeLanguage();
       //   },
      //  ),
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
