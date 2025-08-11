import React, { useState } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Input } from './ui/input';
import { Label } from './ui/label';
import { Textarea } from './ui/textarea';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from './ui/dialog';
import { Tabs, TabsContent, TabsList, TabsTrigger } from './ui/tabs';
import { Progress } from './ui/progress';
import { 
  Plus, 
  Calendar, 
  Clock, 
  FileText, 
  Download, 
  Upload,
  CheckCircle,
  AlertCircle,
  XCircle
} from 'lucide-react';

interface AssignmentsProps {
  userRole: string;
}

export function Assignments({ userRole }: AssignmentsProps) {
  const [selectedTab, setSelectedTab] = useState('all');
  const [isCreateOpen, setIsCreateOpen] = useState(false);

  const mockAssignments = [
    {
      id: 1,
      title: 'Calculus Problem Set #5',
      subject: 'Mathematics',
      course: 'MATH 251',
      dueDate: '2024-03-15',
      dueTime: '11:59 PM',
      status: 'pending',
      priority: 'high',
      points: 100,
      description: 'Complete problems 1-20 from Chapter 8. Show all work and provide step-by-step solutions.',
      attachments: ['problem_set_5.pdf'],
      submittedCount: 24,
      totalStudents: 30,
      submissions: []
    },
    {
      id: 2,
      title: 'Physics Lab Report #3',
      subject: 'Physics',
      course: 'PHYS 211',
      dueDate: '2024-03-18',
      dueTime: '5:00 PM',
      status: 'submitted',
      priority: 'medium',
      points: 75,
      description: 'Write a comprehensive lab report on the pendulum experiment conducted last week.',
      attachments: ['lab_report_template.docx'],
      submittedCount: 18,
      totalStudents: 25,
      grade: 85
    },
    {
      id: 3,
      title: 'Essay: World War II Impact',
      subject: 'History',
      course: 'HIST 201',
      dueDate: '2024-03-20',
      dueTime: '11:59 PM',
      status: 'draft',
      priority: 'medium',
      points: 150,
      description: 'Analyze the social and economic impact of World War II on post-war society.',
      attachments: [],
      submittedCount: 12,
      totalStudents: 28
    }
  ];

  const getStatusColor = (status: string) => {
    switch (status) {
      case 'submitted':
        return 'bg-green-100 text-green-800';
      case 'pending':
        return 'bg-yellow-100 text-yellow-800';
      case 'overdue':
        return 'bg-red-100 text-red-800';
      case 'draft':
        return 'bg-blue-100 text-blue-800';
      default:
        return 'bg-gray-100 text-gray-800';
    }
  };

  const getPriorityColor = (priority: string) => {
    switch (priority) {
      case 'high':
        return 'destructive';
      case 'medium':
        return 'default';
      case 'low':
        return 'secondary';
      default:
        return 'secondary';
    }
  };

  const getStatusIcon = (status: string) => {
    switch (status) {
      case 'submitted':
        return <CheckCircle className="w-4 h-4 text-green-600" />;
      case 'pending':
        return <Clock className="w-4 h-4 text-yellow-600" />;
      case 'overdue':
        return <XCircle className="w-4 h-4 text-red-600" />;
      case 'draft':
        return <AlertCircle className="w-4 h-4 text-blue-600" />;
      default:
        return <Clock className="w-4 h-4 text-gray-600" />;
    }
  };

  const StudentView = () => (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-3xl font-bold">My Assignments</h1>
          <p className="text-muted-foreground">Track and submit your coursework</p>
        </div>
      </div>

      <Tabs value={selectedTab} onValueChange={setSelectedTab}>
        <TabsList>
          <TabsTrigger value="all">All Assignments</TabsTrigger>
          <TabsTrigger value="pending">Pending</TabsTrigger>
          <TabsTrigger value="submitted">Submitted</TabsTrigger>
          <TabsTrigger value="graded">Graded</TabsTrigger>
        </TabsList>

        <TabsContent value="all" className="space-y-4">
          {mockAssignments.map((assignment) => (
            <Card key={assignment.id}>
              <CardContent className="p-6">
                <div className="flex items-start justify-between">
                  <div className="flex-1">
                    <div className="flex items-center gap-3 mb-2">
                      <h3 className="text-lg font-semibold">{assignment.title}</h3>
                      <Badge variant={getPriorityColor(assignment.priority)}>
                        {assignment.priority}
                      </Badge>
                      <Badge className={getStatusColor(assignment.status)}>
                        <div className="flex items-center gap-1">
                          {getStatusIcon(assignment.status)}
                          {assignment.status}
                        </div>
                      </Badge>
                    </div>
                    
                    <p className="text-sm text-muted-foreground mb-2">
                      {assignment.course} • {assignment.subject}
                    </p>
                    
                    <p className="text-sm mb-4">{assignment.description}</p>
                    
                    <div className="flex items-center gap-4 text-sm text-muted-foreground">
                      <div className="flex items-center gap-1">
                        <Calendar className="w-4 h-4" />
                        Due: {new Date(assignment.dueDate).toLocaleDateString()} at {assignment.dueTime}
                      </div>
                      <div className="flex items-center gap-1">
                        <FileText className="w-4 h-4" />
                        {assignment.points} points
                      </div>
                    </div>
                  </div>
                  
                  <div className="flex flex-col gap-2">
                    <Button size="sm">
                      {assignment.status === 'submitted' ? 'View Submission' : 'Submit Work'}
                    </Button>
                    {assignment.attachments.length > 0 && (
                      <Button variant="outline" size="sm">
                        <Download className="w-4 h-4 mr-1" />
                        Materials
                      </Button>
                    )}
                  </div>
                </div>
                
                {assignment.grade && (
                  <div className="mt-4 p-3 bg-green-50 rounded-lg">
                    <p className="text-sm font-medium text-green-800">
                      Grade: {assignment.grade}/100 ({(assignment.grade/assignment.points*100).toFixed(1)}%)
                    </p>
                  </div>
                )}
              </CardContent>
            </Card>
          ))}
        </TabsContent>

        <TabsContent value="pending">
          <div className="text-center py-8">
            <p className="text-muted-foreground">Filter view for pending assignments</p>
          </div>
        </TabsContent>

        <TabsContent value="submitted">
          <div className="text-center py-8">
            <p className="text-muted-foreground">Filter view for submitted assignments</p>
          </div>
        </TabsContent>

        <TabsContent value="graded">
          <div className="text-center py-8">
            <p className="text-muted-foreground">Filter view for graded assignments</p>
          </div>
        </TabsContent>
      </Tabs>
    </div>
  );

  const TeacherView = () => (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-3xl font-bold">Assignment Management</h1>
          <p className="text-muted-foreground">Create and manage course assignments</p>
        </div>
        <Dialog open={isCreateOpen} onOpenChange={setIsCreateOpen}>
          <DialogTrigger asChild>
            <Button>
              <Plus className="w-4 h-4 mr-2" />
              Create Assignment
            </Button>
          </DialogTrigger>
          <DialogContent className="max-w-2xl">
            <DialogHeader>
              <DialogTitle>Create New Assignment</DialogTitle>
            </DialogHeader>
            <div className="space-y-4">
              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-2">
                  <Label htmlFor="title">Assignment Title</Label>
                  <Input id="title" placeholder="Enter assignment title" />
                </div>
                <div className="space-y-2">
                  <Label htmlFor="course">Course</Label>
                  <Select>
                    <SelectTrigger>
                      <SelectValue placeholder="Select course" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="phys101">Physics 101</SelectItem>
                      <SelectItem value="phys201">Advanced Physics</SelectItem>
                      <SelectItem value="phys102">Physics 102</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
              </div>
              
              <div className="space-y-2">
                <Label htmlFor="description">Description</Label>
                <Textarea id="description" placeholder="Assignment description and instructions" />
              </div>
              
              <div className="grid grid-cols-3 gap-4">
                <div className="space-y-2">
                  <Label htmlFor="dueDate">Due Date</Label>
                  <Input id="dueDate" type="date" />
                </div>
                <div className="space-y-2">
                  <Label htmlFor="dueTime">Due Time</Label>
                  <Input id="dueTime" type="time" />
                </div>
                <div className="space-y-2">
                  <Label htmlFor="points">Points</Label>
                  <Input id="points" type="number" placeholder="100" />
                </div>
              </div>
              
              <div className="flex justify-end gap-2">
                <Button variant="outline" onClick={() => setIsCreateOpen(false)}>
                  Cancel
                </Button>
                <Button onClick={() => setIsCreateOpen(false)}>
                  Create Assignment
                </Button>
              </div>
            </div>
          </DialogContent>
        </Dialog>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <FileText className="w-5 h-5 text-blue-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Total Assignments</p>
                <p className="text-xl font-semibold">12</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-orange-100 rounded-lg flex items-center justify-center">
                <Clock className="w-5 h-5 text-orange-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Pending Grading</p>
                <p className="text-xl font-semibold">8</p>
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
                <p className="text-sm text-muted-foreground">Avg Completion</p>
                <p className="text-xl font-semibold">87%</p>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>

      <div className="space-y-4">
        {mockAssignments.map((assignment) => (
          <Card key={assignment.id}>
            <CardContent className="p-6">
              <div className="flex items-start justify-between">
                <div className="flex-1">
                  <div className="flex items-center gap-3 mb-2">
                    <h3 className="text-lg font-semibold">{assignment.title}</h3>
                    <Badge variant={getPriorityColor(assignment.priority)}>
                      {assignment.priority}
                    </Badge>
                  </div>
                  
                  <p className="text-sm text-muted-foreground mb-2">
                    {assignment.course} • Due: {new Date(assignment.dueDate).toLocaleDateString()}
                  </p>
                  
                  <p className="text-sm mb-4">{assignment.description}</p>
                  
                  <div className="space-y-2">
                    <div className="flex justify-between text-sm">
                      <span>Submissions: {assignment.submittedCount}/{assignment.totalStudents}</span>
                      <span>{Math.round((assignment.submittedCount/assignment.totalStudents)*100)}%</span>
                    </div>
                    <Progress value={(assignment.submittedCount/assignment.totalStudents)*100} className="h-2" />
                  </div>
                </div>
                
                <div className="flex flex-col gap-2">
                  <Button size="sm">View Submissions</Button>
                  <Button variant="outline" size="sm">Edit Assignment</Button>
                </div>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );

  const AdminView = () => (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-3xl font-bold">Assignment Overview</h1>
          <p className="text-muted-foreground">System-wide assignment analytics</p>
        </div>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <FileText className="w-5 h-5 text-blue-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Total Assignments</p>
                <p className="text-xl font-semibold">342</p>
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
                <p className="text-sm text-muted-foreground">Completed</p>
                <p className="text-xl font-semibold">289</p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <div className="flex items-center gap-3">
              <div className="w-10 h-10 bg-orange-100 rounded-lg flex items-center justify-center">
                <Clock className="w-5 h-5 text-orange-600" />
              </div>
              <div>
                <p className="text-sm text-muted-foreground">Pending</p>
                <p className="text-xl font-semibold">53</p>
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
                <p className="text-sm text-muted-foreground">Overdue</p>
                <p className="text-xl font-semibold">12</p>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Department Performance</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-4">
            {[
              { dept: 'Mathematics', assignments: 89, completion: 92, avgGrade: 85 },
              { dept: 'Science', assignments: 76, completion: 88, avgGrade: 87 },
              { dept: 'English', assignments: 64, completion: 94, avgGrade: 89 },
              { dept: 'History', assignments: 58, completion: 91, avgGrade: 86 }
            ].map((dept, index) => (
              <div key={index} className="p-4 bg-muted rounded-lg">
                <div className="flex justify-between items-center mb-2">
                  <h4 className="font-medium">{dept.dept}</h4>
                  <span className="text-sm text-muted-foreground">{dept.assignments} assignments</span>
                </div>
                <div className="grid grid-cols-2 gap-4 text-sm">
                  <div>
                    <p className="text-muted-foreground">Completion Rate</p>
                    <Progress value={dept.completion} className="h-2 mt-1" />
                    <p className="text-xs mt-1">{dept.completion}%</p>
                  </div>
                  <div>
                    <p className="text-muted-foreground">Average Grade</p>
                    <p className="font-medium">{dept.avgGrade}%</p>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );

  switch (userRole) {
    case 'student':
      return <StudentView />;
    case 'teacher':
      return <TeacherView />;
    case 'admin':
      return <AdminView />;
    default:
      return <StudentView />;
  }
}