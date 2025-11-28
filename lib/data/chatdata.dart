import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class ChatMessagedata {
  Curd curd;
  ChatMessagedata(this.curd);
  get(int sender, int reciever) async {
    var response = await curd.postdata(Linkip.selectmessage,
        {"sender": sender.toString(), "reciever": reciever.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class SendMessagedata {
  Curd curd;
  SendMessagedata(this.curd);
  send(String messgae, int senderid) async {
    var response = await curd.postdata(Linkip.sendmessage,
        {"message": messgae, "senderid": senderid.toString()});
    return response.fold((l) => l, (r) => r);
  }
}

class SendChatdata {
  Curd curd;
  SendChatdata(this.curd);
  send(String name, int userid) async {
    var response = await curd.postdata(Linkip.inserchat, {
      "name":name,
      "userid":userid.toString()
    });
    return response.fold((l) => l, (r) => r);
  }
}
