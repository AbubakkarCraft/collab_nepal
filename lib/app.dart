import 'package:collab_nepal/pages/creator_signup_page.dart';
import 'package:flutter/material.dart';

import 'pages/first_onboarding_page.dart';
import 'pages/brand_login_page.dart';
import 'pages/brand_signup_page.dart';
import 'pages/creator_login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BrandLoginPage(),
    );
  }
}
