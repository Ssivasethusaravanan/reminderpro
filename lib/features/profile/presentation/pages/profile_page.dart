import 'package:flow/common/widgets/mobile_layout.dart' show MobileLayout;
import 'package:flow/common/widgets/tab_layout.dart' show TabletLayout;
import 'package:flow/common/widgets/web_layout.dart' show WebLayout;
import 'package:flow/features/profile/presentation/pages/profile_mobile_page.dart'
    show ProfileMobilePage;
import 'package:flow/features/profile/presentation/pages/profile_web_page.dart'
    show ProfileWebPage;
import 'package:flutter/material.dart';
import '../../../../../core/utils/responsive_utils.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isDesktop(context)) {
      return const WebLayout(
        selectedIndex: 3,
        child: ProfileWebPage(),
      );
    } else if (ResponsiveUtils.isTablet(context)) {
      return const TabletLayout(
        selectedIndex: 3,
        child: ProfileMobilePage(),
      );
    } else {
      return const MobileLayout(
        selectedIndex: 3,
        child: ProfileMobilePage(),
      );
    }
  }
}
