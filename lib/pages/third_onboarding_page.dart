import 'package:flutter/material.dart';

import 'brand_login_page.dart';
import 'creator_login_page.dart';

class ThirdOnboardingPage extends StatefulWidget {
  const ThirdOnboardingPage({super.key});

  @override
  State<ThirdOnboardingPage> createState() => _ThirdOnboardingPageState();
}

class _ThirdOnboardingPageState extends State<ThirdOnboardingPage> {
  String selectedRole = 'Brand';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  Image.asset(
                    'assets/images/cn_logo.png',
                    width: 60,
                    height: 60,
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    'CollabNepal',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF142D2B),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Heading
              const Text(
                'How will you\nuse CollabNepal?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF142D2B),
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Choose your role to get started.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Color(0xFF526B68)),
              ),

              const SizedBox(height: 35),

              // Role Cards
              Expanded(
                child: Column(
                  children: [
                    // Brand Card
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedRole = 'Brand';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFBFC),
                            borderRadius: BorderRadius.circular(35),
                            border: Border.all(
                              color: selectedRole == 'Brand'
                                  ? const Color(0xFF142D2B)
                                  : Colors.grey.shade400,
                              width: selectedRole == 'Brand' ? 3 : 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/images/brand_image.png',
                                width: 110,
                                height: 110,
                                fit: BoxFit.contain,
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Expanded(
                                          child: Text(
                                            'Continue as a Brand',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF142D2B),
                                            ),
                                          ),
                                        ),

                                        Icon(
                                          selectedRole == 'Brand'
                                              ? Icons.check_circle
                                              : Icons.radio_button_unchecked,
                                          color: selectedRole == 'Brand'
                                              ? const Color(0xFFD6A85F)
                                              : Colors.grey,
                                          size: 32,
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 8),

                                    const Text(
                                      'I represent a small business. Post campaigns and find local creators.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        height: 1.4,
                                        color: Color(0xFF526B68),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Creator Card
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedRole = 'Creator';
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFBFC),
                            borderRadius: BorderRadius.circular(35),
                            border: Border.all(
                              color: selectedRole == 'Creator'
                                  ? const Color(0xFF142D2B)
                                  : Colors.grey.shade400,
                              width: selectedRole == 'Creator' ? 3 : 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/images/creator_image.png',
                                width: 110,
                                height: 110,
                                fit: BoxFit.contain,
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Expanded(
                                          child: Text(
                                            'Continue as a Creator',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF142D2B),
                                            ),
                                          ),
                                        ),

                                        Icon(
                                          selectedRole == 'Creator'
                                              ? Icons.check_circle
                                              : Icons.radio_button_unchecked,
                                          color: selectedRole == 'Creator'
                                              ? const Color(0xFFD6A85F)
                                              : Colors.grey,
                                          size: 32,
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 8),

                                    const Text(
                                      'I create social media content. Discover campaigns and work with brands.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        height: 1.4,
                                        color: Color(0xFF526B68),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Page Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: Color(0xFFA9B8A7),
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: Color(0xFFA9B8A7),
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Container(
                    width: 48,
                    height: 14,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6A85F),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // Navigation Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF142D2B),
                        side: const BorderSide(
                          color: Color(0xFF142D2B),
                          width: 2,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                      ),
                      child: const Text('Back', style: TextStyle(fontSize: 20)),
                    ),
                  ),

                  const SizedBox(width: 25),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (selectedRole == 'Brand') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BrandLoginPage(),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CreatorLoginPage(),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF142D2B),
                        foregroundColor: const Color(0xFFF5F0E6),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                      ),
                      child: const Text(
                        'Get Started',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
