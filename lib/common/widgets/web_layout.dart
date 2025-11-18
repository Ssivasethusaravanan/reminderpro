import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/route_names.dart';

class WebLayout extends StatefulWidget {
  final Widget child;
  final int selectedIndex;

  const WebLayout({
    super.key,
    required this.child,
    this.selectedIndex = 0,
  });

  @override
  State<WebLayout> createState() => _WebLayoutState();
}

class _WebLayoutState extends State<WebLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Navigation Rail (Left Sidebar)
          NavigationRail(
            selectedIndex: widget.selectedIndex,
            onDestinationSelected: (index) {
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
            backgroundColor: AppColors.surface,
            indicatorColor: AppColors.primary.withOpacity(0.2),
            selectedIconTheme: const IconThemeData(
              color: AppColors.primary,
              size: 28,
            ),
            unselectedIconTheme: IconThemeData(
              color: AppColors.textTertiary,
              size: 24,
            ),
            selectedLabelTextStyle: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            unselectedLabelTextStyle: TextStyle(
              color: AppColors.textTertiary,
              fontWeight: FontWeight.normal,
              fontSize: 12,
            ),
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: AppColors.primaryGradient,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.notifications_active_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'RemindMe',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.settings_rounded),
                        tooltip: 'Settings',
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(height: 8),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.help_outline_rounded),
                        tooltip: 'Help',
                        color: AppColors.textTertiary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.notifications_outlined),
                selectedIcon: Icon(Icons.notifications_rounded),
                label: Text('Reminders'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart_rounded),
                label: Text('Statistics'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: Text('Profile'),
              ),
            ],
          ),

          // Vertical Divider
          const VerticalDivider(thickness: 1, width: 1),

          // Main Content Area (Centered with max width)
          Expanded(
            child: Container(
              color: AppColors.background,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1400),
                  child: widget.child,
                ),
              ),
            ),
          ),
        ],
      ),

      // Floating Action Button for Web
      floatingActionButton:
          widget.selectedIndex == 0 || widget.selectedIndex == 1
              ? FloatingActionButton.extended(
                  onPressed: () {
                    context.go(RouteNames.createReminderWithType(null));
                  },
                  backgroundColor: AppColors.primary,
                  icon: const Icon(Icons.add_rounded, size: 24),
                  label: const Text('New Reminder'),
                )
              : null,
    );
  }
}
