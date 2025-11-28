import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:souq_elbalad/class/pagename.dart';
import 'package:souq_elbalad/servcis/myservcis.dart';


class Middelware extends GetMiddleware {
  Myservcis myservcis = Get.find();
  @override
  int? get priority => 1;
  @override
  RouteSettings? redirect(String? route) {
      if (myservcis.sharedPreferences.getString("1") == "home") {
      return const RouteSettings(name: Pagename.firstpage);
    }
   
     if(myservcis.sharedPreferences.getString("3")=="userpage"){
      return const RouteSettings(name: Pagename.viewstore);
    }
  
     if (myservcis.sharedPreferences.getString("2") == "store") {
      return const RouteSettings(name: Pagename.showstore);
    }
  
   
    

    return null;
  }
}
