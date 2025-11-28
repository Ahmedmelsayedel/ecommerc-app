import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';
class Addfavouritedata {
  Curd curd;
  Addfavouritedata(this.curd);
  add(int id, int userid) async {
    var response = await curd.postdata(
        Linkip.addfav, {"userid": userid.toString(), "id": id.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class Deletefavouritedata {
  Curd curd;
  Deletefavouritedata(this.curd);
  add(int id, int userid) async {
    var response = await curd.postdata(
        Linkip.deletefav, {"userid": userid.toString(), "id": id.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class Viewfavouritedata {
  Curd curd;
  Viewfavouritedata(this.curd);
  get(int id) async {
    var response = await curd.postdata(Linkip.selectfav, {
     
      "id": id.toString()});
    return response.fold((l) => l, (r) => r);
  }
}
