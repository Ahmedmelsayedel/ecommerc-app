

import 'package:souq_elbalad/class/linkip.dart';
import 'package:souq_elbalad/funcation/curd.dart';

class Signindata {
  Curd curd;

  Signindata(
    this.curd,
  );
  senddata(String username, String email, String password, String phone,
      String sort) async {
    var response = await curd.postdata(Linkip.signin, {
      "username": username,
      "email": email,
      "password": password,
      "phone": phone,
      "sort": sort.toString()
    });
    return response.fold((l) => l, (r) => r);
  }
}

class Verifyauthdata {
  Curd curd;
  Verifyauthdata(this.curd);
  code(String email, String code) async {
    var response =
        await curd.postdata(Linkip.verifyauth, {"email": email, "code": code});
    return response.fold((l) => l, (r) => r);
  }
}

class Checkemaildata {
  Curd curd;
  Checkemaildata(this.curd);
  check(String email) async {
    var response = await curd.postdata(Linkip.checkemail, {"email": email});
    return response.fold((l) => l, (r) => r);
  }
}

class Verifyforgetdata {
  Curd curd;
  Verifyforgetdata(this.curd);
  code(String email, String code) async {
    var response = await curd
        .postdata(Linkip.verifyforget, {"email": email, "code": code});
    return response.fold((l) => l, (r) => r);
  }
}

class Resetpassworddata {
  Curd curd;
  Resetpassworddata(this.curd);
  reset(String email, String password) async {
    var response = await curd
        .postdata(Linkip.resetpassword, {"email": email, "password": password});
    return response.fold((l) => l, (r) => r);
  }
}

class Logindata {
  Curd curd;
  Logindata(this.curd);
  getdata(String email, String password) async {
    var response = await curd
        .postdata(Linkip.login, {"email": email, "password": password});
    return response.fold((l) => l, (r) => r);
  }
}

class Returnsendcodedata {
  Curd curd;
  Returnsendcodedata(this.curd);
  send(String email) async {
    var response = await curd.postdata(Linkip.resendcode, {"email": email});
    return response.fold((l) => l, (r) => r);
  }
}

class Googlelogindata {
  Curd curd;
  Googlelogindata(this.curd);
  get(String email) async {
    var response = await curd.postdata(Linkip.googlelogin, {
      "email":email
    });
       return response.fold((l) => l, (r) => r);

  }
}
