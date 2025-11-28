import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Searchdata {
  Curd curd;
  Searchdata(this.curd);
  select(String search) async {
    var response = await curd.postdata(Linkip.search, {"search": search});
    return response.fold((r) => r, (l) => l);
  }
}