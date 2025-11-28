import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Testdata {
  Curd curd;
  Testdata(this.curd);
  send(String ar, String en, String id,String proid) async {
    var response = await curd.postdata(Linkip.test,
        {"namear": ar, "nameen": en, "countryid": id, "provinceid": proid});
    return response.fold((l) => l, (r) => r);
  }
}
