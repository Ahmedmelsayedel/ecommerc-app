import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/data/chatdata.dart';
import 'package:souq_elbalad/funcation/handlingdata.dart';
import 'package:souq_elbalad/funcation/statesrequest.dart';
import 'package:souq_elbalad/model/chatmodel.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';

class Chatpagecontroller extends GetxController {
  SendMessagedata sendMessagedata = SendMessagedata(Get.find());
  ChatMessagedata chatMessagedata = ChatMessagedata(Get.find());
  SendChatdata sendChatdata = SendChatdata(Get.find());
  List<ChatModel> chatmessage = [];
  int? id;

  Statesrequest statesrequest = Statesrequest.none;
  late TextEditingController message;
  Myservcis myservcis = Get.find();
  @override
  void onInit() {
    message = TextEditingController();
    id = myservcis.sharedPreferences.getInt("id")!;
    myservcis.sharedPreferences.getInt("send") == 1 ? null : sendchat();
    
    getmseeage();

    super.onInit();
  }

  getmseeage() async {
    statesrequest = Statesrequest.loading;
    update();
    var response = await chatMessagedata.get(id!, id!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        List responsebody = response["data"];
        chatmessage.addAll(responsebody.map((e) => ChatModel.fromJson(e)));
      }
    } else {
      statesrequest = Statesrequest.failur;
    }
    update();
  }

  sendmessage() async {
    await sendMessagedata.send(message.text, id!);

    chatmessage.add(ChatModel(
        message: message.text,
        senderid: id,
        receiverid: 1,
        read: 0,
        time: DateTime.now().toString()));
        chatmessage.add(ChatModel(
        message: "176".tr,
        senderid: 1,
        receiverid: id,
        read: 0,
        time: DateTime.now().toString()));
    message.clear();
    update();
  }

  sendchat() async {
    print("//////////////////////////////////////////start");
    statesrequest = Statesrequest.loading;
    update();

    var response = await sendChatdata.send(
        myservcis.sharedPreferences.getString("name")!,
        myservcis.sharedPreferences.getInt("id")!);
    statesrequest = handlingdata(response);
    if (statesrequest == Statesrequest.success) {
      if (response["status"] == "success") {
        myservcis.sharedPreferences.setInt("send", 1);
        Get.toNamed(Pagename.chatpage);
        print("//////////////////////////////////////////end success");
      }
    } else {
      print("//////////////////////////////////////////end fail");
      statesrequest = Statesrequest.failur;
    }
    update();
  }
}
