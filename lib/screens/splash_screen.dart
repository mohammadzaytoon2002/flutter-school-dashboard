import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../providers/auth_provider.dart';
import '../core/app_theme.dart';
import '../widgets/animated_gradient_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _progressController;
  late AnimationController _floatingController;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _progressController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _floatingController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    _initializeApp();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _progressController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  Future<void> _initializeApp() async {
    // Start animations
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 500));
    _progressController.forward();
    _floatingController.repeat();

    // ❌ شيل هالسطور لأنه الـ initAuth صار في main.dart
    // await Provider.of<AuthProvider>(context, listen: false).initAuth();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // استخدام AnimatedGradientBackground كـ body
      body: AnimatedGradientBackground(
        // وتمرير Stack كـ child المطلوب
        child: Stack(
          children: [
            // المحتوى الرئيسي للشاشة (الشعار والنصوص)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),

                    // Logo Section
                    _buildLogo(),

                    const SizedBox(height: 32),

                    // Title and Subtitle
                    _buildTitle(),

                    const SizedBox(height: 48),

                    // Loading Icons
                    _buildLoadingIcons(),

                    const SizedBox(height: 32),

                    // Progress Bar
                    _buildProgressBar(),

                    const SizedBox(height: 16),

                    // Loading Text
                    _buildLoadingText(),

                    const Spacer(),

                    // Loading Dots
                    _buildLoadingDots(),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            // الأيقونات العائمة
            ..._buildFloatingIcons(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFloatingIcons() {
    final icons = [
      LucideIcons.graduationCap,
      LucideIcons.bookOpen,
      LucideIcons.users,
      LucideIcons.trendingUp,
      LucideIcons.star,
      LucideIcons.calendar,
    ];

    return List.generate(6, (index) {
      return Positioned(
        left: (index % 3) * 120.0 + 50,
        top: (index ~/ 3) * 200.0 + 100,
        child: AnimatedBuilder(
          animation: _floatingController,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                10 *
                    (index % 2 == 0 ? 1 : -1) *
                    (0.5 + 0.5 * _floatingController.value),
                20 *
                    (index % 3 == 0 ? 1 : -1) *
                    (0.5 + 0.5 * _floatingController.value),
              ),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Icon(
                  icons[index],
                  color: AppTheme.primaryColor.withOpacity(0.6),
                  size: 20,
                ),
              )
                  .animate(delay: Duration(milliseconds: index * 200))
                  .scale(delay: Duration(milliseconds: index * 200))
                  .fadeIn(duration: const Duration(milliseconds: 800)),
            );
          },
        ),
      );
    });
  }

  Widget _buildLogo() {
    return AnimatedBuilder(
      animation: _logoController,
      builder: (context, child) {
        return Transform.scale(
          scale: _logoController.value,
          child: Transform.rotate(
            angle: (1 - _logoController.value) * -3.14,
            child: Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.all(Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor,
                    blurRadius: 20,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                LucideIcons.graduationCap,
                color: Colors.white,
                size: 48,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        Text(
          'EduPortal',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
                foreground: Paint()
                  ..shader = AppTheme.primaryGradient.createShader(
                    const Rect.fromLTWH(0, 0, 200, 70),
                  ),
              ),
        )
            .animate(delay: const Duration(milliseconds: 800))
            .fadeIn(duration: const Duration(milliseconds: 800))
            .slideY(begin: 0.3, end: 0),
        const SizedBox(height: 8),
        Text(
          'إدارة مدرسية حديثة',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white70,
                fontWeight: FontWeight.w500,
              ),
        )
            .animate(delay: const Duration(milliseconds: 1000))
            .fadeIn(duration: const Duration(milliseconds: 800))
            .slideY(begin: 0.3, end: 0),
      ],
    );
  }

  Widget _buildLoadingIcons() {
    final icons = [
      LucideIcons.graduationCap,
      LucideIcons.bookOpen,
      LucideIcons.users,
      LucideIcons.trendingUp,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(icons.length, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Icon(
            icons[index],
            color: AppTheme.primaryColor,
            size: 24,
          ),
        )
            .animate(delay: Duration(milliseconds: 1200 + index * 200))
            .scale(
              begin: const Offset(0, 0),
              end: const Offset(1, 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
            )
            .fadeIn()
            .then(delay: const Duration(milliseconds: 500))
            .shimmer(
              color: Colors.white.withOpacity(0.3),
              duration: const Duration(seconds: 2),
            );
      }),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        Container(
          width: 200,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(2),
          ),
          child: AnimatedBuilder(
            animation: _progressController,
            builder: (context, child) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 200 * _progressController.value,
                  height: 4,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.all(Radius.circular(2)),
                  ),
                ),
              );
            },
          ),
        )
            .animate(delay: const Duration(milliseconds: 1500))
            .fadeIn(duration: const Duration(milliseconds: 600)),
      ],
    );
  }

  Widget _buildLoadingText() {
    return Text(
      'جارٍ تحضير تجربتك التعليمية...',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white70,
          ),
      textAlign: TextAlign.center,
    )
        .animate(delay: const Duration(milliseconds: 1800))
        .fadeIn(duration: const Duration(milliseconds: 600))
        .slideY(begin: 0.2, end: 0);
  }

  Widget _buildLoadingDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: AppTheme.primaryColor,
            shape: BoxShape.circle,
          ),
        )
            .animate(delay: Duration(milliseconds: 2000 + index * 200))
            .scale(
              begin: const Offset(0.5, 0.5),
              end: const Offset(1.2, 1.2),
              duration: const Duration(milliseconds: 600),
            )
            .then()
            .scale(
              begin: const Offset(1.2, 1.2),
              end: const Offset(1, 1),
              duration: const Duration(milliseconds: 600),
            )
            .fadeIn(duration: const Duration(milliseconds: 300));
      }),
    );
  }
}
