


import 'package:file_picker/file_picker.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Insertstoredata {
  Curd curd;
  Insertstoredata(this.curd);
  insert(
      String nameen,
      String namear,
      String phone,
      String countyrid,
      String person,
      String provinceid,
      String cityid,
      String productid,
      String delivery,
      String countryname,
      String provincename,
      String cityname,
      String productname,
      String userid,
      String street) async {
    var response = await curd.postdata(Linkip.inserstore, {
      "nameen": nameen,
      "namear": namear,
      "person": person,
      "phone": phone,
      "countryid": countyrid,
      "provinceid": provinceid,
      "cityid": cityid,
      "productid": productid,
      "delivery": delivery,
      "countryname": countryname,
      "provincename": provincename,
      "cityname": cityname,
      "productname": productname,
      "userid": userid,
      "street":street
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Updatestoredata {
  Curd curd;
  Updatestoredata(this.curd);
  update(
      String nameen,
      String namear,
      String phone,
      String countyrid,
      String person,
      String provinceid,
      String cityid,
      String productid,
      String delivery,
      String countryname,
      String provincename,
      String cityname,
      String productname,
      String id,
      String street) async {
    var response = await curd.postdata(Linkip.updatestore, {
      "id": id,
      "nameen": nameen,
      "namear": namear,
      "person": person,
      "phone": phone,
      "delivery": delivery,
      "countryid": countyrid,
      "countryname": countryname,
      "provinceid": provinceid,
      "provincename": provincename,
      "cityid": cityid,
      "cityname": cityname,
      "productid": productid,
      "productname": productname,
      "street":street
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Deletestoredata {
  Curd curd;
  Deletestoredata(this.curd);
  delete(String id,String oldimage) async {
    var response = await curd.postdata(Linkip.deletestore, {"id": id,"old":oldimage});
    return response.fold((l) => l, (r) => r);
  }
}

class Logostoredata {
  Curd curd;
  Logostoredata(this.curd);
  add(int id, String image,PlatformFile? file) async {
    var response = await curd.addRequestWithImageOne(
        Linkip.logo, {"id": id.toString(), "oldimage": image}, file);
        return response.fold((l) => l, (r) => r);
  }
}
