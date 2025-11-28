
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';

class Userproductiondetailscontroller extends GetxController {
  int counter = 1;
  int? price;
  int? number;
   Myservcis myservcis = Get.find();
  increase() {
    counter = counter + 1;

    price = price! + number!;

    update();
    print(counter);
    print(price);
  }

  decrease() {
    counter = counter - 1;
    price = price! - number!;
    update();
    print(counter);
  }

  @override
  void onInit() {
    statesrequest = Statesrequest.loading;
    update();
    if (Get.arguments["data"] != null) {
      viewprodcationModel = Get.arguments["data"];
    } else if (Get.arguments["details"] != null) {
      viewprodcationModel = Get.arguments["details"];
    } else {
      type = true;
      viewprodcationModel = Get.arguments["producations"];
    }
    price = viewprodcationModel!.price;
    number = viewprodcationModel!.price;
    statesrequest = Statesrequest.none;

    super.onInit();
  }

  // int? price;
  // bool isloading = false;
  // Pricedata pricedata = Pricedata(Get.find());
  bool type = false;
  ViewprodcationModel? viewprodcationModel;

  Statesrequest statesrequest = Statesrequest.none;

  goToUserDetails() {
    Get.toNamed(Pagename.detailsuser, arguments: {
      "data": viewprodcationModel,
      "price": priceproduct(viewprodcationModel!, price),
      "count": counter
    });
  }

  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }

  goToUpdateProducations(ViewprodcationModel viewprodcationModel) {
    Get.toNamed(Pagename.updateproducation,
        arguments: {"producations": viewprodcationModel});
  }

  // getprice() async {
  //   isloading = true;
  //   var response = await pricedata.get(viewprodcationModel!.id.toString());//    price = response["data"]["price"];
  //   print("----------------------${price}");
//    isloading = false;
  // update();
  // }
  int priceproduct(ViewprodcationModel viewmodel, int? price) {
    if (price == null) {
      return viewmodel.price!;
    } else {
      return price;
    }
  }

  showsnakbart() {
    Get.snackbar("97".tr, "158".tr);
  }

  showsnakbart2() {
    Get.snackbar("97".tr, "159".tr);
  }
 checkauthtoaddorder() {
    myservcis.sharedPreferences.getInt("id") == null
        ? Get.toNamed(Pagename.login)
        : goToUserDetails();
  }
  gotoaddDiscount( ViewprodcationModel v) {
    Get.toNamed(Pagename.addDiscount,arguments: {"id":v.id});
  }
}
