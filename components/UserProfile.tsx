import React, { useState } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Button } from './ui/button';
import { Input } from './ui/input';
import { Label } from './ui/label';
import { Textarea } from './ui/textarea';
import { Avatar, AvatarFallback, AvatarImage } from './ui/avatar';
import { Badge } from './ui/badge';
import { Tabs, TabsContent, TabsList, TabsTrigger } from './ui/tabs';
import { Separator } from './ui/separator';
import { Edit, Mail, Phone, MapPin, Calendar, Book, Award } from 'lucide-react';

interface UserProfileProps {
  userRole: string;
}

export function UserProfile({ userRole }: UserProfileProps) {
  const [isEditing, setIsEditing] = useState(false);

  const getProfileData = () => {
    switch (userRole) {
      case 'student':
        return {
          name: 'John Smith',
          email: 'john.smith@student.edu',
          phone: '+1 (555) 123-4567',
          address: '123 College Ave, University City, UC 12345',
          joinDate: 'September 2022',
          studentId: 'STU-2022-001',
          major: 'Computer Science',
          year: 'Junior',
          gpa: '3.8',
          avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face'
        };
      case 'teacher':
        return {
          name: 'Dr. Sarah Johnson',
          email: 'sarah.johnson@school.edu',
          phone: '+1 (555) 987-6543',
          address: '456 Faculty Dr, University City, UC 12345',
          joinDate: 'August 2018',
          employeeId: 'FAC-2018-042',
          department: 'Physics Department',
          position: 'Associate Professor',
          specialization: 'Quantum Physics',
          avatar: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=200&h=200&fit=crop&crop=face'
        };
      case 'admin':
        return {
          name: 'Michael Davis',
          email: 'michael.davis@school.edu',
          phone: '+1 (555) 555-0123',
          address: '789 Admin Blvd, University City, UC 12345',
          joinDate: 'January 2020',
          employeeId: 'ADM-2020-001',
          department: 'Administration',
          position: 'System Administrator',
          specialization: 'School Management Systems',
          avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop&crop=face'
        };
      default:
        return {};
    }
  };

  const profileData = getProfileData();

  const getStudentDetails = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle>Academic Information</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div>
              <Label>Student ID</Label>
              <p className="text-sm font-mono bg-muted p-2 rounded">{profileData.studentId}</p>
            </div>
            <div>
              <Label>Academic Year</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.year}</p>
            </div>
            <div>
              <Label>Major</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.major}</p>
            </div>
            <div>
              <Label>Current GPA</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.gpa}</p>
            </div>
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>Enrolled Courses</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-3">
            {[
              { code: 'CS 301', name: 'Data Structures & Algorithms', credits: 3, grade: 'A-' },
              { code: 'MATH 251', name: 'Calculus III', credits: 4, grade: 'B+' },
              { code: 'PHYS 211', name: 'University Physics I', credits: 4, grade: 'A' },
              { code: 'ENG 102', name: 'Composition II', credits: 3, grade: 'A-' }
            ].map((course, index) => (
              <div key={index} className="flex items-center justify-between p-3 bg-muted rounded-lg">
                <div>
                  <p className="font-medium">{course.code}: {course.name}</p>
                  <p className="text-sm text-muted-foreground">{course.credits} credits</p>
                </div>
                <Badge variant="secondary">{course.grade}</Badge>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );

  const getTeacherDetails = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle>Professional Information</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div>
              <Label>Employee ID</Label>
              <p className="text-sm font-mono bg-muted p-2 rounded">{profileData.employeeId}</p>
            </div>
            <div>
              <Label>Position</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.position}</p>
            </div>
            <div>
              <Label>Department</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.department}</p>
            </div>
            <div>
              <Label>Specialization</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.specialization}</p>
            </div>
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>Teaching Schedule</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-3">
            {[
              { code: 'PHYS 101', name: 'Introduction to Physics', time: 'MWF 9:00-10:00', room: 'Room 204' },
              { code: 'PHYS 201', name: 'Advanced Physics', time: 'TTh 11:00-12:30', room: 'Lab A' },
              { code: 'PHYS 102', name: 'Physics II', time: 'MWF 2:00-3:00', room: 'Room 204' }
            ].map((class_, index) => (
              <div key={index} className="p-3 bg-muted rounded-lg">
                <p className="font-medium">{class_.code}: {class_.name}</p>
                <p className="text-sm text-muted-foreground">{class_.time} • {class_.room}</p>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );

  const getAdminDetails = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle>Administrative Information</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div>
              <Label>Employee ID</Label>
              <p className="text-sm font-mono bg-muted p-2 rounded">{profileData.employeeId}</p>
            </div>
            <div>
              <Label>Position</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.position}</p>
            </div>
            <div>
              <Label>Department</Label>
              <p className="text-sm bg-muted p-2 rounded">{profileData.department}</p>
            </div>
            <div>
              <Label>Access Level</Label>
              <p className="text-sm bg-muted p-2 rounded">Full System Access</p>
            </div>
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>System Permissions</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-2">
            {[
              'User Management',
              'Grade Management',
              'Course Administration',
              'System Configuration',
              'Reports & Analytics',
              'Backup & Maintenance'
            ].map((permission, index) => (
              <div key={index} className="flex items-center gap-2">
                <div className="w-2 h-2 bg-green-500 rounded-full"></div>
                <span className="text-sm">{permission}</span>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );

  return (
    <div className="p-6 max-w-4xl mx-auto">
      <div className="space-y-6">
        {/* Header */}
        <div className="flex items-center justify-between">
          <div>
            <h1 className="text-3xl font-bold">Profile</h1>
            <p className="text-muted-foreground">Manage your account information</p>
          </div>
          <Button onClick={() => setIsEditing(!isEditing)}>
            <Edit className="w-4 h-4 mr-2" />
            {isEditing ? 'Save Changes' : 'Edit Profile'}
          </Button>
        </div>

        {/* Profile Overview */}
        <Card>
          <CardContent className="p-6">
            <div className="flex items-start gap-6">
              <Avatar className="w-24 h-24">
                <AvatarImage src={profileData.avatar} />
                <AvatarFallback className="text-xl">{profileData.name?.charAt(0)}</AvatarFallback>
              </Avatar>
              
              <div className="flex-1 space-y-4">
                <div>
                  <h2 className="text-2xl font-bold">{profileData.name}</h2>
                  <Badge className="mt-1">
                    {userRole.charAt(0).toUpperCase() + userRole.slice(1)}
                  </Badge>
                </div>
                
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="flex items-center gap-2">
                    <Mail className="w-4 h-4 text-muted-foreground" />
                    <span className="text-sm">{profileData.email}</span>
                  </div>
                  <div className="flex items-center gap-2">
                    <Phone className="w-4 h-4 text-muted-foreground" />
                    <span className="text-sm">{profileData.phone}</span>
                  </div>
                  <div className="flex items-center gap-2">
                    <MapPin className="w-4 h-4 text-muted-foreground" />
                    <span className="text-sm">{profileData.address}</span>
                  </div>
                  <div className="flex items-center gap-2">
                    <Calendar className="w-4 h-4 text-muted-foreground" />
                    <span className="text-sm">Joined {profileData.joinDate}</span>
                  </div>
                </div>
              </div>
            </div>
          </CardContent>
        </Card>

        {/* Detailed Information */}
        <Tabs defaultValue="details" className="space-y-4">
          <TabsList>
            <TabsTrigger value="details">Details</TabsTrigger>
            <TabsTrigger value="settings">Settings</TabsTrigger>
          </TabsList>
          
          <TabsContent value="details">
            {userRole === 'student' && getStudentDetails()}
            {userRole === 'teacher' && getTeacherDetails()}
            {userRole === 'admin' && getAdminDetails()}
          </TabsContent>
          
          <TabsContent value="settings">
            <Card>
              <CardHeader>
                <CardTitle>Account Settings</CardTitle>
              </CardHeader>
              <CardContent className="space-y-4">
                <div className="space-y-2">
                  <Label htmlFor="password">Change Password</Label>
                  <Input type="password" placeholder="Enter new password" />
                </div>
                <div className="space-y-2">
                  <Label htmlFor="notifications">Email Notifications</Label>
                  <div className="space-y-2">
                    <div className="flex items-center space-x-2">
                      <input type="checkbox" id="grades" defaultChecked />
                      <label htmlFor="grades" className="text-sm">Grade updates</label>
                    </div>
                    <div className="flex items-center space-x-2">
                      <input type="checkbox" id="assignments" defaultChecked />
                      <label htmlFor="assignments" className="text-sm">Assignment reminders</label>
                    </div>
                    <div className="flex items-center space-x-2">
                      <input type="checkbox" id="messages" defaultChecked />
                      <label htmlFor="messages" className="text-sm">New messages</label>
                    </div>
                  </div>
                </div>
                <Button>Save Settings</Button>
              </CardContent>
            </Card>
          </TabsContent>
        </Tabs>
      </div>
    </div>
  );
}