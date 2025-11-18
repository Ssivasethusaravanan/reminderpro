import 'package:flow/common/widgets/mobile_layout.dart' show MobileLayout;
import 'package:flow/common/widgets/tab_layout.dart' show TabletLayout;
import 'package:flow/common/widgets/web_layout.dart' show WebLayout;
import 'package:flow/features/home/presentation/pages/home_web_page.dart'
    show HomeWebPage;
import 'package:flow/features/home/presentation/pages/home_mobile_page.dart'
    show HomeMobilePage;
import 'package:flow/features/reminder/presentation/bloc/reminder_bloc.dart'
    show ReminderBloc;
import 'package:flow/features/reminder/presentation/bloc/reminder_event.dart'
    show WatchRemindersStarted;
import 'package:flow/core/di/injection_container.dart' show sl;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive_utils.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<ReminderBloc>()..add(const WatchRemindersStarted()),
      child: Builder(
        builder: (context) {
          // Determine which layout to use
          if (ResponsiveUtils.isDesktop(context)) {
            return const WebLayout(
              selectedIndex: 0,
              child: HomeWebPage(),
            );
          } else if (ResponsiveUtils.isTablet(context)) {
            return const TabletLayout(
              selectedIndex: 0,
              child: HomeMobilePage(),
            );
          } else {
            return const MobileLayout(
              selectedIndex: 0,
              child: HomeMobilePage(),
            );
          }
        },
      ),
    );
  }
}
