import 'package:flutter/material.dart';

import 'second_onboarding_page.dart';
import 'third_onboarding_page.dart';

class FirstOnboardingPage extends StatelessWidget {
  const FirstOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F0E6),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  Image.asset(
                    'assets/images/cn_logo.png',
                    width: 34,
                    height: 34,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "CollabNepal",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF142D2B),
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ThirdOnboardingPage(),
                        ),
                      );
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        color: Color(0xFF526B68),
                      ),
                    ),
                  ),
                ],
              ),

              // Main content
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final illustrationHeight = (constraints.maxHeight * 0.43)
                        .clamp(145.0, 320.0)
                        .toDouble();

                    return Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Illustration
                            Container(
                              width: double.infinity,
                              height: illustrationHeight,
                              decoration: BoxDecoration(
                                color: Color(0xFFF1EBD9),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(12),
                                child: Image.asset(
                                  'assets/images/onboarding_creators.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            SizedBox(height: 28),

                            // Heading
                            Text(
                              "Find the Right\nLocal Creators",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF142D2B),
                              ),
                            ),

                            SizedBox(height: 14),

                            // Description
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                "Discover talented creators across Nepal who match your brand and marketing goals.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  color: Color(0xFF526B68),
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 28,
                    height: 9,
                    decoration: BoxDecoration(
                      color: Color(0xFFD6A85F),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  SizedBox(width: 8),
                  CircleAvatar(radius: 4.5, backgroundColor: Color(0xFFC9D0C2)),
                  SizedBox(width: 8),
                  CircleAvatar(radius: 4.5, backgroundColor: Color(0xFFC9D0C2)),
                ],
              ),

              SizedBox(height: 28),

              // Next button
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF142D2B),
                    foregroundColor: Color(0xFFF5F0E6),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SecondOnboardingPage(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Next",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
