class CityModel {
  int? id;
  String? nameAr;
  String? nameEn;
  int? countryId;
  int? provinceId;

  CityModel(
      {this.id, this.nameAr, this.nameEn, this.countryId, this.provinceId});

  CityModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameAr = json['name_ar'];
    nameEn = json['name_en'];
    countryId = json['country_id'];
    provinceId = json['province_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    data['country_id'] = countryId;
    data['province_id'] = provinceId;
    return data;
  }
}