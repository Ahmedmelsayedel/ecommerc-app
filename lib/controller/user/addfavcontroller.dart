import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/favourite.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Addfavcontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  List<ViewprodcationModel> getfav = [];
  Viewfavouritedata viewfavouritedata = Viewfavouritedata(Get.find());

  Myservcis myservcis = Get.find();
  @override
  void onInit() {
    if (Get.arguments != null) {
      getfav = Get.arguments["fav"] ?? [];
    } else {
      //getfavfuncation();
    }
    getfavfuncation();
    super.onInit();
  }

  goToProductiondetails(ViewprodcationModel viewprodcationModel) {
    Get.toNamed(Pagename.productiondetails,
        arguments: {"details": viewprodcationModel});
  }

  getfavfuncation() async {
    getfav.clear();
    statesrequest = Statesrequest.loading;
    update();
    var response =
        await viewfavouritedata.get(myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        getfav.addAll(responsebody.map((e) => ViewprodcationModel.fromJson(e)));
        //  Get.toNamed(Pagename.favourite, arguments: {
        //  "fav": getfav,
        //  });
      } else {
        // Get.toNamed(Pagename.favourite);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }
}
