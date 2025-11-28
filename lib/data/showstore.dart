import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Showstoredata {
  Curd curd;

  Showstoredata(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.selectstore, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class Commessiondata {
  Curd curd;
  Commessiondata(this.curd);
  get() async {
    var response = await curd.postdata(Linkip.commession, {});
    return response.fold((l) => l, (r) => r);
  }
}
