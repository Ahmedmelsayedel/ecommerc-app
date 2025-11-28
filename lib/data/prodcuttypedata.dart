import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Prodcuttypedata {
  Curd curd;
  Prodcuttypedata(this.curd);
    type() async {
    var response = await curd.postdata(Linkip.product, {});
     return response.fold((l) => l, (r) => r);
  }
}
