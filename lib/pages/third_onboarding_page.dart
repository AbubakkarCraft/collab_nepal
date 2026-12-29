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

  static const Color darkGreen = Color(0xFF142D2B);
  static const Color gold = Color(0xFFD6A85F);
  static const Color cream = Color(0xFFF5F0E6);
  static const Color mutedTeal = Color(0xFF526B68);
  static const Color sage = Color(0xFFC9D0C2);

  @override
  Widget build(BuildContext context) {
    final imageSize = MediaQuery.sizeOf(context).width < 380 ? 78.0 : 100.0;

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 20),
                        const Text(
                          'How will you\nuse CollabNepal?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: darkGreen,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Choose your role to get started.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            color: mutedTeal,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildRoleCard(
                          role: 'Brand',
                          imagePath: 'assets/images/brand_image.png',
                          description:
                              'I represent a small business. Post campaigns and find local creators.',
                          imageSize: imageSize,
                        ),
                        const SizedBox(height: 14),
                        _buildRoleCard(
                          role: 'Creator',
                          imagePath: 'assets/images/creator_image.png',
                          description:
                              'I create social media content. Discover campaigns and work with brands.',
                          imageSize: imageSize,
                        ),
                        const Spacer(),
                        const SizedBox(height: 22),
                        _buildPageIndicators(),
                        const SizedBox(height: 20),
                        _buildNavigationButtons(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Image.asset('assets/images/cn_logo.png', width: 34, height: 34),
        const SizedBox(width: 10),
        const Text(
          'CollabNepal',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: darkGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildRoleCard({
    required String role,
    required String imagePath,
    required String description,
    required double imageSize,
  }) {
    final isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBFC),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
            color: isSelected ? darkGreen : sage,
            width: isSelected ? 2.5 : 1.5,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: imageSize,
              height: imageSize,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Continue as a $role',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: darkGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        isSelected
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: isSelected ? gold : sage,
                        size: 28,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      height: 1.4,
                      color: mutedTeal,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircleAvatar(radius: 4.5, backgroundColor: sage),
        const SizedBox(width: 8),
        const CircleAvatar(radius: 4.5, backgroundColor: sage),
        const SizedBox(width: 8),
        Container(
          width: 28,
          height: 9,
          decoration: BoxDecoration(
            color: gold,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 58,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: darkGreen,
                side: const BorderSide(color: darkGreen, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Back',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SizedBox(
            height: 58,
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
                backgroundColor: darkGreen,
                foregroundColor: cream,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Get Started',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
