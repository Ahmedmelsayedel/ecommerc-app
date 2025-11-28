import 'package:file_picker/file_picker.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class  Addusedclothed {
  Curd curd;
  Addusedclothed(this.curd);
  add(String phone,int userid, PlatformFile files) async {
    var response = await curd.addRequestWithImageOne(
        Linkip.addusedclothes, {"phone": phone,"userid":userid.toString()}, files);
    return response.fold((l) => l, (r) => r);
  }
}

class Selectusedclothed {
  Curd curd;
  Selectusedclothed(this.curd);
  get() async {
    var response = await curd.postdata(Linkip.selectusedclothes, {});
     return response.fold((l) => l, (r) => r);
  }
}
class Selectusedclothedperson {
  Curd curd;
  Selectusedclothedperson(this.curd);
  get(int userid) async {
    var response = await curd.postdata(Linkip.personusedclothe, {
      "userid":userid.toString()
    });
     return response.fold((l) => l, (r) => r);
  }
}
class Deleteusedclothedperson {
  Curd curd;
  Deleteusedclothedperson(this.curd);
  get(int id ,String image) async {
    var response = await curd.postdata(Linkip.deletepersonusedclothe, {
      "id":id.toString(),
      "oldimage":image
    });
     return response.fold((l) => l, (r) => r);
  }
}
