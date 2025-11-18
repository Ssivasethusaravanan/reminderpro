import 'package:flow/common/widgets/mobile_layout.dart' show MobileLayout;
import 'package:flow/common/widgets/tab_layout.dart' show TabletLayout;
import 'package:flow/common/widgets/web_layout.dart' show WebLayout;
import 'package:flow/features/reminder/presentation/pages/reminder_list_web_page.dart'
    show RemindersListWebPage;
import 'package:flow/features/reminder/presentation/pages/reminders_list_mobile_page.dart'
    show RemindersListMobilePage;
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_utils.dart';

class RemindersListPage extends StatelessWidget {
  const RemindersListPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isDesktop(context)) {
      return const WebLayout(
        selectedIndex: 1,
        child: RemindersListWebPage(),
      );
    } else if (ResponsiveUtils.isTablet(context)) {
      return const TabletLayout(
        selectedIndex: 1,
        child: RemindersListMobilePage(),
      );
    } else {
      return const MobileLayout(
        selectedIndex: 1,
        child: RemindersListMobilePage(),
      );
    }
  }
}
