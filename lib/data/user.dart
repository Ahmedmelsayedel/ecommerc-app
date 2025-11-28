import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Viewstoredata {
  Curd curd;
  Viewstoredata(this.curd);
  get(String countryid, String provinceid, String cityid,
      String productid) async {
    var response = await curd.postdata(Linkip.selectuser, {
      "countryid": countryid,
      "provinceid": provinceid,
      "cityid": cityid,
      "productid": productid
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Addorderdata {
  Curd curd;
  Addorderdata(this.curd);
  add(
      String productname,
      String price,
      String image,
      String buyername,
      String buyerphone,
      String adress,
      String priceone,
      String size,
      String storeid,
      int count,
      String userid) async {
    var response = await curd.postdata(Linkip.addorderuser, {
      "productname": productname,
      "price": price,
      "imagename": image,
      "buyername": buyername,
      "buyerphone": buyerphone,
      "adress": adress,
      "priceone": priceone,
      "size": size,
      "storeid": storeid,
      "userid": userid,
      "count": count.toString()
    });
    return response.fold((l) => l, (r) => r);
  }
}

class BillSellerData {
  Curd curd;
  BillSellerData(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.billseller, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class UpdateStatusData {
  Curd curd;
  UpdateStatusData(this.curd);
  update(String id) async {
    var response = await curd.postdata(Linkip.statusupdate, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class UpdateStatusarchieveData {
  Curd curd;
  UpdateStatusarchieveData(this.curd);
  update(String id) async {
    var response = await curd.postdata(Linkip.statusarchieve, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class ArchieveData {
  Curd curd;
  ArchieveData(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.archieveseller, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class Rateuserdata {
  Curd curd;
  Rateuserdata(this.curd);
  send(int rate, int userid, int storeid) async {
    var response = await curd.postdata(Linkip.rate, {
      "rate": rate.toString(),
      "storeid": storeid.toString(),
      "userid": userid.toString()
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Offerdata {
  Curd curd;
  Offerdata(this.curd);
  get(String id, String sort, String country, String province,
      String city) async {
    var response = await curd.postdata(Linkip.offer, {
      "userid": id,
      "sort": sort,
      "country": country,
      "province": province,
      "city": city
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Storefollowdata {
  Curd curd;
  Storefollowdata(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.storefollow, {"id": id});

    return response.fold((l) => l, (r) => r);
  }
}

class ChangeNumberPaydata {
  Curd curd;
  ChangeNumberPaydata(this.curd);
  change(int userid, String number) async {
    var response = await curd.postdata(Linkip.changeNumberPay,
        {"userid": userid.toString(), "number": number.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class Getcommssiondata {
  Curd curd;
  Getcommssiondata(this.curd);
  get(int userid) async {
    var response =
        await curd.postdata(Linkip.getcommssion, {"userid": userid.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class Paydata {
  Curd curd;
  Paydata(this.curd);
  update(int userid) async {
    var response =
        await curd.postdata(Linkip.payongoing, {"userid": userid.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class Cancelorderdata {
  Curd curd;
  Cancelorderdata(this.curd);
  update(int id) async {
    var response =
        await curd.postdata(Linkip.cancelorder, {"id": id.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class StoreCatagriesdata {
  Curd curd;
  StoreCatagriesdata(this.curd);
  get(int id) async {
    var response =
        await curd.postdata(Linkip.selectstorecatagries, {"id": id.toString()});
        return response.fold((l) => l, (r) => r);
  }
}

class Storehightratedata {
  Curd curd;
  Storehightratedata(this.curd);
  get() async {
    var response =
        await curd.postdata(Linkip.selectstorerate, {});
        return response.fold((l) => l, (r) => r);
  }
}
