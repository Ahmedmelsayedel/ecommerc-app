import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Countrydata {
  Curd curd;
  Countrydata(this.curd);
  country() async {
    var response = await curd.postdata(Linkip.country, {});
     return response.fold((l) => l, (r) => r);
  }
}
class Porvincedata {
  Curd curd;
  Porvincedata(this.curd);
  country(String id) async {
    var response = await curd.postdata(Linkip.province, {
      "id":id.toString()
    });
     return response.fold((l) => l, (r) => r);
  }
}
class Citydata {
  Curd curd;
  Citydata(this.curd);
  country(String id) async {
    var response = await curd.postdata(Linkip.city, {
      "idprov":id.toString()
    });
     return response.fold((l) => l, (r) => r);
  }
}
