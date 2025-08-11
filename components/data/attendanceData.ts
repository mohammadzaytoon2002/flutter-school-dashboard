export const mockAttendanceData = {
  student: {
    overall: { present: 45, absent: 3, late: 2, total: 50, percentage: 90 },
    courses: [
      {
        name: 'MATH 251 - Calculus III',
        present: 15,
        absent: 1,
        late: 0,
        total: 16,
        percentage: 93.75,
        recentRecords: [
          { date: '2024-03-15', status: 'present' },
          { date: '2024-03-13', status: 'present' },
          { date: '2024-03-11', status: 'absent' },
          { date: '2024-03-08', status: 'present' },
          { date: '2024-03-06', status: 'present' }
        ]
      },
      {
        name: 'PHYS 211 - University Physics I',
        present: 14,
        absent: 2,
        late: 1,
        total: 17,
        percentage: 82.35,
        recentRecords: [
          { date: '2024-03-14', status: 'present' },
          { date: '2024-03-12', status: 'late' },
          { date: '2024-03-10', status: 'absent' },
          { date: '2024-03-07', status: 'present' },
          { date: '2024-03-05', status: 'absent' }
        ]
      },
      {
        name: 'CS 301 - Data Structures',
        present: 16,
        absent: 0,
        late: 1,
        total: 17,
        percentage: 94.12,
        recentRecords: [
          { date: '2024-03-15', status: 'present' },
          { date: '2024-03-13', status: 'present' },
          { date: '2024-03-11', status: 'late' },
          { date: '2024-03-08', status: 'present' },
          { date: '2024-03-06', status: 'present' }
        ]
      }
    ]
  },
  teacher: {
    classes: [
      {
        id: 'physics101',
        name: 'Physics 101 - Section A',
        totalStudents: 28,
        todayPresent: 25,
        todayAbsent: 2,
        todayLate: 1,
        averageAttendance: 92,
        students: [
          { id: 1, name: 'John Smith', present: 18, absent: 1, late: 0, percentage: 94.7 },
          { id: 2, name: 'Emma Wilson', present: 17, absent: 2, late: 0, percentage: 89.5 },
          { id: 3, name: 'Michael Brown', present: 19, absent: 0, late: 0, percentage: 100 },
          { id: 4, name: 'Sarah Davis', present: 16, absent: 2, late: 1, percentage: 84.2 },
          { id: 5, name: 'Alex Chen', present: 18, absent: 1, late: 0, percentage: 94.7 }
        ]
      },
      {
        id: 'advanced',
        name: 'Advanced Physics - Section B',
        totalStudents: 15,
        todayPresent: 14,
        todayAbsent: 1,
        todayLate: 0,
        averageAttendance: 95,
        students: [
          { id: 6, name: 'Lisa Johnson', present: 14, absent: 0, late: 1, percentage: 93.3 },
          { id: 7, name: 'David Park', present: 15, absent: 0, late: 0, percentage: 100 }
        ]
      }
    ]
  },
  admin: {
    schoolWide: {
      totalStudents: 1247,
      presentToday: 1156,
      absentToday: 78,
      lateToday: 13,
      averageAttendance: 92.7
    },
    departments: [
      { name: 'Mathematics', attendance: 94.2, students: 312 },
      { name: 'Science', attendance: 91.8, students: 298 },
      { name: 'English', attendance: 95.1, students: 285 },
      { name: 'History', attendance: 90.5, students: 267 }
    ]
  }
};