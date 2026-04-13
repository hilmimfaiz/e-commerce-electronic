import 'package:flutter/material.dart';
import 'package:shop_hilmi/homepage.dart';
import 'package:shop_hilmi/onboarding.dart';
import 'package:shop_hilmi/splashscreen.dart';

const String baseUrl = "https://backend-mobile.riperhilmi.store"; 
String? globalUserId;
String? globalUserName;
String? globalUserEmail;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
);
}
}
