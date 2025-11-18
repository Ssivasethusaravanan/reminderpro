// import 'package:flow/core/theme/app_theme.dart' show AppColors;
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:rive/rive.dart';
//
// import '../../../../routes/route_names.dart';
//
// class SplashPageWithRive extends StatefulWidget {
//   const SplashPageWithRive({super.key});
//
//   @override
//   State<SplashPageWithRive> createState() => _SplashPageWithRiveState();
// }
//
// class _SplashPageWithRiveState extends State<SplashPageWithRive> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateToHome();
//   }
//
//   Future<void> _navigateToHome() async {
//     await Future.delayed(const Duration(seconds: 4));
//     if (mounted) {
//       context.go(RouteNames.home);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: AppColors.primaryGradient,
//           ),
//         ),
//         child: Stack(
//           children: [
//             // Rive Animation
//             Center(
//               child: SizedBox(
//                 width: 300,
//                 height: 300,
//                 child: RiveAnimation.asset(
//                   'assets/rive/notification_bell.riv',
//                   fit: BoxFit.contain,
//                   onInit: (artboard) {
//                     // Optional: Control animation
//                   },
//                 ),
//               ),
//             ),
//
//             // App Name
//             Positioned(
//               bottom: 120,
//               left: 0,
//               right: 0,
//               child: Column(
//                 children: [
//                   Text(
//                     'RemindMe Pro',
//                     style: Theme.of(context).textTheme.headlineLarge?.copyWith(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           letterSpacing: -1,
//                         ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Never miss a moment',
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                           color: Colors.white.withOpacity(0.9),
//                         ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Version
//             Positioned(
//               bottom: 40,
//               left: 0,
//               right: 0,
//               child: Text(
//                 'Version 1.0.0',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                       color: Colors.white.withOpacity(0.6),
//                     ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
