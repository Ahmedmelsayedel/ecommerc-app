import 'package:get/get.dart';
import 'package:souq_elbalad/class/appcolor.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/prodcutions.dart';
import 'package:souq_elbalad/data/user.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';


class Storfollowcontroller extends GetxController {
  Myservcis myservcis = Get.find();
  Storefollowdata storefollowdata = Storefollowdata(Get.find());
  Statesrequest statesrequest = Statesrequest.none;
  List<StoreModel> store = [];
  List dataproducations = [];
  Userproducationsdata userproducationsdata = Userproducationsdata(Get.find());

  @override
  void onInit() {
    getstore();
    super.onInit();
  }

  getstore() async {
    store.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await storefollowdata
        .get(myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responselist = response["data"];
        store.addAll(responselist.map((e) => StoreModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
    viewproducations(int id, StoreModel data2) async {
    dataproducations.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response = await userproducationsdata.get(
        id.toString(), myservcis.sharedPreferences.getInt("id").toString());
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        dataproducations.addAll(responsebody);
        Get.toNamed("/production/${data2.nameEn}",
            arguments: {"data": dataproducations, "data2": data2});
      } else {
        Get.snackbar("97".tr, "101".tr, backgroundColor: Appcolor.thirdcolor);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
    String deliverytype(int val) {
    if (val == 1) {
      return "100".tr;
    } else {
      return "";
    }
  }

}
