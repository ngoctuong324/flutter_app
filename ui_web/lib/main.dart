import 'package:flutter/material.dart';
import 'package:ui_web/pages/changecolor_page.dart';
import 'package:ui_web/pages/classroom_page.dart';
import 'package:ui_web/pages/countnumbers_page.dart';
import 'package:ui_web/pages/my_home_page.dart';
import 'package:ui_web/pages/feedback_page.dart';
import 'package:ui_web/pages/news_detail_page.dart';
import 'package:ui_web/pages/news_list_page.dart';
import 'package:ui_web/pages/places_page.dart';
import 'package:ui_web/pages/product_page.dart';
import 'package:ui_web/pages/register_page.dart';
import 'package:ui_web/pages/travel_page.dart';
import 'package:ui_web/pages/user_login_page.dart';
import 'pages/home_page.dart';
import 'pages/bmi_page.dart';
import 'pages/login_page.dart';
import 'pages/countdown_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Drawer + Named Routes",
      initialRoute: "/home",
      routes: {
        "/home": (context) => const HomePage(),
        "/bai1": (context) => const MyBmi(),
        "/bai2": (context) => const MyLogin(),
        "/bai3": (context) => const MyCount(),
        "/bai4": (context) => const CountdownApp(),
        "/bai5": (context) => const MyHomePage(),
        "/bai6": (context) => const MyPlaces(),
        "/bai7": (context) => const MyClassroom(),
        "/bai8": (context) => const MyTravel(),
        "/bai9": (context) => const MyFeedback(),
        "/bai10": (context) => const MyRegister(),
        "/bai11": (context) => const MyChangeColor(),
        "/bai12": (context) => const MyProduct(),
        "/bai13": (context) => const NewsListPage(),
        "/newsDetail": (context) => const NewsDetailPage(),
        "/bai14": (context) => const UserLoginPage(),
      },
    );
  }
}
