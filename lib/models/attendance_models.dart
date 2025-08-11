import 'package:flutter/material.dart';

// Enums
enum AttendanceStatus { present, absent, late, excused }

// Data Models
class AttendanceRecord {
  final String id;
  final String subject;
  final DateTime date;
  final String time;
  final AttendanceStatus status;
  final String? note;
  final String teacher;

  AttendanceRecord({
    required this.id,
    required this.subject,
    required this.date,
    required this.time,
    required this.status,
    this.note,
    required this.teacher,
  });
}

class AttendanceStats {
  final String label;
  final String value;
  final String trend;
  final IconData icon;
  final Color color;

  AttendanceStats({
    required this.label,
    required this.value,
    required this.trend,
    required this.icon,
    required this.color,
  });
}

class StudentAttendanceRecord {
  final String studentId;
  final String studentName;
  final String? avatar;
  final AttendanceStatus status;
  final String? note;
  final DateTime arrivalTime;

  StudentAttendanceRecord({
    required this.studentId,
    required this.studentName,
    this.avatar,
    required this.status,
    this.note,
    required this.arrivalTime,
  });
}

class AttendanceSession {
  final String id;
  final String subject;
  final String className;
  final DateTime date;
  final String timeSlot;
  final int totalStudents;
  final int presentCount;
  final int absentCount;
  final int lateCount;
  final List<StudentAttendanceRecord> students;

  AttendanceSession({
    required this.id,
    required this.subject,
    required this.className,
    required this.date,
    required this.timeSlot,
    required this.totalStudents,
    required this.presentCount,
    required this.absentCount,
    required this.lateCount,
    required this.students,
  });
}

class WeeklyAttendanceSummary {
  final String day;
  final double attendanceRate;
  final int totalSessions;

  WeeklyAttendanceSummary({
    required this.day,
    required this.attendanceRate,
    required this.totalSessions,
  });
}