import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/homepage/home.dart';
import 'package:souq_elbalad/view/user/billbuyer.dart';
import 'package:souq_elbalad/view/user/favourite.dart';
import 'package:souq_elbalad/view/user/offerview.dart';
import 'package:souq_elbalad/view/user/viewstore.dart';

class Homescreencontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;

  Offerdata offerdata = Offerdata(Get.find());
  Myservcis myservcis = Get.find();

  int curnetpange = 0;
  List page = [
    const Viewstore(),
    const Billbuyer(),
    const Home(),
    const Offerview(),
    const Favourite(),
    
  ];
  List<IconData> iconpage = [
    Icons.store,
    Icons.shopping_basket,
    Icons.location_pin,
    Icons.local_offer,
    Icons.favorite,
    
  ];
  List<String> titlepage = [
    "148".tr,
    '144'.tr,
    '142'.tr,
    '141'.tr,
    '140'.tr,
    
  ];
  changepage(int i) {
    curnetpange = i;
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }

  gotofav() {
    Get.offAndToNamed(Pagename.favourite);
  }

  gotooffer() {
    Get.offAndToNamed(Pagename.offer);
  }

  gotostoreview() {
    Get.offAndToNamed(Pagename.viewstore);
  }

  gotobasket() {
    Get.offAndToNamed(Pagename.billbuyer);
  }

  gotolcoation() {
    Get.offAndToNamed(Pagename.home);
  }

  activefunction(int i, Future<dynamic> one, Future<dynamic> tow,
      Future<dynamic> three, Future<dynamic> four) {
    if (i == 0) {
      one;
    }
    if (i == 2) {
      tow;
    }
    if (i == 3) {
      three;
    }
    if (i == 4) {
      four;
    }
  }
}
 //SingleChildScrollView(
                  //    child: // Your overflowing widget here

                    ////      Row(
                    //    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //    children: [
                      //    Expanded(
                      //      flex: 1,
                      //      child: Custommatrial(
                     //         onPressed: () {
                       //         controller.getfav();
                        //      },
                       //       text: '140'.tr,
                       //       iconData: Icons.favorite,
                       //       active: true,
                       //     ),
                       //   ),
                       //   Expanded(
                       //     flex: 1,
                       //     child: Custommatrial(
                       //       onPressed: () {
                        //        controller.getoffer();
                        //      },
                         //     text: '141'.tr,
                         //     iconData: Icons.local_offer,
                         //     active: true,
                         //   ),
                         // ),
                         /// Expanded(
                         //   flex: 2,
                         //   child: Custommatrial(
                         //     onPressed: () {
                         //       controller.goTohome();
                         //     },
                         //     text: '142'.tr,
                         //     iconData: Icons.store,
                           //   active: true,
                      //     // ),
                        //  ),
                       //   Expanded(
                          //  flex: 1,
                         //   child: Custommatrial(
                          //    onPressed: () {
                           //     controller.goToBasket();
                           //   },
                           //   text: '144'.tr,
                           //   iconData: Icons.shopping_basket,
                           //   active: true,
                           // ),
                       //   ),
                       // ],
                    //  ),
                    //),