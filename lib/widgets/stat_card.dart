import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'glassmorphic_container.dart';

class StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final LinearGradient gradient;
  final AnimationController animationController;
  final Duration delay;

  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
    required this.animationController,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: gradient.colors.first.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ).animate(delay: delay)
                 .scale(begin: const Offset(0.5, 0.5))
                 .then()
                 .shimmer(duration: 1.seconds),
                
                // Animated value counter
                AnimatedBuilder(
                  animation: animationController,
                  builder: (context, child) {
                    final animatedValue = (value * animationController.value).round();
                    return Text(
                      value > 50 ? '$animatedValue%' : animatedValue.toString(),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    );
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ).animate(delay: delay + 200.ms)
             .fadeIn()
             .slideY(begin: 0.3),
            
            const SizedBox(height: 8),
            
            // Progress indicator
            Container(
              width: double.infinity,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: value > 100 ? 1.0 : value / 100,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ).animate(delay: delay + 400.ms)
             .scaleX(begin: 0, alignment: Alignment.centerLeft),
          ],
        ),
      ),
    );
  }
}