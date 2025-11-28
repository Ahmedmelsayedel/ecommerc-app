import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';


class Offercontroller extends GetxController {
  String? country;
  String? city;
  String? province;
  String? product;
  Statesrequest statesrequest = Statesrequest.loading;
  Offerdata offerdata = Offerdata(Get.find());
  List<ViewprodcationModel> offer = [];
  Myservcis myservcis = Get.find();
  @override
  void onInit() {
    product = myservcis.sharedPreferences.getString("product");
    city = myservcis.sharedPreferences.getString("city");
    country = myservcis.sharedPreferences.getString("country");
    province = myservcis.sharedPreferences.getString("province");
    if (Get.arguments != null) {
      offer = Get.arguments["offer"] ?? [];
    } else {
      offer = [];
    //  getoffer();
    }
    super.onInit();
    statesrequest = Statesrequest.none;
  }

  goToProductionsdetails(ViewprodcationModel view) {
    Get.toNamed(Pagename.productiondetails, arguments: {
      "data": view,
    });
  }

  getoffer() async {
    offer.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await offerdata.get(
        myservcis.sharedPreferences.getInt("id").toString(),
        product.toString(),
        country.toString(),
        province.toString(),
        city.toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        print(responsebody);
        offer.addAll(responsebody.map((e) => ViewprodcationModel.fromJson(e)));
        //  Get.toNamed(Pagename.offer, arguments: {"offer": offer});
      } else {
        //   Get.toNamed(Pagename.offer);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
}
