import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

// These are placeholder classes and enums to make the code runnable
class AppTheme {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.blue, Colors.lightBlueAccent],
  );
  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.1),
      blurRadius: 10,
      offset: Offset(0, 5),
    ),
  ];
}

class UserRole {
  static const String student = 'student';
  static const String teacher = 'teacher';
  static const String admin = 'admin';
}

class AttendanceHelpers {
  static String getHeaderTitle(String role) {
    switch (role) {
      case UserRole.student:
        return 'مرحبا بك أيها الطالب';
      case UserRole.teacher:
        return 'مرحبا بك أيها المعلم';
      case UserRole.admin:
        return 'مرحبا بك أيها المدير';
    }
    return 'مرحبا';
  }

  static String getHeaderSubtitle(String role) {
    switch (role) {
      case UserRole.student:
        return 'نظرة عامة على حضورك';
      case UserRole.teacher:
        return 'أدر حضور طلابك';
      case UserRole.admin:
        return 'تقارير الحضور والإحصائيات';
    }
    return '';
  }
}

class AttendanceConstants {
  static const List<String> periods = ['اليوم', 'هذا الأسبوع', 'هذا الشهر'];
}

class AttendanceHeader extends StatelessWidget {
  final String userRole;
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;

  AttendanceHeader({
    super.key,
    required this.userRole,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.1),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppTheme.softShadow,
            ),
            child: const Icon(
              LucideIcons.clock, // Corrected icon name
              color: Colors.white,
              size: 24,
            ),
          ).animate().scale().then().shimmer(),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AttendanceHelpers.getHeaderTitle(userRole),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ).animate().fadeIn().slideX(begin: -0.3),
                Text(
                  AttendanceHelpers.getHeaderSubtitle(userRole),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.6),
                      ),
                ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.3),
              ],
            ),
          ),

          // Period Selector
          _buildPeriodSelector(context),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: DropdownButton<String>(
        value: selectedPeriod,
        onChanged: (value) => onPeriodChanged(value!),
        items: AttendanceConstants.periods.map((period) {
          return DropdownMenuItem(
            value: period,
            child: Text(period),
          );
        }).toList(),
        underline: const SizedBox.shrink(),
        borderRadius: BorderRadius.circular(8),
      ),
    ).animate(delay: 200.ms).scale().fadeIn();
  }
}
