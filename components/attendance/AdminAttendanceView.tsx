import React from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Progress } from '../ui/progress';
import { CheckCircle, XCircle, Clock, Users, TrendingUp } from 'lucide-react';
import { mockAttendanceData } from '../data/attendanceData';
import { getAttendanceColor } from '../utils/attendanceUtils';

export function AdminAttendanceView() {
  const { schoolWide, departments } = mockAttendanceData.admin;

  return (
    <div className="space-y-6">
      {/* School-wide Statistics */}
      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <Users className="w-5 h-5 text-blue-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Total Students</p>
                <p className="text-xl font-semibold">{schoolWide.totalStudents}</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                <CheckCircle className="w-5 h-5 text-green-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Present Today</p>
                <p className="text-xl font-semibold">{schoolWide.presentToday}</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                <XCircle className="w-5 h-5 text-red-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Absent Today</p>
                <p className="text-xl font-semibold">{schoolWide.absentToday}</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-purple-100 rounded-lg flex items-center justify-center">
                <TrendingUp className="w-5 h-5 text-purple-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">School Average</p>
                <p className={`text-xl font-semibold ${getAttendanceColor(schoolWide.averageAttendance)}`}>
                  {schoolWide.averageAttendance}%
                </p>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>

      {/* Department Performance */}
      <Card>
        <CardHeader>
          <CardTitle>Department Attendance Overview</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-4">
            {departments.map((dept, index) => (
              <div key={index} className="p-4 bg-muted rounded-lg">
                <div className="flex justify-between items-center mb-2">
                  <h4 className="font-medium">{dept.name}</h4>
                  <span className="text-sm text-muted-foreground">{dept.students} students</span>
                </div>
                <div className="flex items-center justify-between">
                  <div className="flex-1 mr-4">
                    <div className="flex justify-between text-sm mb-1">
                      <span>Attendance Rate</span>
                      <span className={getAttendanceColor(dept.attendance)}>{dept.attendance}%</span>
                    </div>
                    <Progress value={dept.attendance} className="h-2" />
                  </div>
                  <div className="text-right">
                    <p className={`font-semibold text-lg ${getAttendanceColor(dept.attendance)}`}>
                      {dept.attendance}%
                    </p>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>

      {/* Attendance Trends */}
      <Card>
        <CardHeader>
          <CardTitle>Weekly Attendance Trend</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-3">
            {[
              { day: 'Monday', attendance: 94.2 },
              { day: 'Tuesday', attendance: 92.8 },
              { day: 'Wednesday', attendance: 91.5 },
              { day: 'Thursday', attendance: 93.1 },
              { day: 'Friday', attendance: 89.7 }
            ].map((day, index) => (
              <div key={index} className="flex items-center justify-between">
                <span className="font-medium w-20">{day.day}</span>
                <div className="flex-1 mx-4">
                  <Progress value={day.attendance} className="h-2" />
                </div>
                <span className={`font-semibold ${getAttendanceColor(day.attendance)}`}>
                  {day.attendance}%
                </span>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );
}