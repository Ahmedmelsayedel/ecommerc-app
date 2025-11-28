

import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:souq_elbalad/class/middelware.dart';

import 'package:souq_elbalad/class/pagename.dart';

import 'package:souq_elbalad/view/auth/forgetpassword/checkemail.dart';
import 'package:souq_elbalad/view/auth/forgetpassword/restpassword.dart';
import 'package:souq_elbalad/view/auth/forgetpassword/verifyforgerpassword.dart';
import 'package:souq_elbalad/view/auth/login.dart';
import 'package:souq_elbalad/view/auth/signin.dart';
import 'package:souq_elbalad/view/auth/verifycodesignin.dart';
import 'package:souq_elbalad/view/homepage/creatstroe.dart';
import 'package:souq_elbalad/view/homepage/home.dart';
import 'package:souq_elbalad/view/homepage/languageview.dart';
import 'package:souq_elbalad/view/store/addDiscount.dart';

import 'package:souq_elbalad/view/store/addproducation.dart';
import 'package:souq_elbalad/view/store/changnumberpay.dart';
import 'package:souq_elbalad/view/store/chatpage.dart';
import 'package:souq_elbalad/view/store/excommession.dart';
import 'package:souq_elbalad/view/store/setting.dart';
import 'package:souq_elbalad/view/store/showstore.dart';
import 'package:souq_elbalad/view/store/updateproducations.dart';
import 'package:souq_elbalad/view/store/updatestore.dart';
import 'package:souq_elbalad/view/store/viewproducation.dart';
import 'package:souq_elbalad/view/user/adduseclotes.dart';
import 'package:souq_elbalad/view/user/archievebuyer.dart';
import 'package:souq_elbalad/view/user/archieveseller.dart';
import 'package:souq_elbalad/view/user/billbuyer.dart';
import 'package:souq_elbalad/view/user/billseller.dart';
import 'package:souq_elbalad/view/user/clothesuser.dart';

import 'package:souq_elbalad/view/user/detailsuser.dart';
import 'package:souq_elbalad/view/user/favourite.dart';
import 'package:souq_elbalad/view/user/firstpage.dart';
import 'package:souq_elbalad/view/user/homescreen.dart';
import 'package:souq_elbalad/view/user/mainpage.dart';
import 'package:souq_elbalad/view/user/offerview.dart';
import 'package:souq_elbalad/view/user/personusedcolth.dart';
import 'package:souq_elbalad/view/user/producationview.dart';
import 'package:souq_elbalad/view/user/productiondetails.dart';
import 'package:souq_elbalad/view/user/profile.dart';
import 'package:souq_elbalad/view/user/storefollow.dart';
import 'package:souq_elbalad/view/user/viewstore.dart';

List<GetPage<dynamic>>? routes = [
  
//  GetPage(name: "/", page: ()=>const Onbording(),middlewares: [Middelware()]),
GetPage(name: "/", page:()=>const MainPage(),middlewares: [Middelware()]),
  GetPage(
    name: Pagename.login,
    page: () => const Login()
  ),
  GetPage(name: Pagename.signin, page: () => const Signin()),
  GetPage(
      name: Pagename.verifycodesignin, page: () => const Verifycodesignin()),
  GetPage(name: Pagename.checkemail, page: () => const Checkemail()),
  GetPage(name: Pagename.verifycoderforgetpassword, page:()=>const Verifyforgerpassword()),
  GetPage(name: Pagename.restpassword,page: ()=>const Restpassword()),
  GetPage(name: Pagename.home,page: ()=>const Home()),
  GetPage(name: Pagename.creatstroe,page: ()=>const Creatstroe()),
  GetPage(name: Pagename.showstore, page: ()=>const Showstore()),
  GetPage(name: Pagename.viewproducation, page: ()=>const ViewProducation()),
  GetPage(name: Pagename.addproducation, page: ()=>const AddProducation()),
  GetPage(name: Pagename.updateproducation, page: ()=>const UpdateProducations()),
  GetPage(name: Pagename.updatestore, page:()=>const Updatestore()),
  GetPage(name: Pagename.viewstore, page: ()=>const Viewstore()),
  GetPage(name: "/production/:id", page: ()=>const Producationview()),
  GetPage(name: Pagename.productiondetails, page: ()=>const Productiondetails()),
  GetPage(name: Pagename.detailsuser, page: ()=>const DetailsUser()),
  GetPage(name: Pagename.billbuyer,page: () => const Billbuyer(),),
  GetPage(name: Pagename.billseller,page: () => const BillSeller(),),
  GetPage(name: Pagename.language, page: ()=>const Languageview()),
  GetPage(name: Pagename.archieveseller, page: ()=>const Archieveseller()),
  GetPage(name: Pagename.archievebuyer, page: ()=>const Archievebuyer()),
  GetPage(name: Pagename.favourite, page: ()=>const Favourite()),
  GetPage(name: Pagename.profile, page: ()=>const Profile()),
  GetPage(name: Pagename.setting, page: ()=>const Setting()),
  GetPage(name: Pagename.offer, page: ()=>const Offerview()),
 
  GetPage(name: Pagename.homescreen, page: ()=>const Homescreen()),
  GetPage(name: Pagename.storefollow, page: ()=>const Storefollow()),
  GetPage(name: Pagename.addDiscount, page: ()=>const AddDiscount()),
  GetPage(name: Pagename.chatpage, page: ()=>const Chatpage()),
  GetPage(name: Pagename.changeNumberPay, page:()=>const ChangNumberPay()),
  GetPage(name: Pagename.excommession, page: ()=>const ExCommession()),
  GetPage(name: Pagename.firstpage, page: ()=> Firstpage()),
  GetPage(name: Pagename.colthesuse, page: ()=> Clothesuse()),
  GetPage(name: Pagename.addusedclothes, page: ()=> Adduseclotes()),
  GetPage(name: Pagename.personusedcloth,page: () => PersonUsedColth(),)
  
  

  
];
