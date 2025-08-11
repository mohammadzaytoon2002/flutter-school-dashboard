import React, { useState, useEffect } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Badge } from './ui/badge';
import { Progress } from './ui/progress';
import { Button } from './ui/button';
import {
  BookOpen,
  Calendar,
  MessageSquare,
  TrendingUp,
  Users,
  ClipboardCheck,
  Award,
  Clock,
  Zap,
  Target,
  Star,
  Activity
} from 'lucide-react';

interface DashboardProps {
  userRole: string;
}

export function Dashboard({ userRole }: DashboardProps) {
  const [animatedValues, setAnimatedValues] = useState({
    courses: 0,
    tasks: 0,
    grade: 0,
    attendance: 0
  });

  useEffect(() => {
    // Animate numbers on mount
    const targetValues = {
      courses: 6,
      tasks: 3,
      grade: 91,
      attendance: 94
    };

    const duration = 1500;
    const steps = 60;
    const stepDelay = duration / steps;

    let step = 0;
    const interval = setInterval(() => {
      step++;
      const progress = step / steps;
      const easeProgress = 1 - Math.cos((progress * Math.PI) / 2); // Ease out

      setAnimatedValues({
        courses: Math.round(targetValues.courses * easeProgress),
        tasks: Math.round(targetValues.tasks * easeProgress),
        grade: Math.round(targetValues.grade * easeProgress),
        attendance: Math.round(targetValues.attendance * easeProgress)
      });

      if (step >= steps) {
        clearInterval(interval);
      }
    }, stepDelay);

    return () => clearInterval(interval);
  }, []);

  const getGreeting = () => {
    const hour = new Date().getHours();
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  };

  const getUserName = () => {
    switch (userRole) {
      case 'student':
        return 'John';
      case 'teacher':
        return 'Dr. Johnson';
      case 'admin':
        return 'Admin';
      default:
        return 'User';
    }
  };

  const containerVariants = {
    hidden: { opacity: 0 },
    visible: {
      opacity: 1,
      transition: {
        staggerChildren: 0.1,
        delayChildren: 0.2
      }
    }
  };

  const cardVariants = {
    hidden: { 
      opacity: 0, 
      y: 20,
      scale: 0.95
    },
    visible: {
      opacity: 1,
      y: 0,
      scale: 1,
      transition: {
        duration: 0.5,
        ease: 'easeOut'
      }
    }
  };

  const StatCard = ({ icon: Icon, label, value, color, gradient, delay = 0 }) => (
    <motion.div
      variants={cardVariants}
      whileHover={{ 
        scale: 1.05, 
        rotateY: 5,
        transition: { duration: 0.2 }
      }}
      whileTap={{ scale: 0.95 }}
    >
      <Card className="interactive-card glassmorphism border-0 shadow-lg relative overflow-hidden">
        <div className={`absolute inset-0 bg-gradient-to-r ${gradient} opacity-5`} />
        <CardContent className="p-6 relative z-10">
          <div className="flex items-center gap-4">
            <motion.div
              className={`w-14 h-14 ${color} rounded-xl flex items-center justify-center shadow-lg`}
              whileHover={{ 
                scale: 1.1,
                rotate: 5,
                boxShadow: '0 8px 25px rgba(0,0,0,0.15)'
              }}
              animate={{
                scale: [1, 1.05, 1],
              }}
              transition={{
                duration: 2,
                repeat: Infinity,
                delay: delay,
                ease: 'easeInOut'
              }}
            >
              <Icon className="w-7 h-7 text-white" />
            </motion.div>
            <div className="flex-1">
              <p className="text-sm text-muted-foreground font-medium">{label}</p>
              <motion.p 
                className="text-3xl font-bold text-foreground"
                animate={{ scale: [1, 1.1, 1] }}
                transition={{ 
                  duration: 0.3, 
                  delay: delay + 0.5,
                  ease: 'easeOut'
                }}
              >
                {typeof value === 'number' && value > 50 ? `${value}%` : value}
              </motion.p>
            </div>
          </div>
        </CardContent>
        
        {/* Animated border */}
        <div className="absolute inset-0 rounded-lg bg-gradient-to-r from-transparent via-primary/20 to-transparent opacity-0 hover:opacity-100 transition-opacity duration-300" 
             style={{ 
               background: 'linear-gradient(90deg, transparent, rgba(99,102,241,0.3), transparent)',
               backgroundSize: '200% 100%',
               animation: 'gradientMove 2s linear infinite'
             }} />
      </Card>
    </motion.div>
  );

  const getStudentDashboard = () => (
    <motion.div 
      className="p-6 space-y-8"
      variants={containerVariants}
      initial="hidden"
      animate="visible"
    >
      {/* Header */}
      <motion.div 
        variants={cardVariants}
        className="relative"
      >
        <div className="absolute inset-0 bg-gradient-to-r from-primary/10 via-secondary/5 to-accent/10 rounded-2xl blur-3xl" />
        <div className="relative z-10">
          <motion.h1 
            className="text-4xl font-bold text-gradient animate-gradient mb-2"
            animate={{
              backgroundPosition: ['0% 50%', '100% 50%', '0% 50%'],
            }}
            transition={{
              duration: 3,
              repeat: Infinity,
              ease: 'linear'
            }}
          >
            {getGreeting()}, {getUserName()}! 
            <motion.span
              animate={{ rotate: [0, 14, -8, 14, -4, 10, 0] }}
              transition={{ delay: 1, duration: 2, ease: 'easeInOut' }}
              className="inline-block ml-2"
            >
              👋
            </motion.span>
          </motion.h1>
          <p className="text-lg text-muted-foreground">
            Ready to conquer your academic goals today?
          </p>
        </div>
      </motion.div>

      {/* Quick Stats */}
      <motion.div 
        className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6"
        variants={containerVariants}
      >
        <StatCard
          icon={BookOpen}
          label="Active Courses"
          value={animatedValues.courses}
          color="bg-gradient-to-r from-blue-500 to-blue-600"
          gradient="from-blue-500 to-blue-600"
          delay={0}
        />
        <StatCard
          icon={Clock}
          label="Pending Tasks"
          value={animatedValues.tasks}
          color="bg-gradient-to-r from-orange-500 to-orange-600"
          gradient="from-orange-500 to-orange-600"
          delay={0.2}
        />
        <StatCard
          icon={Award}
          label="Average Grade"
          value={`${animatedValues.grade}%`}
          color="bg-gradient-to-r from-green-500 to-green-600"
          gradient="from-green-500 to-green-600"
          delay={0.4}
        />
        <StatCard
          icon={TrendingUp}
          label="Attendance"
          value={animatedValues.attendance}
          color="bg-gradient-to-r from-purple-500 to-purple-600"
          gradient="from-purple-500 to-purple-600"
          delay={0.6}
        />
      </motion.div>

      {/* Main Content */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
        {/* Upcoming Assignments */}
        <motion.div variants={cardVariants}>
          <Card className="interactive-card glassmorphism border-0 shadow-xl h-full">
            <CardHeader className="border-b border-border/50">
              <div className="flex items-center gap-3">
                <motion.div
                  className="w-10 h-10 bg-gradient-to-r from-red-500 to-pink-500 rounded-lg flex items-center justify-center"
                  whileHover={{ scale: 1.1, rotate: 5 }}
                >
                  <Zap className="w-5 h-5 text-white" />
                </motion.div>
                <CardTitle className="text-xl">Urgent Assignments</CardTitle>
              </div>
            </CardHeader>
            <CardContent className="p-6 space-y-4">
              {[
                { subject: 'Mathematics', task: 'Calculus Problem Set', due: 'Tomorrow', priority: 'high', progress: 60 },
                { subject: 'Physics', task: 'Lab Report #3', due: 'Friday', priority: 'medium', progress: 30 },
                { subject: 'Chemistry', task: 'Molecular Structure Essay', due: 'Next Week', priority: 'low', progress: 80 }
              ].map((assignment, index) => (
                <motion.div
                  key={index}
                  initial={{ opacity: 0, x: -20 }}
                  animate={{ opacity: 1, x: 0 }}
                  transition={{ delay: 0.8 + index * 0.1 }}
                  whileHover={{ 
                    scale: 1.02, 
                    x: 4,
                    transition: { duration: 0.2 }
                  }}
                  className="p-4 bg-gradient-to-r from-muted/50 to-muted/30 rounded-xl border border-border/30 cursor-pointer"
                >
                  <div className="flex items-center justify-between mb-3">
                    <div>
                      <p className="font-semibold text-foreground">{assignment.task}</p>
                      <p className="text-sm text-muted-foreground">{assignment.subject}</p>
                    </div>
                    <Badge 
                      variant={assignment.priority === 'high' ? 'destructive' : assignment.priority === 'medium' ? 'default' : 'secondary'}
                      className="shrink-0"
                    >
                      Due {assignment.due}
                    </Badge>
                  </div>
                  <div className="space-y-2">
                    <div className="flex justify-between text-sm">
                      <span className="text-muted-foreground">Progress</span>
                      <span className="font-medium">{assignment.progress}%</span>
                    </div>
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: '100%' }}
                      transition={{ delay: 1 + index * 0.1, duration: 0.8 }}
                      className="w-full bg-muted rounded-full h-2 overflow-hidden"
                    >
                      <motion.div
                        className={`h-full rounded-full ${assignment.priority === 'high' ? 'bg-gradient-to-r from-red-500 to-red-600' : 
                          assignment.priority === 'medium' ? 'bg-gradient-to-r from-yellow-500 to-yellow-600' : 
                          'bg-gradient-to-r from-green-500 to-green-600'}`}
                        initial={{ width: '0%' }}
                        animate={{ width: `${assignment.progress}%` }}
                        transition={{ delay: 1.2 + index * 0.1, duration: 1, ease: 'easeOut' }}
                      />
                    </motion.div>
                  </div>
                </motion.div>
              ))}
            </CardContent>
          </Card>
        </motion.div>

        {/* Recent Achievements */}
        <motion.div variants={cardVariants}>
          <Card className="interactive-card glassmorphism border-0 shadow-xl h-full">
            <CardHeader className="border-b border-border/50">
              <div className="flex items-center gap-3">
                <motion.div
                  className="w-10 h-10 bg-gradient-to-r from-yellow-500 to-yellow-600 rounded-lg flex items-center justify-center"
                  whileHover={{ scale: 1.1, rotate: -5 }}
                  animate={{
                    boxShadow: [
                      '0 0 0 0 rgba(245, 158, 11, 0.4)',
                      '0 0 0 10px rgba(245, 158, 11, 0)',
                      '0 0 0 0 rgba(245, 158, 11, 0)'
                    ]
                  }}
                  transition={{
                    duration: 2,
                    repeat: Infinity,
                    ease: 'easeInOut'
                  }}
                >
                  <Star className="w-5 h-5 text-white" />
                </motion.div>
                <CardTitle className="text-xl">Recent Achievements</CardTitle>
              </div>
            </CardHeader>
            <CardContent className="p-6 space-y-4">
              {[
                { subject: 'English Literature', achievement: 'Perfect Essay Score', grade: 'A+', points: '100/100', date: '2 days ago' },
                { subject: 'History', achievement: 'Outstanding Project', grade: 'A', points: '95/100', date: '1 week ago' },
                { subject: 'Biology', achievement: 'Quiz Champion', grade: 'A', points: '98/100', date: '2 weeks ago' }
              ].map((achievement, index) => (
                <motion.div
                  key={index}
                  initial={{ opacity: 0, scale: 0.8 }}
                  animate={{ opacity: 1, scale: 1 }}
                  transition={{ delay: 0.8 + index * 0.15 }}
                  whileHover={{ 
                    scale: 1.03,
                    rotateY: 5,
                    transition: { duration: 0.2 }
                  }}
                  className="p-4 bg-gradient-to-r from-green-50 to-emerald-50 dark:from-green-900/20 dark:to-emerald-900/20 rounded-xl border border-green-200/50 dark:border-green-800/50 relative overflow-hidden"
                >
                  <motion.div
                    className="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-green-500 to-emerald-500"
                    initial={{ width: '0%' }}
                    animate={{ width: '100%' }}
                    transition={{ delay: 1 + index * 0.1, duration: 0.8 }}
                  />
                  <div className="flex items-center justify-between">
                    <div className="flex-1">
                      <p className="font-semibold text-green-800 dark:text-green-200">{achievement.achievement}</p>
                      <p className="text-sm text-green-600 dark:text-green-400">{achievement.subject}</p>
                      <p className="text-xs text-muted-foreground mt-1">{achievement.date}</p>
                    </div>
                    <div className="text-right">
                      <motion.p 
                        className="text-2xl font-bold text-green-700 dark:text-green-300"
                        animate={{ scale: [1, 1.1, 1] }}
                        transition={{ delay: 1.2 + index * 0.1, duration: 0.5 }}
                      >
                        {achievement.grade}
                      </motion.p>
                      <p className="text-sm text-green-600 dark:text-green-400">{achievement.points}</p>
                    </div>
                  </div>
                </motion.div>
              ))}
              
              <motion.div
                initial={{ opacity: 0, y: 20 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 1.5 }}
                className="text-center mt-6"
              >
                <Button className="bg-gradient-to-r from-green-500 to-emerald-600 hover:from-green-600 hover:to-emerald-700 text-white border-0 shadow-lg hover-glow">
                  <Target className="w-4 h-4 mr-2" />
                  View All Achievements
                </Button>
              </motion.div>
            </CardContent>
          </Card>
        </motion.div>
      </div>
    </motion.div>
  );

  // Similar implementations for teacher and admin views would follow the same pattern
  // For brevity, I'm showing the student view as an example

  switch (userRole) {
    case 'student':
      return getStudentDashboard();
    case 'teacher':
      return getStudentDashboard(); // Placeholder - would implement teacher-specific dashboard
    case 'admin':
      return getStudentDashboard(); // Placeholder - would implement admin-specific dashboard
    default:
      return getStudentDashboard();
  }
}