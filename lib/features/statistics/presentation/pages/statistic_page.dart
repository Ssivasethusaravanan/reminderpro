import 'package:flow/common/widgets/mobile_layout.dart' show MobileLayout;
import 'package:flow/common/widgets/tab_layout.dart' show TabletLayout;
import 'package:flow/common/widgets/web_layout.dart' show WebLayout;
import 'package:flow/features/statistics/presentation/pages/statistic_web_page.dart'
    show StatisticsWebPage;
import 'package:flow/features/statistics/presentation/pages/statistica_mobile_page.dart'
    show StatisticsMobilePage;
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_utils.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isDesktop(context)) {
      return const WebLayout(
        selectedIndex: 2,
        child: StatisticsWebPage(),
      );
    } else if (ResponsiveUtils.isTablet(context)) {
      return const TabletLayout(
        selectedIndex: 2,
        child: StatisticsMobilePage(),
      );
    } else {
      return const MobileLayout(
        selectedIndex: 2,
        child: StatisticsMobilePage(),
      );
    }
  }
}
