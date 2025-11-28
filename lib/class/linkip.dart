class Linkip {
  //=======================auth========================//
  static const String server = "https://ahmedmohamed.io/Souq Elbalad";
  static const String signin = "$server/auth/signin.php";
  static const String resetpassword = "$server/auth/resetpassword.php";
  static const String verifyauth = "$server/auth/verifyauth.php";
  static const String verifyforget = "$server/auth/verifyforget.php";
  static const String login = "$server/auth/login.php";
  static const String googlelogin = "$server/auth/googlelogin.php";
  static const String resendcode = "$server/auth/approvelogin.php";
  static const String checkemail = "$server/auth/checkemail.php";
  //=======================home========================//
  static const String country = "$server/country/country.php";
  static const String province = "$server/country/province.php";
  static const String city = "$server/country/city.php";
  static const String product = "$server/product/type.php";
  static const String inserstore = "$server/store/insert.php";
  static const String commession = "$server/store/commession.php";
  static const String test = "$server/store/test.php";
  static const String logo = "$server/store/logo.php";
  static const String selectstore = "$server/store/select.php";
  static const String deletestore = "$server/store/delete.php";
  static const String updatestore = "$server/store/update.php";
  static const String addproducations = "$server/productaions/add.php";
  static const String updatecount = "$server/productaions/updatecount.php";
  static const String selectproducations = "$server/productaions/select.php";
  static const String updateproducations = "$server/productaions/update.php";
  static const String deleteproducations = "$server/productaions/delete.php";
  static const String addDiscount = "$server/productaions/addDiscount.php";
  //===============================image=========================//
  static const String storenologo = "$server/upload/image";
  static const String storelogo = "$server/upload/image/store";
  static const String imageproducations = "$server/upload/producation";
  static const String imageuesdcloth = "$server/upload/usedclothe";
  //===============================user=========================//
  static const String selectuser = "$server/user/store/select.php";
  static const String changeNumberPay = "$server/user/changenumberpay.php";
  static const String getcommssion = "$server/user/getcommssion.php";
  static const String payongoing = "$server/user/payongoing.php";
  static const String cancelorder = "$server/user/cancelorder.php";
  static const String selectstorecatagries =
      "$server/user/selectstorecatagries.php";
  static const String selectstorerate = "$server/user/selectstorerate.php";

  static const String addorderuser = "$server/user/order/insert.php";
  static const String price = "$server/user/order/getprice.php";

  static const String billseller = "$server/user/seller/bill.php";
  static const String archieveseller = "$server/user/seller/archieve.php";
  static const String statusarchieve = "$server/user/seller/statusarchieve.php";
  static const String rate = "$server/user/rate.php";
  static const String addfav = "$server/user/addfav.php";
  static const String deletefav = "$server/user/deletefav.php";
  static const String selectfav = "$server/user/selectfav.php";
  static const String billbuyer = "$server/user/buyer/bill.php";
  static const String archievebuyer = "$server/user/buyer/archieve.php";
  static const String statusupdate = "$server/user/seller/statusdone.php";
  static const String deleteorder = "$server/user/buyer/deleteorder.php";
  static const String search = "$server/user/search.php";
  static const String toppay = "$server/user/toppay.php";
  static const String storemodel = "$server/user/storemodel.php";
  static const String userproduction = "$server/user/production.php";
  static const String offer = "$server/user/store/offer.php";

  //===============================token=========================//
  static const String token = "$server/user/token.php";
  static const String selecttoken = "$server/user/selecttoken.php";
  //================================follow======================//
  static const String getfollow = "$server/user/buyer/selectfollow.php";
  static const String insertfollow = "$server/user/buyer/insertfollow.php";
  static const String deletefollow = "$server/user/buyer/deletefollow.php";
  static const String updatefollow = "$server/user/buyer/updatefollow.php";
  static const String storefollow = "$server/user/store/storefollow.php";
  //=================================chat=======================//
  static const String selectmessage = "$server/admin/selelctmessage.php";
  static const String sendmessage = "$server/user/chat/sendmessage.php";
  static const String inserchat = "$server/user/chat/insertchat.php";
  //================================usedclothe======================//
  static const String addusedclothes = "$server/usedclothed/add.php";
  static const String selectusedclothes = "$server/usedclothed/select.php";
  static const String personusedclothe = "$server/usedclothed/personselect.php";
  static const String deletepersonusedclothe = "$server/usedclothed/delete.php";

}
