import React, { useState } from 'react';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { StudentAttendanceView } from './attendance/StudentAttendanceView';
import { TeacherAttendanceView } from './attendance/TeacherAttendanceView';
import { AdminAttendanceView } from './attendance/AdminAttendanceView';

interface AttendanceProps {
  userRole: string;
}

export function Attendance({ userRole }: AttendanceProps) {
  const [selectedPeriod, setSelectedPeriod] = useState('current');

  const getTitle = () => {
    switch (userRole) {
      case 'student':
        return 'My Attendance';
      case 'teacher':
        return 'Class Attendance';
      case 'admin':
        return 'School Attendance Overview';
      default:
        return 'Attendance';
    }
  };

  const getDescription = () => {
    switch (userRole) {
      case 'student':
        return 'Track your class attendance record';
      case 'teacher':
        return 'Manage student attendance for your classes';
      case 'admin':
        return 'Monitor school-wide attendance statistics';
      default:
        return 'Attendance management';
    }
  };

  const renderContent = () => {
    switch (userRole) {
      case 'student':
        return <StudentAttendanceView />;
      case 'teacher':
        return <TeacherAttendanceView />;
      case 'admin':
        return <AdminAttendanceView />;
      default:
        return <StudentAttendanceView />;
    }
  };

  return (
    <div className="p-6">
      <div className="space-y-6">
        {/* Header */}
        <div className="flex justify-between items-center">
          <div>
            <h1 className="text-3xl font-bold">{getTitle()}</h1>
            <p className="text-muted-foreground">{getDescription()}</p>
          </div>
          {userRole === 'student' && (
            <Select value={selectedPeriod} onValueChange={setSelectedPeriod}>
              <SelectTrigger className="w-48">
                <SelectValue placeholder="Select period" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="current">Current Semester</SelectItem>
                <SelectItem value="fall2023">Fall 2023</SelectItem>
                <SelectItem value="spring2023">Spring 2023</SelectItem>
              </SelectContent>
            </Select>
          )}
        </div>

        {/* Content */}
        {renderContent()}
      </div>
    </div>
  );
}