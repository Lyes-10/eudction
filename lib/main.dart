import 'package:eduction/Auth/pages/congration.dart';
import 'package:eduction/Auth/pages/forgetpassword.dart';
import 'package:eduction/Auth/pages/login.dart';
import 'package:eduction/Auth/pages/newpssword.dart';
import 'package:eduction/Auth/pages/otppage.dart';
import 'package:eduction/Auth/pages/register.dart';
import 'package:eduction/Auth/pages/usercategories.dart';
import 'package:eduction/Home/pages/bottonNav.dart';
import 'package:eduction/Home/pages/contant.dart';
import 'package:eduction/Home/pages/home.dart';
import 'package:eduction/started/pages/start.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Educational App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Home(),
    );
  }
}
