class StoreModel {
  int? id;
  String? nameEn;
  String? nameAr;
  String? personName;
  int? phoneNumber;
  int? delivery;
  int? countryId;
  int? provinceId;
  int? cityId;
  int? porductTypeId;
  String? countryName;
  String? provinceName;
  String? cityName;
  String? productname;
  int? userId;
  String? street;
  String? image;
  int? views;
  int? rate;
  int? followers;

  StoreModel(
      {this.id,
      this.nameEn,
      this.nameAr,
      this.personName,
      this.phoneNumber,
      this.delivery,
      this.countryId,
      this.provinceId,
      this.cityId,
      this.porductTypeId,
      this.countryName,
      this.provinceName,
      this.cityName,
      this.productname,
      this.userId,
      this.street,
      this.image,
      this.views,
      this.rate,
      this.followers});

  StoreModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameEn = json['name_en'];
    nameAr = json['name_ar'];
    personName = json['person_name'];
    phoneNumber = json['phone_number'];
    delivery = json['delivery'];
    countryId = json['country_id'];
    provinceId = json['province_id'];
    cityId = json['city_id'];
    porductTypeId = json['porduct_type_id'];
    countryName = json['country_name'];
    provinceName = json['province_name'];
    cityName = json['city_name'];
    productname = json['productname'];
    userId = json['user_id'];
    rate = json['rate'];
    image = json["image_name"];
    views = json["view_count"];
    street = json["street"];
    followers = json["followers"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_en'] = nameEn;
    data['name_ar'] = nameAr;
    data['person_name'] = personName;
    data['phone_number'] = phoneNumber;
    data['delivery'] = delivery;
    data['country_id'] = countryId;
    data['province_id'] = provinceId;
    data['city_id'] = cityId;
    data['porduct_type_id'] = porductTypeId;
    data['country_name'] = countryName;
    data['province_name'] = provinceName;
    data['city_name'] = cityName;
    data['productname'] = productname;
    data['user_id'] = userId;
    data["rate"] = rate;
    return data;
  }
}
