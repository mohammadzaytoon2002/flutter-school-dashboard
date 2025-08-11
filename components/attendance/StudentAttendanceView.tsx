import React from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Badge } from '../ui/badge';
import { Progress } from '../ui/progress';
import { CheckCircle, XCircle, Clock, TrendingUp } from 'lucide-react';
import { mockAttendanceData } from '../data/attendanceData';
import { getStatusIcon, getStatusColor, getAttendanceColor, getIconColor } from '../utils/attendanceUtils';

export function StudentAttendanceView() {
  const { overall, courses } = mockAttendanceData.student;

  return (
    <div className="space-y-6">
      {/* Overall Attendance Summary */}
      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                <CheckCircle className="w-5 h-5 text-green-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Present</p>
                <p className="text-xl font-semibold">{overall.present}</p>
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
                <p className="text-sm text-muted-foreground">Absent</p>
                <p className="text-xl font-semibold">{overall.absent}</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
                <Clock className="w-5 h-5 text-yellow-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Late</p>
                <p className="text-xl font-semibold">{overall.late}</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <TrendingUp className="w-5 h-5 text-blue-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Attendance Rate</p>
                <p className={`text-xl font-semibold ${getAttendanceColor(overall.percentage)}`}>
                  {overall.percentage}%
                </p>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>

      {/* Course-wise Attendance */}
      <div className="space-y-4">
        {courses.map((course, index) => (
          <Card key={index}>
            <CardHeader>
              <div className="flex items-center justify-between">
                <CardTitle className="text-lg">{course.name}</CardTitle>
                <div className="flex items-center gap-2">
                  <span className={`font-semibold ${getAttendanceColor(course.percentage)}`}>
                    {course.percentage}%
                  </span>
                  <TrendingUp className="w-4 h-4 text-green-600" />
                </div>
              </div>
            </CardHeader>
            <CardContent>
              <div className="space-y-4">
                <div className="grid grid-cols-4 gap-4 text-sm">
                  <div className="text-center">
                    <p className="text-muted-foreground">Present</p>
                    <p className="font-semibold text-green-600">{course.present}</p>
                  </div>
                  <div className="text-center">
                    <p className="text-muted-foreground">Absent</p>
                    <p className="font-semibold text-red-600">{course.absent}</p>
                  </div>
                  <div className="text-center">
                    <p className="text-muted-foreground">Late</p>
                    <p className="font-semibold text-yellow-600">{course.late}</p>
                  </div>
                  <div className="text-center">
                    <p className="text-muted-foreground">Total</p>
                    <p className="font-semibold">{course.total}</p>
                  </div>
                </div>

                <div>
                  <div className="flex justify-between text-sm mb-2">
                    <span>Attendance Progress</span>
                    <span>{course.percentage}%</span>
                  </div>
                  <Progress value={course.percentage} className="h-2" />
                </div>

                <div>
                  <h4 className="font-medium mb-2">Recent Records</h4>
                  <div className="flex gap-2">
                    {course.recentRecords.map((record, idx) => {
                      const StatusIcon = getStatusIcon(record.status);
                      return (
                        <div
                          key={idx}
                          className="flex flex-col items-center p-2 bg-muted rounded text-center"
                        >
                          <StatusIcon className={`w-4 h-4 ${getIconColor(record.status)}`} />
                          <span className="text-xs mt-1">
                            {new Date(record.date).toLocaleDateString('en-US', { 
                              month: 'short', 
                              day: 'numeric' 
                            })}
                          </span>
                          <Badge className={`text-xs mt-1 ${getStatusColor(record.status)}`}>
                            {record.status}
                          </Badge>
                        </div>
                      );
                    })}
                  </div>
                </div>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );
}