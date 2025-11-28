import 'package:file_picker/file_picker.dart';
import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Addproductionsdata {
  Curd curd;
  Addproductionsdata(this.curd);
  add(
      String nameen,
      String namear,
      String price,
      String details,
      String size,
      String sort,
      String count,
      String country,
      String province,
      String city,
      String id,
      int userid,
      PlatformFile? file) async {
    var response = await curd.addRequestWithImageOne(
        Linkip.addproducations,
        {
          "nameen": nameen,
          "namear": namear,
          "price": price,
          "size": size,
          "details": details,
          "sort": sort,
          "count": count.toString(),
          "country": country,
          "province": province,
          "city": city,
          "id": id,
          "userid": userid.toString()
        },
        file);
    return response.fold((l) => l, (r) => r);
  }
}

class Viewproductionsdata {
  Curd curd;
  Viewproductionsdata(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.selectproducations, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class Updateproductionsdata {
  Curd curd;
  Updateproductionsdata(this.curd);
  add(String nameen, String namear, String price, String details, String size,
      String count, String id, String oldimage, PlatformFile? file) async {
    if (file == null) {
      var response = await curd.postdata(Linkip.updateproducations, {
        "nameen": nameen,
        "namear": namear,
        "price": price,
        "size": size,
        "count": count,
        "details": details,
        "id": id,
        "oldimage": oldimage
      });
      return response.fold((l) => l, (r) => r);
    } else {
      var response = await curd.addRequestWithImageOne(
          Linkip.updateproducations,
          {
            "nameen": nameen,
            "namear": namear,
            "price": price,
            "size": size,
            "count": count,
            "details": details,
            "id": id,
            "oldimage": oldimage
          },
          file);
      return response.fold((l) => l, (r) => r);
    }
  }
}

class Deleteproducationsdata {
  Curd curd;
  Deleteproducationsdata(this.curd);
  delete(String id, String oldimage) async {
    var response = await curd.postdata(Linkip.deleteproducations, {
      "id": id,
      "oldimage": oldimage,
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Userproducationsdata {
  Curd curd;
  Userproducationsdata(this.curd);
  get(String id, String userid) async {
    var response = await curd.postdata(Linkip.userproduction, {
      "id": id,
      "userid": userid,
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Pricedata {
  Curd curd;
  Pricedata(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.price, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class Updatecountdata {
  Curd curd;
  Updatecountdata(this.curd);
  update(String id, String count) async {
    var response =
        await curd.postdata(Linkip.updatecount, {"id": id, "counter": count});
    return response.fold((l) => l, (r) => r);
  }
}


class AddDiscountdata {
  Curd curd;
  AddDiscountdata(this.curd);
  add(int id, String discount) async {
    var response = await curd.postdata(Linkip.addDiscount,
        {"id": id.toString(), "discount": discount.toString()});
    return response.fold((l) => l, (r) => r);
  }
}
class TopPaydata {
  Curd curd;
  TopPaydata(this.curd);
  add(int id) async {
    var response = await curd.postdata(Linkip.toppay,
        {"userid":id.toString()});
    return response.fold((l) => l, (r) => r);
  }
}