import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:flow/core/theme/app_theme.dart' show AppColors;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../routes/route_names.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    // Check if user is logged in
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // User is logged in, go to home
      context.go(RouteNames.home);
    } else {
      // User not logged in, go to login
      context.go(RouteNames.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.primaryGradient,
          ),
        ),
        child: Stack(
          children: [
            // Animated background circles
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                ),
              )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    duration: 3000.ms,
                    begin: const Offset(1, 1),
                    end: const Offset(1.3, 1.3),
                  )
                  .then()
                  .scale(
                    duration: 3000.ms,
                    begin: const Offset(1.3, 1.3),
                    end: const Offset(1, 1),
                  ),
            ),
            Positioned(
              bottom: -150,
              left: -150,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.08),
                ),
              )
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    duration: 4000.ms,
                    begin: const Offset(1, 1),
                    end: const Offset(1.2, 1.2),
                  )
                  .then()
                  .scale(
                    duration: 4000.ms,
                    begin: const Offset(1.2, 1.2),
                    end: const Offset(1, 1),
                  ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Icon with animation
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.notifications_active_rounded,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  )
                      .animate()
                      .scale(
                        duration: 600.ms,
                        curve: Curves.elasticOut,
                      )
                      .then()
                      .shimmer(
                        duration: 1200.ms,
                        color: Colors.white.withOpacity(0.5),
                      ),

                  const SizedBox(height: 30),

                  // App Name
                  Text(
                    'RemindMe Pro',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -1,
                        ),
                  ).animate().fadeIn(duration: 800.ms, delay: 300.ms).slideY(
                        begin: 0.3,
                        end: 0,
                        duration: 800.ms,
                        delay: 300.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 12),

                  // Tagline
                  Text(
                    'Never miss a moment',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 16,
                        ),
                  ).animate().fadeIn(duration: 800.ms, delay: 500.ms).slideY(
                        begin: 0.3,
                        end: 0,
                        duration: 800.ms,
                        delay: 500.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 60),

                  // Loading indicator
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 1000.ms),
                ],
              ),
            ),

            // Version text at bottom
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Text(
                'Version 1.0.0',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.6),
                    ),
              ).animate().fadeIn(duration: 800.ms, delay: 1200.ms),
            ),
          ],
        ),
      ),
    );
  }
}
