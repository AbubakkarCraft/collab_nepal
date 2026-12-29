import 'package:flutter/material.dart';

class DashboardBottomNavigation extends StatelessWidget {
  const DashboardBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  static const Color darkGreen = Color(0xFF142D2B);
  static const Color gold = Color(0xFFD6A85F);
  static const Color cream = Color(0xFFF5F0E6);
  static const Color sage = Color(0xFFA9B8A7);

  static const List<DashboardNavItem> _destinations = [
    DashboardNavItem(label: 'Home', icon: Icons.home),
    DashboardNavItem(label: 'Discover', icon: Icons.search),
    DashboardNavItem(label: 'Work', icon: Icons.work_outline),
    DashboardNavItem(label: 'Messages', icon: Icons.chat_bubble_outline),
    DashboardNavItem(label: 'Profile', icon: Icons.person_outline),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: cream,
          border: Border(top: BorderSide(color: sage, width: 0.7)),
        ),
        child: Row(
          children: List.generate(_destinations.length, (index) {
            final destination = _destinations[index];
            final isSelected = index == selectedIndex;

            return Expanded(
              child: InkWell(
                onTap: () => onItemSelected(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        destination.icon,
                        color: isSelected ? gold : sage,
                        size: 23,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        destination.label,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isSelected ? darkGreen : sage,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class DashboardNavItem {
  const DashboardNavItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
