import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Selectfollowdata {
  Curd curd;
  Selectfollowdata(this.curd);
  select(String userid, String storeid) async {
    var response = await curd
        .postdata(Linkip.getfollow, {"userid": userid, "storeid": storeid});
    return response.fold((l) => l, (r) => r);
  }
}

class Insertfollowdata {
  Curd curd;
  Insertfollowdata(this.curd);
  insert(String userid, storeid) async {
    var response = await curd
        .postdata(Linkip.insertfollow, {"userid": userid, "storeid": storeid});
    return response.fold((l) => l, (r) => r);
  }
}

class Deletefollowdata {
  Curd curd;
  Deletefollowdata(this.curd);
  delete(String userid, String storeid) async {
    var response = await curd
        .postdata(Linkip.deletefollow, {"userid": userid, "storeid": storeid});
    return response.fold((l) => l, (r) => r);
  }
}

class Updatefollowdata {
  Curd curd;
  Updatefollowdata(this.curd);
  update(String storeid) async {
    var response =
        await curd.postdata(Linkip.updatefollow, {"storeid": storeid});
        return response.fold((l) => l, (r) => r);
  }
}
