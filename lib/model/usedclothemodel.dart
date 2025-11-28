class UsedclotheModel {
  int? id;
  int? phone;
  String? image;
  String? time;

  UsedclotheModel({this.id, this.phone, this.image, this.time});

  UsedclotheModel.formJson(Map<String, dynamic> json) {
    id = json["id"];
    phone = json["phone"];
    image = json["image"];
    time = json["time"];
  }
}
