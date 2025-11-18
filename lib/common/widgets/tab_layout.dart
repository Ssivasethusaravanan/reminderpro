import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../routes/route_names.dart';

class TabletLayout extends StatefulWidget {
  final Widget child;
  final int selectedIndex;

  const TabletLayout({
    super.key,
    required this.child,
    this.selectedIndex = 0,
  });

  @override
  State<TabletLayout> createState() => _TabletLayoutState();
}

class _TabletLayoutState extends State<TabletLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Compact Navigation Rail for Tablet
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
            labelType: NavigationRailLabelType.selected,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: AppColors.primaryGradient,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: Colors.white,
                  size: 24,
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
                label: Text('Stats'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: Text('Profile'),
              ),
            ],
          ),

          const VerticalDivider(thickness: 1, width: 1),

          // Content Area
          Expanded(
            child: Container(
              color: AppColors.background,
              child: widget.child,
            ),
          ),
        ],
      ),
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
