// features/auth/presentation/pages/login_page.dart
import 'dart:ui';
import 'package:flow/core/constants/app_dimentions.dart';
import 'package:flow/core/utils/appstrings.dart';
import 'package:flow/core/theme/app_theme.dart';
import 'package:flow/core/utils/validators.dart';
import 'package:flow/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flow/features/auth/presentation/bloc/auth_event.dart';
import 'package:flow/features/auth/presentation/bloc/auth_state.dart';
import 'package:flow/features/auth/presentation/widgets/forgot_password_dialog.dart';
import 'package:flow/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginView();
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _isPasswordVisible = false;
  bool _isEmailFocused = false;
  bool _isPasswordFocused = false;

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      setState(() => _isEmailFocused = _emailFocusNode.hasFocus);
    });
    _passwordFocusNode.addListener(() {
      setState(() => _isPasswordFocused = _passwordFocusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
          SignInButtonPressed(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  void _handleForgotPassword() {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) => ForgotPasswordDialog(
        onSubmit: (email) {
          context.read<AuthBloc>().add(ResetPasswordRequested(email: email));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;
    final isTablet = size.width >= 900 && size.width < 1200;

    return Scaffold(
      resizeToAvoidBottomInset: true, // Handle keyboard properly
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            context.go(RouteNames.home);
            _showSnackBar(context, 'Welcome back!', Icons.check_circle_rounded,
                AppColors.success);
          } else if (state is AuthFailure) {
            _showSnackBar(context, state.message, Icons.error_outline_rounded,
                AppColors.error);
          } else if (state is PasswordResetSent) {
            Navigator.pop(context);
            _showSnackBar(context, 'Password reset email sent!',
                Icons.email_outlined, AppColors.info);
          }
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF0F172A),
                const Color(0xFF1E293B),
                AppColors.primary.withOpacity(0.1),
              ],
            ),
          ),
          child: Stack(
            children: [
              _buildModernBackground(),
              if (isMobile)
                _buildMobileLayout()
              else
                _buildDesktopLayout(isTablet),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernBackground() {
    return Stack(
      children: [
        // Animated mesh gradient effect
        ...List.generate(3, (index) {
          return Positioned(
            top: index == 0 ? -100 : null,
            bottom: index == 1 ? -150 : null,
            left: index == 2 ? 100 : null,
            right: index == 0 ? -100 : (index == 1 ? null : 150),
            child: Container(
              width: 300 + (index * 100),
              height: 300 + (index * 100),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.15 - (index * 0.03)),
                    AppColors.secondary.withOpacity(0.1 - (index * 0.03)),
                    Colors.transparent,
                  ],
                ),
              ),
            )
                .animate(onPlay: (controller) => controller.repeat())
                .scale(
                  duration: (3000 + (index * 1000)).ms,
                  begin: const Offset(1, 1),
                  end: Offset(1.2 + (index * 0.05), 1.2 + (index * 0.05)),
                )
                .then()
                .scale(
                  duration: (3000 + (index * 1000)).ms,
                  begin: Offset(1.2 + (index * 0.05), 1.2 + (index * 0.05)),
                  end: const Offset(1, 1),
                ),
          );
        }),
        // Floating particles (reduced for performance)
        ...List.generate(8, (index) {
          return Positioned(
            left: (index * 130.0) % MediaQuery.of(context).size.width,
            top: (index * 140.0) % MediaQuery.of(context).size.height,
            child: Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.4),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.6),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            )
                .animate(onPlay: (controller) => controller.repeat())
                .moveY(
                  begin: 0,
                  end: -80,
                  duration: (4000 + (index * 300)).ms,
                  curve: Curves.easeInOut,
                )
                .then()
                .moveY(
                  begin: -80,
                  end: 0,
                  duration: (4000 + (index * 300)).ms,
                  curve: Curves.easeInOut,
                ),
          );
        }),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildCompactBrandHeader(),
                            const SizedBox(height: 32),
                            _buildLoginForm(true),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDesktopLayout(bool isTablet) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: isTablet ? 900 : 1200),
              height: constraints.maxHeight,
              child: Row(
                children: [
                  // Left side - Branding
                  Expanded(
                    flex: isTablet ? 1 : 2,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 40 : 60,
                        vertical: 20,
                      ),
                      child: Center(child: _buildBrandSection(isTablet)),
                    ),
                  ),
                  // Right side - Login Form
                  Expanded(
                    flex: isTablet ? 1 : 1,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 20),
                      child: Center(child: _buildLoginForm(false)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCompactBrandHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: AppColors.primaryGradient,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.5),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Icon(
            Icons.notifications_active_rounded,
            size: 40,
            color: Colors.white,
          ),
        )
            .animate()
            .scale(duration: 800.ms, curve: Curves.elasticOut)
            .then()
            .shimmer(duration: 2000.ms, color: Colors.white.withOpacity(0.4)),
        const SizedBox(height: 20),
        Text(
          'RemindMe Pro',
          style: GoogleFonts.inter(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            foreground: Paint()
              ..shader = const LinearGradient(
                colors: AppColors.primaryGradient,
              ).createShader(const Rect.fromLTWH(0, 0, 200, 70)),
            letterSpacing: -1,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 200.ms)
            .slideY(begin: 0.2, end: 0),
      ],
    );
  }

  Widget _buildBrandSection(bool isTablet) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(isTablet ? 16 : 20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(colors: AppColors.primaryGradient),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.5),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Icon(
            Icons.notifications_active_rounded,
            size: isTablet ? 50 : 60,
            color: Colors.white,
          ),
        )
            .animate()
            .scale(duration: 1000.ms, curve: Curves.elasticOut)
            .then()
            .shimmer(duration: 2500.ms, color: Colors.white.withOpacity(0.4)),
        SizedBox(height: isTablet ? 24 : 32),
        Text(
          'Welcome to\nRemindMe Pro',
          style: GoogleFonts.inter(
            fontSize: isTablet ? 32 : 40,
            fontWeight: FontWeight.w900,
            color: AppColors.textPrimary,
            height: 1.1,
            letterSpacing: -1.5,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 300.ms)
            .slideX(begin: -0.2, end: 0),
        SizedBox(height: isTablet ? 12 : 16),
        Text(
          'Organize your life with smart reminders.\nNever forget what matters most.',
          style: GoogleFonts.inter(
            fontSize: isTablet ? 14 : 16,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms, delay: 400.ms)
            .slideX(begin: -0.2, end: 0),
        SizedBox(height: isTablet ? 24 : 32),
        _buildFeaturesList(isTablet),
      ],
    );
  }

  Widget _buildFeaturesList(bool isTablet) {
    final features = [
      {'icon': Icons.alarm_rounded, 'text': 'Smart notifications'},
      {'icon': Icons.cloud_sync_rounded, 'text': 'Cloud sync'},
      {'icon': Icons.security_rounded, 'text': 'Secure & private'},
    ];

    return Column(
      children: features.asMap().entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(isTablet ? 8 : 10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  entry.value['icon'] as IconData,
                  color: AppColors.primary,
                  size: isTablet ? 18 : 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                entry.value['text'] as String,
                style: GoogleFonts.inter(
                  fontSize: isTablet ? 13 : 14,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: (600 + entry.key * 100).ms)
            .slideX(begin: -0.2, end: 0);
      }).toList(),
    );
  }

  Widget _buildLoginForm(bool isMobile) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.7),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 40,
                  spreadRadius: 5,
                ),
              ],
            ),
            padding: EdgeInsets.all(isMobile ? 24 : 32),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sign In',
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 24 : 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildModernEmailField(isMobile),
                  const SizedBox(height: 16),
                  _buildModernPasswordField(isMobile),
                  const SizedBox(height: 12),
                  _buildForgotPasswordButton(),
                  const SizedBox(height: 24),
                  _buildModernLoginButton(isMobile),
                  const SizedBox(height: 20),
                  _buildDivider(),
                  const SizedBox(height: 20),
                  _buildSignUpPrompt(isMobile),
                ],
              ),
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 700.ms, curve: Curves.easeOut)
          .slideY(begin: 0.15, end: 0, duration: 700.ms, curve: Curves.easeOut),
    );
  }

  Widget _buildModernEmailField(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Email',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: _isEmailFocused
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 0,
                    ),
                  ]
                : [],
          ),
          child: TextFormField(
            controller: _emailController,
            focusNode: _emailFocusNode,
            keyboardType: TextInputType.emailAddress,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: 'your.email@example.com',
              hintStyle: GoogleFonts.inter(
                  color: AppColors.textTertiary, fontSize: 14),
              prefixIcon: Icon(
                Icons.email_outlined,
                color: _isEmailFocused
                    ? AppColors.primary
                    : AppColors.textSecondary,
                size: 20,
              ),
              filled: true,
              fillColor: AppColors.background.withOpacity(0.5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.surfaceLight.withOpacity(0.3),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.error, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.error, width: 2),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            validator: Validators.validateEmail,
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: 400.ms)
        .slideX(begin: -0.1, end: 0);
  }

  Widget _buildModernPasswordField(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: _isPasswordFocused
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 0,
                    ),
                  ]
                : [],
          ),
          child: TextFormField(
            controller: _passwordController,
            focusNode: _passwordFocusNode,
            obscureText: !_isPasswordVisible,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: '••••••••',
              hintStyle: GoogleFonts.inter(
                  color: AppColors.textTertiary, fontSize: 14),
              prefixIcon: Icon(
                Icons.lock_outline_rounded,
                color: _isPasswordFocused
                    ? AppColors.primary
                    : AppColors.textSecondary,
                size: 20,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                onPressed: () =>
                    setState(() => _isPasswordVisible = !_isPasswordVisible),
              ),
              filled: true,
              fillColor: AppColors.background.withOpacity(0.5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: AppColors.surfaceLight.withOpacity(0.3),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.error, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: AppColors.error, width: 2),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            validator: Validators.validatePassword,
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: 500.ms)
        .slideX(begin: -0.1, end: 0);
  }

  Widget _buildForgotPasswordButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: _handleForgotPassword,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        ),
        child: Text(
          'Forgot Password?',
          style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13),
        ),
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 600.ms);
  }

  Widget _buildModernLoginButton(bool isMobile) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return Container(
          width: double.infinity,
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: AppColors.primaryGradient),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: isLoading ? null : _handleLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign In',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded,
                          color: Colors.white, size: 18),
                    ],
                  ),
          ),
        )
            .animate()
            .fadeIn(duration: 500.ms, delay: 700.ms)
            .slideY(begin: 0.1, end: 0);
      },
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
            child: Divider(
                color: AppColors.surfaceLight.withOpacity(0.5), thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: GoogleFonts.inter(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
            child: Divider(
                color: AppColors.surfaceLight.withOpacity(0.5), thickness: 1)),
      ],
    ).animate().fadeIn(duration: 500.ms, delay: 800.ms);
  }

  Widget _buildSignUpPrompt(bool isMobile) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Don't have an account? ",
            style:
                GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
          ),
          TextButton(
            onPressed: () => context.go(RouteNames.signUp),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            ),
            child: Text(
              'Sign Up',
              style:
                  GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 900.ms);
  }

  void _showSnackBar(
      BuildContext context, String message, IconData icon, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
                child: Text(message,
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500, fontSize: 14))),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
