class ViewprodcationModel {
  int? id;
  String? nameAr;
  String? nameEn;
  String? anotherDetails;
  String? imageName;
  int? price;
  int? discount;
  String? sizeType;
  int? storeId;
  String? priceafterdiscount;
  String? time;
  int? favourite;
  int? userfav;
  int? userid;
  int? count;
  int? fav;

  ViewprodcationModel(
      {this.id,
      this.nameAr,
      this.nameEn,
      this.anotherDetails,
      this.imageName,
      this.price,
      this.discount,
      this.sizeType,
      this.storeId,
      this.priceafterdiscount,
      this.time,
      this.favourite,
      this.userfav,
      this.userid,
      this.fav,
      this.count});

  ViewprodcationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    anotherDetails = json['another_details'];
    imageName = json['image_name'];
    price = json['price'];
    discount = json['discount'];
    sizeType = json['size_type'];
    storeId = json['store_id'];
    priceafterdiscount = json['priceafterdiscount'];
    time = json["time"];
    favourite = json["favourite"];
    userfav = json["user_fav"];
    userid = json["user_id"];
    fav = json["fav"];
    count = json["count"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['another_details'] = anotherDetails;
    data['image_name'] = imageName;
    data['price'] = price;
    data['discount'] = discount;
    data['size_type'] = sizeType;
    data['store_id'] = storeId;
    data['priceafterdiscount'] = priceafterdiscount;
    data["time"] = time;
    return data;
  }
}
