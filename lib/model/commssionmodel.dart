class CommssionModel {
  int? countorder;
  String? totalprice;
  String? commession;
  int? pay;

  CommssionModel({this.countorder, this.totalprice, this.commession, this.pay});

  CommssionModel.fromJson(Map<String, dynamic> json) {
    countorder = json['countorder'];
    totalprice = json['totalprice'];
    commession = json['commession'];
    pay = json['pay'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['countorder'] = this.countorder;
    data['totalprice'] = this.totalprice;
    data['commession'] = this.commession;
    data['pay'] = this.pay;
    return data;
  }
}