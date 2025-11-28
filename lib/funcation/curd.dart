import 'dart:convert';
import 'dart:io';

import 'package:either_dart/either.dart';
import 'package:file_picker/file_picker.dart';

import 'package:http/http.dart' as http;

import 'package:souq_elbalad/funcation/statesrequest.dart';

class Curd {
  Future<Either<Statesrequest, Map>> postdata(String linkip, Map data) async {
    //   if (await checkinternet()) {
    var response = await http.post(Uri.parse(linkip), body: data);
    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response.body);
      Map responsebody = jsonDecode(response.body);

      return Right(responsebody);
    } else {
      print("////////////////////////${response.statusCode}");
      return const Left(Statesrequest.failur);
    }
//   } else {
    //  print("////////////////////////2");
    //  return const Left(Statesrequest.serveroffline);
    // }
  }

  Future<Either<Statesrequest, Map>> addRequestWithImageOne(
      url, data, PlatformFile? image,
      [String? namerequest]) async {
    namerequest ??= "files";

    var uri = Uri.parse(url);
    var request = http.MultipartRequest("POST", uri);
    // request.headers.addAll(_myheaders);

    if (image != null) {
    //  var length = image.bytes!.length;

      // <--- CORRECTED HERE
      var multipartFile = http.MultipartFile.fromBytes(
        namerequest,
        image.bytes!,
        filename: 'image.jpg', // You can specify a filename here
      );
      request.files.add(multipartFile); // You can specify a filename here
    }

    // add Data to request
    data.forEach((key, value) {
      request.fields[key] = value;
    });
    // add Data to request
    // Send Request
    var myrequest = await request.send();
    // For get Response Body
    var response = await http.Response.fromStream(myrequest);
    if (response.statusCode == 200 || response.statusCode == 201) {
      print("==========================================${response.body}");
      Map responsebody = jsonDecode(response.body);

      return Right(responsebody);
    } else {
      return const Left(Statesrequest.serveroffline);
    }
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
