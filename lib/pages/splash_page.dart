import 'dart:async';

import 'package:flutter/material.dart';

import 'first_onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const FirstOnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E6),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/cn_logo.png',
                      width: 128,
                      height: 128,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "CollabNepal",
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF142D2B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Connecting Brands with Local Creators.",
                      style: TextStyle(fontSize: 16, color: Color(0xFF526B68)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Text(
                "Made for local connections in Nepal",
                style: TextStyle(fontSize: 15, color: Color(0xFF526B68)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
