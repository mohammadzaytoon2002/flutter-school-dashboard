import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../data/attendance_data.dart';
import '../../providers/auth_provider.dart';
import '../glassmorphic_container.dart';

class AttendanceStatsCards extends StatelessWidget {
  final UserRole userRole;
  final AnimationController statsController;

  const AttendanceStatsCards({
    super.key,
    required this.userRole,
    required this.statsController,
  });

  @override
  Widget build(BuildContext context) {
    final statsData = AttendanceDataProvider.getStatsData(userRole);
    
    return Row(
      children: statsData.asMap().entries.map((entry) {
        final index = entry.key;
        final stat = entry.value;
        
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(left: index < statsData.length - 1 ? 16 : 0),
            child: GlassmorphicContainer(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: stat.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            stat.icon,
                            color: stat.color,
                            size: 20,
                          ),
                        ),
                        
                        if (stat.trend.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: stat.trend.startsWith('+') 
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              stat.trend,
                              style: TextStyle(
                                color: stat.trend.startsWith('+') 
                                    ? Colors.green 
                                    : Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AnimatedBuilder(
                            animation: statsController,
                            builder: (context, child) {
                              final animatedValue = stat.value.endsWith('%')
                                  ? '${(double.parse(stat.value.replaceAll('%', '')) * statsController.value).toStringAsFixed(1)}%'
                                  : (int.parse(stat.value) * statsController.value).round().toString();
                              
                              return Text(
                                animatedValue,
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: stat.color,
                                ),
                              );
                            },
                          ),
                          
                          Text(
                            stat.label,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).animate(delay: Duration(milliseconds: 300 + index * 100))
           .scale()
           .fadeIn(),
        );
      }).toList(),
    );
  }
}