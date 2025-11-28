import 'package:file_picker/file_picker.dart';

import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/insertstoredata.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/imagefile.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/storemodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Settingstorecontroller extends GetxController {
  String? image;

  Statesrequest statesrequest = Statesrequest.none;
  Logostoredata logostoredata = Logostoredata(Get.find());
  StoreModel? storeModel;
  Myservcis myservcis = Get.find();
  @override
  void onInit() {
        
    storeModel = Get.arguments["store"];
    storeModel!.image == null ? image = "icon.png" : image = storeModel!.image;

    super.onInit();
  }

  goToUpdateStore(StoreModel storeModel) {
    Get.toNamed(Pagename.updatestore, arguments: {"store": storeModel});
  }

  PlatformFile? files;
  choosefile() async {
    files = await fileUploadImage();
    update();
  }

  addlogo() async {
    statesrequest = Statesrequest.loading;
    if (files == null) return Get.snackbar("80".tr, "90".tr);
    var response = await logostoredata.add(storeModel!.id!, image!, files!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        Get.offAllNamed(Pagename.showstore);
        Get.snackbar("116".tr, "117".tr);
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  goToChangeLogo(String image) {}
}
