import 'package:flutter/material.dart';

class CreatorDashboardPage extends StatelessWidget {
  const CreatorDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E6),
      appBar: AppBar(
        title: const Text('Creator Dashboard'),
        backgroundColor: const Color(0xFF142D2B),
        foregroundColor: const Color(0xFFF5F0E6),
      ),
      body: const Center(
        child: Text(
          'Welcome to Creator Dashboard!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF142D2B),
          ),
        ),
      ),
    );
  }
}
