import 'package:collab_nepal/widgets/dashboard_bottom_navigation.dart';
import 'package:flutter/material.dart';

class BrandDashboardPage extends StatefulWidget {
  const BrandDashboardPage({super.key});

  @override
  State<BrandDashboardPage> createState() => _BrandDashboardPageState();
}

class _BrandDashboardPageState extends State<BrandDashboardPage> {
  int selectedIndex = 0;

  static const Color darkGreen = Color(0xFF142D2B);
  static const Color gold = Color(0xFFD6A85F);
  static const Color cream = Color(0xFFF5F0E6);
  static const Color sage = Color(0xFFA9B8A7);

  static const List<String> destinations = [
    'Home',
    'Discover',
    'Work',
    'Messages',
    'Profile',
  ];

  void _showComingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Coming soon', style: TextStyle(fontFamily: 'Poppins')),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: selectedIndex == 0
          ? _buildHomeDashboard()
          : Center(
              child: Text(
                '${destinations[selectedIndex]} coming soon',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  color: darkGreen,
                ),
              ),
            ),
      bottomNavigationBar: DashboardBottomNavigation(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildHomeDashboard() {
    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final contentWidth = constraints.maxWidth > 720
              ? 680.0
              : constraints.maxWidth;

          return SingleChildScrollView(
            child: Center(
              child: SizedBox(
                width: contentWidth,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 30),
                      const Text(
                        'Namaste, Himalayan Coffee House!',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 23,
                          height: 1.25,
                          fontWeight: FontWeight.w700,
                          color: darkGreen,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Find the right creator for your next campaign.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          height: 1.5,
                          color: Color(0xFF526B68),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildStatistics(constraints.maxWidth),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: _showComingSoon,
                          icon: const Icon(Icons.add, size: 22),
                          label: const Text(
                            'Create a Campaign',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGreen,
                            foregroundColor: cream,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Latest Campaign',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                          color: darkGreen,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildLatestCampaign(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Image.asset('assets/images/cn_logo.png', width: 42, height: 42),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'CollabNepal',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: darkGreen,
            ),
          ),
        ),
        IconButton(
          onPressed: _showComingSoon,
          tooltip: 'Notifications',
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.notifications_none, color: darkGreen),
        ),
        const SizedBox(width: 4),
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: sage.withValues(alpha: 0.35),
            shape: BoxShape.circle,
            border: Border.all(color: gold),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: ClipOval(
              child: Image.network(
                'https://static.vecteezy.com/system/resources/previews/071/295/550/non_2x/your-brand-coffee-logo-design-illustration-free-vector.jpg',
                width: 34,
                height: 34,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: sage.withValues(alpha: 0.35),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.person_outline,
                      color: darkGreen,
                      size: 22,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatistics(double availableWidth) {
    final statCards = [
      _buildStatCard(
        count: '2',
        label: 'Active Campaigns',
        icon: Icons.campaign_outlined,
      ),
      _buildStatCard(
        count: '8',
        label: 'New Applications',
        icon: Icons.group_outlined,
      ),
    ];

    if (availableWidth < 340) {
      return Column(
        children: [
          statCards[0],
          const SizedBox(height: 12),
          statCards[1],
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: statCards[0]),
        const SizedBox(width: 12),
        Expanded(child: statCards[1]),
      ],
    );
  }

  Widget _buildStatCard({
    required String count,
    required String label,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 132),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: sage.withValues(alpha: 0.55)),
        boxShadow: [
          BoxShadow(
            color: darkGreen.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: gold.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: darkGreen, size: 20),
              ),
              const Spacer(),
              Container(
                width: 24,
                height: 4,
                decoration: BoxDecoration(
                  color: gold,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            count,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 25,
              height: 1.1,
              fontWeight: FontWeight.w700,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              color: Color(0xFF526B68),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLatestCampaign() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: sage.withValues(alpha: 0.55)),
        boxShadow: [
          BoxShadow(
            color: darkGreen.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  'https://img.magnific.com/free-psd/coffee-time-social-media-post-template_505751-7871.jpg?semt=ais_hybrid&w=740&q=80',
                  width: 85,
                  height: 85,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 85,
                      height: 85,
                      color: cream,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.local_cafe_outlined,
                        color: sage,
                        size: 32,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Promote Our New Coffee Collection',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                        color: darkGreen,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: sage.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Open',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: darkGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _campaignDetail(Icons.account_balance_wallet_outlined, 'NPR 5,000'),
          const SizedBox(height: 11),
          _campaignDetail(Icons.location_on_outlined, 'Kathmandu'),
          const SizedBox(height: 11),
          _campaignDetail(Icons.people_outline, '8 Applicants'),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              onPressed: _showComingSoon,
              style: OutlinedButton.styleFrom(
                foregroundColor: darkGreen,
                side: const BorderSide(color: darkGreen, width: 1.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'View Campaign',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _campaignDetail(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: sage),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              color: Color(0xFF526B68),
            ),
          ),
        ),
      ],
    );
  }
}
