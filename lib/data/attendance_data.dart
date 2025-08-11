import '../models/attendance_models.dart';
import '../providers/auth_provider.dart';
import '../utils/attendance_helpers.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AttendanceDataProvider {
  static List<AttendanceStats> getStatsData(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          AttendanceStats(
            label: 'نسبة الحضور',
            value: '94%',
            trend: '+2%',
            icon: LucideIcons.trendingUp,
            color: Colors.green,
          ),
          AttendanceStats(
            label: 'أيام الحضور',
            value: '47',
            trend: '+3',
            icon: LucideIcons.calendar,
            color: Colors.blue,
          ),
          AttendanceStats(
            label: 'أيام الغياب',
            value: '3',
            trend: '-1',
            icon: LucideIcons.x,
            color: Colors.red,
          ),
          AttendanceStats(
            label: 'مرات التأخير',
            value: '2',
            trend: '0',
            icon: LucideIcons.clock,
            color: Colors.orange,
          ),
        ];
      case UserRole.teacher:
        return [
          AttendanceStats(
            label: 'متوسط الحضور',
            value: '92%',
            trend: '+1.5%',
            icon: LucideIcons.users,
            color: Colors.blue,
          ),
          AttendanceStats(
            label: 'الطلاب النشطون',
            value: '142',
            trend: '+5',
            icon: LucideIcons.userCheck,
            color: Colors.green,
          ),
          AttendanceStats(
            label: 'حالات الغياب',
            value: '12',
            trend: '-2',
            icon: LucideIcons.userX,
            color: Colors.red,
          ),
        ];
      case UserRole.admin:
        return [
          AttendanceStats(
            label: 'معدل المدرسة',
            value: '91%',
            trend: '+0.8%',
            icon: LucideIcons.building,
            color: Colors.blue,
          ),
          AttendanceStats(
            label: 'الطلاب الحاضرون',
            value: '1138',
            trend: '+15',
            icon: LucideIcons.users,
            color: Colors.green,
          ),
          AttendanceStats(
            label: 'معدل التأخير',
            value: '3.2%',
            trend: '-0.5%',
            icon: LucideIcons.clock,
            color: Colors.orange,
          ),
        ];
    }
  }

  static List<AttendanceRecord> getStudentAttendanceRecords() {
    return [
      AttendanceRecord(
        id: '1',
        subject: 'الرياضيات',
        date: DateTime.now(),
        time: '8:00 - 9:30 ص',
        status: AttendanceStatus.present,
        teacher: 'د. أحمد محمد',
      ),
      AttendanceRecord(
        id: '2',
        subject: 'الفيزياء',
        date: DateTime.now(),
        time: '10:00 - 11:30 ص',
        status: AttendanceStatus.late,
        note: 'تأخر 15 دقيقة',
        teacher: 'أ. فاطمة الزهراء',
      ),
      AttendanceRecord(
        id: '3',
        subject: 'الكيمياء',
        date: DateTime.now().subtract(const Duration(days: 1)),
        time: '1:00 - 2:30 م',
        status: AttendanceStatus.present,
        teacher: 'د. محمد العلي',
      ),
      AttendanceRecord(
        id: '4',
        subject: 'اللغة العربية',
        date: DateTime.now().subtract(const Duration(days: 1)),
        time: '3:00 - 4:30 م',
        status: AttendanceStatus.absent,
        note: 'غياب بعذر طبي',
        teacher: 'أ. سارة أحمد',
      ),
      AttendanceRecord(
        id: '5',
        subject: 'التاريخ',
        date: DateTime.now().subtract(const Duration(days: 2)),
        time: '9:00 - 10:30 ص',
        status: AttendanceStatus.present,
        teacher: 'د. عبد الله السعد',
      ),
    ];
  }

  static List<AttendanceSession> getTeacherAttendanceSessions() {
    return [
      AttendanceSession(
        id: '1',
        subject: 'الرياضيات',
        className: 'الصف الثالث أ',
        date: DateTime.now(),
        timeSlot: '8:00 - 9:30 ص',
        totalStudents: 30,
        presentCount: 28,
        absentCount: 1,
        lateCount: 1,
        students: _getMockStudents(),
      ),
      AttendanceSession(
        id: '2',
        subject: 'الرياضيات',
        className: 'الصف الثاني ب',
        date: DateTime.now(),
        timeSlot: '10:00 - 11:30 ص',
        totalStudents: 25,
        presentCount: 23,
        absentCount: 2,
        lateCount: 0,
        students: _getMockStudents(count: 25),
      ),
    ];
  }

  static List<StudentAttendanceRecord> _getMockStudents({int count = 30}) {
    final students = <StudentAttendanceRecord>[];
    final names = [
      'أحمد محمد', 'فاطمة علي', 'محمد السعد', 'نور الدين', 'سارة أحمد',
      'عبد الله محمد', 'آمنة سالم', 'يوسف الزهراني', 'مريم العتيبي', 'خالد الشهري'
    ];

    for (int i = 0; i < count; i++) {
      final status = i == 0 
          ? AttendanceStatus.late 
          : i == 1 
              ? AttendanceStatus.absent 
              : AttendanceStatus.present;
              
      students.add(StudentAttendanceRecord(
        studentId: 'student_$i',
        studentName: names[i % names.length],
        status: status,
        arrivalTime: DateTime.now(),
        note: status == AttendanceStatus.absent ? 'غياب بدون عذر' : null,
      ));
    }
    
    return students;
  }

  static List<WeeklyAttendanceSummary> getWeeklyAttendanceData() {
    return [
      WeeklyAttendanceSummary(day: 'الأحد', attendanceRate: 95, totalSessions: 6),
      WeeklyAttendanceSummary(day: 'الاثنين', attendanceRate: 92, totalSessions: 6),
      WeeklyAttendanceSummary(day: 'الثلاثاء', attendanceRate: 88, totalSessions: 6),
      WeeklyAttendanceSummary(day: 'الأربعاء', attendanceRate: 94, totalSessions: 6),
      WeeklyAttendanceSummary(day: 'الخميس', attendanceRate: 90, totalSessions: 6),
    ];
  }
}