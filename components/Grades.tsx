import React, { useState } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Button } from './ui/button';
import { Badge } from './ui/badge';
import { Input } from './ui/input';
import { Label } from './ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { Tabs, TabsContent, TabsList, TabsTrigger } from './ui/tabs';
import { Progress } from './ui/progress';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from './ui/dialog';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from './ui/table';
import { TrendingUp, TrendingDown, Minus, Edit, Plus } from 'lucide-react';

interface GradesProps {
  userRole: string;
}

export function Grades({ userRole }: GradesProps) {
  const [selectedSemester, setSelectedSemester] = useState('current');
  const [isAddGradeOpen, setIsAddGradeOpen] = useState(false);

  const mockGrades = {
    student: [
      {
        course: 'MATH 251 - Calculus III',
        assignments: [
          { name: 'Homework 1', grade: 95, maxPoints: 100, weight: 10, date: '2024-02-15' },
          { name: 'Quiz 1', grade: 88, maxPoints: 100, weight: 15, date: '2024-02-22' },
          { name: 'Midterm Exam', grade: 92, maxPoints: 100, weight: 25, date: '2024-03-01' },
          { name: 'Homework 2', grade: 97, maxPoints: 100, weight: 10, date: '2024-03-08' }
        ],
        currentGrade: 91.5,
        letterGrade: 'A-',
        credits: 4,
        trend: 'up'
      },
      {
        course: 'PHYS 211 - University Physics I',
        assignments: [
          { name: 'Lab Report 1', grade: 85, maxPoints: 100, weight: 20, date: '2024-02-18' },
          { name: 'Problem Set 1', grade: 90, maxPoints: 100, weight: 15, date: '2024-02-25' },
          { name: 'Midterm Exam', grade: 88, maxPoints: 100, weight: 30, date: '2024-03-05' }
        ],
        currentGrade: 87.5,
        letterGrade: 'B+',
        credits: 4,
        trend: 'stable'
      },
      {
        course: 'CS 301 - Data Structures',
        assignments: [
          { name: 'Programming Assignment 1', grade: 98, maxPoints: 100, weight: 25, date: '2024-02-20' },
          { name: 'Quiz 1', grade: 92, maxPoints: 100, weight: 10, date: '2024-02-28' },
          { name: 'Programming Assignment 2', grade: 94, maxPoints: 100, weight: 25, date: '2024-03-10' }
        ],
        currentGrade: 95.2,
        letterGrade: 'A',
        credits: 3,
        trend: 'up'
      }
    ],
    teacher: {
      classes: [
        {
          name: 'Physics 101 - Section A',
          students: [
            { id: 1, name: 'John Smith', assignments: { homework1: 95, quiz1: 88, midterm: 92 }, average: 91.5 },
            { id: 2, name: 'Emma Wilson', assignments: { homework1: 87, quiz1: 94, midterm: 89 }, average: 89.8 },
            { id: 3, name: 'Michael Brown', assignments: { homework1: 92, quiz1: 85, midterm: 95 }, average: 91.2 },
            { id: 4, name: 'Sarah Davis', assignments: { homework1: 98, quiz1: 96, midterm: 97 }, average: 97.0 }
          ]
        },
        {
          name: 'Advanced Physics - Section B',
          students: [
            { id: 5, name: 'Alex Chen', assignments: { homework1: 89, quiz1: 92, midterm: 87 }, average: 89.2 },
            { id: 6, name: 'Lisa Johnson', assignments: { homework1: 95, quiz1: 88, midterm: 94 }, average: 92.5 }
          ]
        }
      ]
    }
  };

  const getGradeColor = (grade: number) => {
    if (grade >= 90) return 'text-green-600';
    if (grade >= 80) return 'text-blue-600';
    if (grade >= 70) return 'text-yellow-600';
    return 'text-red-600';
  };

  const getLetterGradeColor = (letter: string) => {
    if (letter.startsWith('A')) return 'bg-green-100 text-green-800';
    if (letter.startsWith('B')) return 'bg-blue-100 text-blue-800';
    if (letter.startsWith('C')) return 'bg-yellow-100 text-yellow-800';
    return 'bg-red-100 text-red-800';
  };

  const getTrendIcon = (trend: string) => {
    switch (trend) {
      case 'up':
        return <TrendingUp className="w-4 h-4 text-green-600" />;
      case 'down':
        return <TrendingDown className="w-4 h-4 text-red-600" />;
      default:
        return <Minus className="w-4 h-4 text-gray-600" />;
    }
  };

  const calculateGPA = () => {
    const courses = mockGrades.student;
    const totalPoints = courses.reduce((sum, course) => {
      const gradePoints = getGradePoints(course.letterGrade);
      return sum + (gradePoints * course.credits);
    }, 0);
    const totalCredits = courses.reduce((sum, course) => sum + course.credits, 0);
    return (totalPoints / totalCredits).toFixed(2);
  };

  const getGradePoints = (letterGrade: string) => {
    const gradeMap: { [key: string]: number } = {
      'A': 4.0, 'A-': 3.7, 'B+': 3.3, 'B': 3.0, 'B-': 2.7,
      'C+': 2.3, 'C': 2.0, 'C-': 1.7, 'D+': 1.3, 'D': 1.0, 'F': 0.0
    };
    return gradeMap[letterGrade] || 0.0;
  };

  const StudentView = () => (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-3xl font-bold">My Grades</h1>
          <p className="text-muted-foreground">Track your academic progress</p>
        </div>
        <Select value={selectedSemester} onValueChange={setSelectedSemester}>
          <SelectTrigger className="w-48">
            <SelectValue placeholder="Select semester" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="current">Spring 2024</SelectItem>
            <SelectItem value="fall2023">Fall 2023</SelectItem>
            <SelectItem value="spring2023">Spring 2023</SelectItem>
          </SelectContent>
        </Select>
      </div>

      {/* GPA Overview */}
      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">Current GPA</p>
              <p className="text-2xl font-bold text-primary">{calculateGPA()}</p>
            </div>
          </CardContent>
        </Card>
        
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">Total Credits</p>
              <p className="text-2xl font-bold">{mockGrades.student.reduce((sum, course) => sum + course.credits, 0)}</p>
            </div>
          </CardContent>
        </Card>
        
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">Courses</p>
              <p className="text-2xl font-bold">{mockGrades.student.length}</p>
            </div>
          </CardContent>
        </Card>
        
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">Avg Grade</p>
              <p className="text-2xl font-bold">
                {(mockGrades.student.reduce((sum, course) => sum + course.currentGrade, 0) / mockGrades.student.length).toFixed(1)}%
              </p>
            </div>
          </CardContent>
        </Card>
      </div>

      {/* Course Grades */}
      <div className="space-y-4">
        {mockGrades.student.map((course, index) => (
          <Card key={index}>
            <CardHeader>
              <div className="flex items-center justify-between">
                <CardTitle className="text-lg">{course.course}</CardTitle>
                <div className="flex items-center gap-2">
                  <Badge className={getLetterGradeColor(course.letterGrade)}>
                    {course.letterGrade}
                  </Badge>
                  <span className={`font-semibold ${getGradeColor(course.currentGrade)}`}>
                    {course.currentGrade}%
                  </span>
                  {getTrendIcon(course.trend)}
                </div>
              </div>
            </CardHeader>
            <CardContent>
              <div className="space-y-3">
                <div className="flex justify-between text-sm">
                  <span>Course Progress</span>
                  <span>{course.currentGrade}%</span>
                </div>
                <Progress value={course.currentGrade} className="h-2" />
                
                <div className="mt-4">
                  <h4 className="font-medium mb-2">Assignments</h4>
                  <div className="space-y-2">
                    {course.assignments.map((assignment, idx) => (
                      <div key={idx} className="flex items-center justify-between p-2 bg-muted rounded">
                        <div>
                          <p className="font-medium text-sm">{assignment.name}</p>
                          <p className="text-xs text-muted-foreground">
                            {new Date(assignment.date).toLocaleDateString()} • Weight: {assignment.weight}%
                          </p>
                        </div>
                        <div className="text-right">
                          <p className={`font-semibold ${getGradeColor(assignment.grade)}`}>
                            {assignment.grade}/{assignment.maxPoints}
                          </p>
                          <p className="text-xs text-muted-foreground">
                            {((assignment.grade / assignment.maxPoints) * 100).toFixed(1)}%
                          </p>
                        </div>
                      </div>
                    ))}
                  </div>
                </div>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );

  const TeacherView = () => (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-3xl font-bold">Grade Book</h1>
          <p className="text-muted-foreground">Manage student grades and assessments</p>
        </div>
        <Dialog open={isAddGradeOpen} onOpenChange={setIsAddGradeOpen}>
          <DialogTrigger asChild>
            <Button>
              <Plus className="w-4 h-4 mr-2" />
              Add Grade
            </Button>
          </DialogTrigger>
          <DialogContent>
            <DialogHeader>
              <DialogTitle>Add New Grade</DialogTitle>
            </DialogHeader>
            <div className="space-y-4">
              <div className="space-y-2">
                <Label htmlFor="student">Student</Label>
                <Select>
                  <SelectTrigger>
                    <SelectValue placeholder="Select student" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="john">John Smith</SelectItem>
                    <SelectItem value="emma">Emma Wilson</SelectItem>
                    <SelectItem value="michael">Michael Brown</SelectItem>
                  </SelectContent>
                </Select>
              </div>
              
              <div className="space-y-2">
                <Label htmlFor="assignment">Assignment</Label>
                <Input id="assignment" placeholder="Assignment name" />
              </div>
              
              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-2">
                  <Label htmlFor="grade">Grade</Label>
                  <Input id="grade" type="number" placeholder="85" />
                </div>
                <div className="space-y-2">
                  <Label htmlFor="maxPoints">Max Points</Label>
                  <Input id="maxPoints" type="number" placeholder="100" />
                </div>
              </div>
              
              <div className="flex justify-end gap-2">
                <Button variant="outline" onClick={() => setIsAddGradeOpen(false)}>
                  Cancel
                </Button>
                <Button onClick={() => setIsAddGradeOpen(false)}>
                  Add Grade
                </Button>
              </div>
            </div>
          </DialogContent>
        </Dialog>
      </div>

      <Tabs defaultValue="physics101" className="space-y-4">
        <TabsList>
          <TabsTrigger value="physics101">Physics 101 - Section A</TabsTrigger>
          <TabsTrigger value="advanced">Advanced Physics - Section B</TabsTrigger>
        </TabsList>
        
        <TabsContent value="physics101">
          <Card>
            <CardHeader>
              <CardTitle>Physics 101 - Section A (28 students)</CardTitle>
            </CardHeader>
            <CardContent>
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead>Student Name</TableHead>
                    <TableHead>Homework 1</TableHead>
                    <TableHead>Quiz 1</TableHead>
                    <TableHead>Midterm</TableHead>
                    <TableHead>Average</TableHead>
                    <TableHead>Actions</TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {mockGrades.teacher.classes[0].students.map((student) => (
                    <TableRow key={student.id}>
                      <TableCell className="font-medium">{student.name}</TableCell>
                      <TableCell className={getGradeColor(student.assignments.homework1)}>
                        {student.assignments.homework1}
                      </TableCell>
                      <TableCell className={getGradeColor(student.assignments.quiz1)}>
                        {student.assignments.quiz1}
                      </TableCell>
                      <TableCell className={getGradeColor(student.assignments.midterm)}>
                        {student.assignments.midterm}
                      </TableCell>
                      <TableCell>
                        <div className="flex items-center gap-2">
                          <span className={`font-semibold ${getGradeColor(student.average)}`}>
                            {student.average}%
                          </span>
                          <Badge className={getLetterGradeColor(student.average >= 90 ? 'A' : student.average >= 80 ? 'B' : 'C')}>
                            {student.average >= 90 ? 'A' : student.average >= 80 ? 'B' : 'C'}
                          </Badge>
                        </div>
                      </TableCell>
                      <TableCell>
                        <Button variant="ghost" size="sm">
                          <Edit className="w-4 h-4" />
                        </Button>
                      </TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </CardContent>
          </Card>
        </TabsContent>
        
        <TabsContent value="advanced">
          <Card>
            <CardHeader>
              <CardTitle>Advanced Physics - Section B (15 students)</CardTitle>
            </CardHeader>
            <CardContent>
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead>Student Name</TableHead>
                    <TableHead>Homework 1</TableHead>
                    <TableHead>Quiz 1</TableHead>
                    <TableHead>Midterm</TableHead>
                    <TableHead>Average</TableHead>
                    <TableHead>Actions</TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {mockGrades.teacher.classes[1].students.map((student) => (
                    <TableRow key={student.id}>
                      <TableCell className="font-medium">{student.name}</TableCell>
                      <TableCell className={getGradeColor(student.assignments.homework1)}>
                        {student.assignments.homework1}
                      </TableCell>
                      <TableCell className={getGradeColor(student.assignments.quiz1)}>
                        {student.assignments.quiz1}
                      </TableCell>
                      <TableCell className={getGradeColor(student.assignments.midterm)}>
                        {student.assignments.midterm}
                      </TableCell>
                      <TableCell>
                        <div className="flex items-center gap-2">
                          <span className={`font-semibold ${getGradeColor(student.average)}`}>
                            {student.average}%
                          </span>
                          <Badge className={getLetterGradeColor(student.average >= 90 ? 'A' : student.average >= 80 ? 'B' : 'C')}>
                            {student.average >= 90 ? 'A' : student.average >= 80 ? 'B' : 'C'}
                          </Badge>
                        </div>
                      </TableCell>
                      <TableCell>
                        <Button variant="ghost" size="sm">
                          <Edit className="w-4 h-4" />
                        </Button>
                      </TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </CardContent>
          </Card>
        </TabsContent>
      </Tabs>
    </div>
  );

  const AdminView = () => (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-3xl font-bold">Grade Analytics</h1>
          <p className="text-muted-foreground">School-wide academic performance overview</p>
        </div>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">School Average GPA</p>
              <p className="text-2xl font-bold text-primary">3.42</p>
            </div>
          </CardContent>
        </Card>
        
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">Honor Roll Students</p>
              <p className="text-2xl font-bold">187</p>
            </div>
          </CardContent>
        </Card>
        
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">At-Risk Students</p>
              <p className="text-2xl font-bold text-red-600">23</p>
            </div>
          </CardContent>
        </Card>
        
        <Card>
          <CardContent className="p-4">
            <div className="text-center">
              <p className="text-sm text-muted-foreground">Grade Submissions</p>
              <p className="text-2xl font-bold">94%</p>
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
              { dept: 'Mathematics', avgGpa: 3.45, students: 312, honorRoll: 45 },
              { dept: 'Science', avgGpa: 3.38, students: 298, honorRoll: 42 },
              { dept: 'English', avgGpa: 3.52, students: 285, honorRoll: 48 },
              { dept: 'History', avgGpa: 3.41, students: 267, honorRoll: 38 }
            ].map((dept, index) => (
              <div key={index} className="p-4 bg-muted rounded-lg">
                <div className="flex justify-between items-center mb-2">
                  <h4 className="font-medium">{dept.dept}</h4>
                  <span className="text-sm text-muted-foreground">{dept.students} students</span>
                </div>
                <div className="grid grid-cols-2 gap-4 text-sm">
                  <div>
                    <p className="text-muted-foreground">Average GPA</p>
                    <p className="font-semibold text-lg">{dept.avgGpa}</p>
                  </div>
                  <div>
                    <p className="text-muted-foreground">Honor Roll</p>
                    <p className="font-semibold text-lg">{dept.honorRoll} students</p>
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