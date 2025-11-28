import 'package:get/get.dart';
import 'package:souq_elbalad/data/usedclothed.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/usedclothemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';
import 'package:souq_elbalad/view/photoview.dart';

class Personusedclothcontroller extends GetxController {
  Statesrequest statesrequest = Statesrequest.none;
  Myservcis myservcis = Get.find();
  List<UsedclotheModel> data = [];
  Selectusedclothedperson selectusedclothedperson =
      Selectusedclothedperson(Get.find());
  Deleteusedclothedperson deleteusedclothedperson =
      Deleteusedclothedperson(Get.find());

  int? id;
  @override
  void onInit() {
    id = myservcis.sharedPreferences.getInt("id")!;
    selectpersonusedclothe();
    super.onInit();
  }

  selectpersonusedclothe() async {
    statesrequest = Statesrequest.loading;
    update();
    var response = await selectusedclothedperson.get(id!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        data.addAll(responsebody.map((e) => UsedclotheModel.formJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  deletepersonusedclothe(int id, String image) async {
    await deleteusedclothedperson.get(id, image);
    data.removeWhere((e) => e.id == id);
    update();
  }
  photoview(String link) {
    Get.to(() => Photoview(linkip: link));
  }
}
