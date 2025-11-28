import 'package:get/get.dart';

import 'package:souq_elbalad/funcation/curd.dart';


class Binding extends Bindings {
  @override
  void dependencies() {
    Get.put(Curd());
  
  }
}
