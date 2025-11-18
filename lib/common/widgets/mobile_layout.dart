import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/route_names.dart';

class MobileLayout extends StatefulWidget {
  final Widget child;
  final int selectedIndex;

  const MobileLayout({
    super.key,
    required this.child,
    this.selectedIndex = 0,
  });

  @override
  State<MobileLayout> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends State<MobileLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_rounded, 'Home'),
                _buildNavItem(1, Icons.notifications_rounded, 'Reminders'),
                _buildNavItem(2, Icons.bar_chart_rounded, 'Stats'),
                _buildNavItem(3, Icons.person_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton:
          widget.selectedIndex == 0 || widget.selectedIndex == 1
              ? FloatingActionButton.extended(
                  onPressed: () {
                    context.go(RouteNames.createReminderWithType(null));
                  },
                  backgroundColor: AppColors.primary,
                  icon: const Icon(Icons.add_rounded, size: 24),
                  label: const Text('New'),
                )
              : null,
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = widget.selectedIndex == index;

    return GestureDetector(
      onTap: () {
        switch (index) {
          case 0:
            context.go(RouteNames.home);
            break;
          case 1:
            context.go(RouteNames.remindersList);
            break;
          case 2:
            context.go(RouteNames.statistics);
            break;
          case 3:
            context.go(RouteNames.profile);
            break;
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
              size: 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
