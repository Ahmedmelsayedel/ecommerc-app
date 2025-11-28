import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/favourite.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/producationsmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Favouritecontorller extends GetxController {
  List<ViewprodcationModel> getfav = [];
  Addfavouritedata addfavouritedata = Addfavouritedata(Get.find());
  Deletefavouritedata deletefavouritedata = Deletefavouritedata(Get.find());
  Myservcis myservcis = Get.find();
  Statesrequest statesrequest = Statesrequest.none;
  Map isfavourite = {};
  setfavourite(id, value) {
    isfavourite[id] = value;

    update();
  }

  changfavourite(int productionid, int id) {
    if (isfavourite[productionid] == 1) {
      setfavourite(productionid, 0);
      deletefavourite(id);
    } else {
      setfavourite(productionid, 1);
      addfavourite(id);
    }
    update();
  }

  addfavourite(int id) async {
    statesrequest = Statesrequest.none;

    var response = await addfavouritedata.add(
        id, myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {}
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  deletefavourite(int id) async {
    statesrequest = Statesrequest.none;

    var response = await deletefavouritedata.add(
        id, myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {}
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  checkauthtofav(int productionid, int id) {
    myservcis.sharedPreferences.getInt("id") == null
        ? Get.toNamed(Pagename.login)
        : changfavourite(productionid, id);
  }
}
