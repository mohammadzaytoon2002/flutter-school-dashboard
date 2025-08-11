import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_sidebar.dart';
import '../widgets/animated_gradient_background.dart';

class MainScreen extends StatefulWidget {
  final Widget child;
  
  const MainScreen({super.key, required this.child});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with TickerProviderStateMixin {
  late AnimationController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _pageController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          const AppSidebar(),
          
          // Main Content
          Expanded(
            child: Stack(
              children: [
                // Background
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Theme.of(context).colorScheme.primary.withOpacity(0.05),
                        Colors.transparent,
                        Theme.of(context).colorScheme.secondary.withOpacity(0.05),
                      ],
                    ),
                  ),
                ),
                
                // Floating decorative elements
                Positioned(
                  top: 80,
                  right: 80,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ).animate().scale(delay: 1.seconds).then().shake(),
                ),
                
                Positioned(
                  bottom: 80,
                  left: 80,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ).animate().scale(delay: 2.seconds).then().shake(),
                ),
                
                // Content
                AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(
                        (1 - _pageController.value) * 50,
                        0,
                      ),
                      child: Opacity(
                        opacity: _pageController.value,
                        child: widget.child,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}