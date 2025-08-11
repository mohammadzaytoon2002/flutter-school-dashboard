import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../models/attendance_models.dart';
import '../providers/auth_provider.dart';

class AttendanceHelpers {
  static Color getStatusColor(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return Colors.green;
      case AttendanceStatus.absent:
        return Colors.red;
      case AttendanceStatus.late:
        return Colors.orange;
      case AttendanceStatus.excused:
        return Colors.blue;
    }
  }

  static IconData getStatusIcon(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return LucideIcons.check;
      case AttendanceStatus.absent:
        return LucideIcons.x;
      case AttendanceStatus.late:
        return LucideIcons.clock;
      case AttendanceStatus.excused:
        return LucideIcons.info;
    }
  }

  static String getStatusText(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return 'حاضر';
      case AttendanceStatus.absent:
        return 'غائب';
      case AttendanceStatus.late:
        return 'متأخر';
      case AttendanceStatus.excused:
        return 'معذور';
    }
  }

  static String getHeaderTitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'سجل الحضور';
      case UserRole.teacher:
        return 'حضور الطلاب';
      case UserRole.admin:
        return 'إدارة الحضور';
    }
  }

  static String getHeaderSubtitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'تابع سجل حضورك وغيابك';
      case UserRole.teacher:
        return 'إدارة ومتابعة حضور الطلاب';
      case UserRole.admin:
        return 'نظرة شاملة على الحضور في المدرسة';
    }
  }

  static String getContentTitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'سجل الحضور الشخصي';
      case UserRole.teacher:
        return 'حضور الطلاب';
      case UserRole.admin:
        return 'تقارير الحضور';
    }
  }

  static String formatDate(DateTime date) {
    const months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    
    const weekdays = [
      'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'
    ];
    
    final month = months[date.month - 1];
    final weekday = weekdays[date.weekday - 1];
    
    return '$weekday، ${date.day} $month';
  }

  static double calculateAttendanceRate(int present, int total) {
    if (total == 0) return 0.0;
    return (present / total * 100);
  }
}

class AttendanceConstants {
  static const List<String> periods = ['اليوم', 'هذا الأسبوع', 'هذا الشهر', 'هذا الفصل'];
  
  static const Map<AttendanceStatus, String> statusLabels = {
    AttendanceStatus.present: 'حاضر',
    AttendanceStatus.absent: 'غائب', 
    AttendanceStatus.late: 'متأخر',
    AttendanceStatus.excused: 'معذور',
  };

  static const Duration animationDelay = Duration(milliseconds: 100);
  static const Duration chartAnimationDuration = Duration(milliseconds: 1500);
  static const Duration statsAnimationDuration = Duration(milliseconds: 1200);
}