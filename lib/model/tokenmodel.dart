class TokenModel {
  String? phoneToken;

  TokenModel({this.phoneToken});

  TokenModel.fromJson(Map<String, dynamic> json) {
    phoneToken = json['phone_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone_token'] = phoneToken;
    return data;
  }
}