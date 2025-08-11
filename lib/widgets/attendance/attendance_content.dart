import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/app_theme.dart';
import '../../data/attendance_data.dart';
import '../../providers/auth_provider.dart';
import '../../utils/attendance_helpers.dart';
import '../glassmorphic_container.dart';
import 'attendance_record_card.dart';
import 'attendance_session_card.dart';

// The helper widgets are not defined in the provided code,
// so we will create simple placeholders for them to make this code self-contained.
// In a real project, these would be in their own files.
class GlassmorphicContainer extends StatelessWidget {
  final Widget child;
  const GlassmorphicContainer({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: child,
    );
  }
}

class AttendanceRecordCard extends StatelessWidget {
  final Map<String, dynamic> record;
  const AttendanceRecordCard({super.key, required this.record});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(record['course']),
        subtitle: Text(record['status']),
      ),
    );
  }
}

class AttendanceSessionCard extends StatelessWidget {
  final Map<String, dynamic> session;
  const AttendanceSessionCard({super.key, required this.session});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(session['title']),
        subtitle: Text(session['date']),
      ),
    );
  }
}

// These are placeholder classes and enums to make the code runnable
class AppTheme {
  static const LinearGradient successGradient =
      LinearGradient(colors: [Colors.green, Colors.teal]);
}

class UserRole {
  static const String student = 'student';
  static const String teacher = 'teacher';
  static const String admin = 'admin';
}

class AttendanceHelpers {
  static String getContentTitle(String role) {
    switch (role) {
      case UserRole.student:
        return 'سجل الحضور';
      case UserRole.teacher:
        return 'حصص اليوم';
      case UserRole.admin:
        return 'تقارير الحضور';
    }
    return '';
  }

  static String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }
}

class AttendanceDataProvider {
  static List<Map<String, dynamic>> getStudentAttendanceRecords() {
    return [
      {'course': 'Flutter Development', 'status': 'حاضر'},
      {'course': 'UI/UX Design', 'status': 'غائب'},
    ];
  }

  static List<Map<String, dynamic>> getTeacherAttendanceSessions() {
    return [
      {'title': 'جلسة برمجة متقدمة', 'date': '2023-10-27'},
      {'title': 'مقدمة في الذكاء الاصطناعي', 'date': '2023-10-27'},
    ];
  }
}

class AttendanceContent extends StatelessWidget {
  final String userRole;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateChanged;

  const AttendanceContent({
    super.key,
    required this.userRole,
    required this.selectedDate,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContentHeader(context),
            const SizedBox(height: 24),
            _buildContentBody(context), // Pass context here
          ],
        ),
      ),
    );
  }

  Widget _buildContentHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: AppTheme.successGradient,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            LucideIcons.users,
            color: Colors.white,
            size: 16,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          AttendanceHelpers.getContentTitle(userRole),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),

        const Spacer(),

        // Date selector for teachers/admin
        if (userRole != UserRole.student) _buildDateSelector(context),
      ],
    );
  }

  Widget _buildDateSelector(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime.now().subtract(const Duration(days: 365)),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (date != null) {
          onDateChanged(date);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              LucideIcons.calendar,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Text(
              AttendanceHelpers.formatDate(selectedDate),
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pass context to this method
  Widget _buildContentBody(BuildContext context) {
    switch (userRole) {
      case UserRole.student:
        return _buildStudentAttendance(context); // Pass context here
      case UserRole.teacher:
        return _buildTeacherAttendance(context); // Pass context here
      case UserRole.admin:
        return _buildAdminAttendance(context); // Pass context here
    }
    return const SizedBox.shrink(); // Return an empty widget by default
  }

  // Add context as a parameter
  Widget _buildStudentAttendance(BuildContext context) {
    final records = AttendanceDataProvider.getStudentAttendanceRecords();

    return Column(
      children: records.asMap().entries.map((entry) {
        final index = entry.key;
        final record = entry.value;

        return AttendanceRecordCard(record: record)
            .animate(delay: Duration(milliseconds: 600 + index * 100))
            .slideX(begin: -0.3)
            .fadeIn();
      }).toList(),
    );
  }

  // Add context as a parameter
  Widget _buildTeacherAttendance(BuildContext context) {
    final sessions = AttendanceDataProvider.getTeacherAttendanceSessions();

    return Column(
      children: sessions.asMap().entries.map((entry) {
        final index = entry.key;
        final session = entry.value;

        return AttendanceSessionCard(session: session)
            .animate(delay: Duration(milliseconds: 600 + index * 100))
            .slideX(begin: -0.3)
            .fadeIn();
      }).toList(),
    );
  }

  // Add context as a parameter
  Widget _buildAdminAttendance(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Icon(
              LucideIcons.barChart3,
              size: 64,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'تقارير الحضور الشاملة',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.6),
                  ),
            ),
            Text(
              'عرض إحصائي شامل للحضور في المدرسة',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.4),
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
