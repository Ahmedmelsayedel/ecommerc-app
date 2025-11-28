class BillModel {
  int? id;
  String? productName;
  int? price;
  String? sizeType;
  String? imageName;
  String? nameBuyer;
  int? phoneBuyer;
  String? adressBuyer;
  int? statusOrder;
  int? storeId;
  int? buyerId;
  String? nameEn;
  String? nameAr;
  int? userId;
  String? personName;
  int? phoneSeller;
  int? count;
  int? priceone;

  BillModel(
      {this.id,
      this.productName,
      this.price,
      this.sizeType,
      this.imageName,
      this.nameBuyer,
      this.phoneBuyer,
      this.adressBuyer,
      this.statusOrder,
      this.storeId,
      this.buyerId,
      this.nameEn,
      this.nameAr,
      this.userId,
      this.personName,
      this.phoneSeller,
      this.count,
      this.priceone});

  BillModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productName = json['product_name'];
    price = json['price'];
    sizeType = json['size_type'];
    imageName = json['image_name'];
    nameBuyer = json['name_buyer'];
    phoneBuyer = json['phone_buyer'];
    adressBuyer = json['adress_buyer'];
    statusOrder = json['status_order'];
    storeId = json['store_id'];
    buyerId = json['buyer_id'];
    nameEn = json['name_en'];
    nameAr = json['name_ar'];
    userId = json['user_id'];
    personName = json['person_name'];
    phoneSeller = json['phone_number'];
    count = json["count"];
    priceone = json["priceone"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_name'] = productName;
    data['price'] = price;
    data['size_type'] = sizeType;
    data['image_name'] = imageName;
    data['name_buyer'] = nameBuyer;
    data['phone_buyer'] = phoneBuyer;
    data['adress_buyer'] = adressBuyer;
    data['status_order'] = statusOrder;
    data['store_id'] = storeId;
    data['buyer_id'] = buyerId;
    data['name_en'] = nameEn;
    data['name_ar'] = nameAr;
    data['user_id'] = userId;

    return data;
  }
}
