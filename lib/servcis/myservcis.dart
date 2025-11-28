import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class Myservcis extends GetxService {
  late SharedPreferences sharedPreferences;
  Future<Myservcis> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    sharedPreferences = await SharedPreferences.getInstance();
    if (kIsWeb) {
      //   await FirebaseCoreWeb().initializeApp(
      // options: const FirebaseOptions(
      //    apiKey: 'AIzaSyC-intkL2dNqWd5JJP28QHkMWbMhILZnvY',
      //      appId: '1:1082747183692:android:1b0bab72789a05d2a0cae9',
      //     messagingSenderId: '1082747183692',
      // projectId: 'shoppingo-a9f83',
      //  )
      //     );

      // await Firebase.initializeApp();
      //  Running in a web environment
      // You can handle the web-specific logic here
    } else if (Platform.isAndroid || Platform.isIOS) {
      //  try {

      //   await Firebase.initializeApp(
      //   options: const FirebaseOptions(
      //     apiKey: 'AIzaSyC-intkL2dNqWd5JJP28QHkMWbMhILZnvY',
      //    appId: '1:1082747183692:android:1b0bab72789a05d2a0cae9',
      //   messagingSenderId: '1082747183692',
      //   projectId: 'shoppingo-a9f83'));

      // Code that's throwing the FirebaseException
      ///   } catch (e) {
      //  if (e is FirebaseException) {
      //} else {
      //    rethrow;
      //  }
      // }
      // Running on Android or iOS
      //  await SystemChrome.setPreferredOrientations(
      //   [DeviceOrientation.portraitUp],
      // );
      // } else {
      // Running in an unsupported environment
      // You can handle the unsupported environment logic here
    }

    return this;
  }
}

initialservcis() async {
  await Get.putAsync(() => Myservcis().init());
}
