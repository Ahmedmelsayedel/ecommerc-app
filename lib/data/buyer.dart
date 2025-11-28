import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class BillBuyerData {
  Curd curd;
  BillBuyerData(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.billbuyer, {"id": id});
    return response.fold((l) => l, (r) => r);
  }
}

class DeleteOrderData {
  Curd curd;
  DeleteOrderData(this.curd);
  delete(String id) async {
    var response = await curd.postdata(Linkip.deleteorder, {"id": id});
     return response.fold((l) => l, (r) => r);
  }
}
class ArchieveBuyerData {
  Curd curd;
  ArchieveBuyerData(this.curd);
  get(String id) async {
    var response = await curd.postdata(Linkip.archievebuyer, {
      "id":id
    });
    return response.fold((l) => l, (r) => r);
  }
}