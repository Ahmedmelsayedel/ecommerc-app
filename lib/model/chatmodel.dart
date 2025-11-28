

class ChatModel {
  int? id;
  String? message;
  int? senderid;
  int? receiverid;
  int? read;
  String? time;

  ChatModel(
      {this.id,
      this.message,
      this.senderid,
      this.receiverid,
      this.read,
      this.time});

  ChatModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    message = json['message'];
    senderid = json['sender_id'];
    receiverid = json['receiver_id'];
    read = json["read"];
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['message'] = this.message;
    data['sender_id'] = this.senderid;
    data['receiver_id'] = this.receiverid;
    data["read"] = this.read;
    data['time'] = this.time;
    return data;
  }
}
