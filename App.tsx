import React, { useState, useEffect } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { Sidebar } from './components/Sidebar';
import { Dashboard } from './components/Dashboard';
import { UserProfile } from './components/UserProfile';
import { Assignments } from './components/Assignments';
import { Calendar } from './components/Calendar';
import { Messages } from './components/Messages';
import { Grades } from './components/Grades';
import { Attendance } from './components/Attendance';
import { LoginForm } from './components/LoginForm';
import { LoadingScreen } from './components/LoadingScreen';

export default function App() {
  const [currentUser, setCurrentUser] = useState(null);
  const [activeView, setActiveView] = useState('dashboard');
  const [userRole, setUserRole] = useState('student');
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    // Simulate app initialization
    const timer = setTimeout(() => {
      setIsLoading(false);
    }, 2000);
    return () => clearTimeout(timer);
  }, []);

  const renderContent = () => {
    const components = {
      dashboard: Dashboard,
      profile: UserProfile,
      assignments: Assignments,
      calendar: Calendar,
      messages: Messages,
      grades: Grades,
      attendance: Attendance,
    };

    const Component = components[activeView] || Dashboard;
    return <Component userRole={userRole} />;
  };

  const pageVariants = {
    initial: {
      opacity: 0,
      x: 20,
      scale: 0.98,
    },
    in: {
      opacity: 1,
      x: 0,
      scale: 1,
    },
    out: {
      opacity: 0,
      x: -20,
      scale: 0.98,
    },
  };

  const pageTransition = {
    type: 'tween',
    ease: 'anticipate',
    duration: 0.4,
  };

  if (isLoading) {
    return <LoadingScreen />;
  }

  if (!currentUser) {
    return (
      <motion.div
        initial={{ opacity: 0, scale: 0.9 }}
        animate={{ opacity: 1, scale: 1 }}
        transition={{ duration: 0.5, ease: 'easeOut' }}
      >
        <LoginForm onLogin={setCurrentUser} onRoleSelect={setUserRole} />
      </motion.div>
    );
  }

  return (
    <motion.div 
      className="flex h-screen bg-background overflow-hidden"
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      transition={{ duration: 0.3 }}
    >
      <Sidebar 
        userRole={userRole} 
        activeView={activeView} 
        onViewChange={setActiveView}
        currentUser={currentUser}
      />
      
      <main className="flex-1 overflow-hidden relative">
        <div className="absolute inset-0 bg-gradient-to-br from-primary/5 via-transparent to-secondary/5 pointer-events-none" />
        
        <AnimatePresence mode="wait">
          <motion.div
            key={activeView}
            initial="initial"
            animate="in"
            exit="out"
            variants={pageVariants}
            transition={pageTransition}
            className="h-full overflow-auto relative z-10"
          >
            {renderContent()}
          </motion.div>
        </AnimatePresence>
        
        {/* Floating elements for visual appeal */}
        <div className="absolute top-20 right-20 w-32 h-32 bg-gradient-to-r from-primary/10 to-secondary/10 rounded-full blur-3xl animate-float pointer-events-none" />
        <div className="absolute bottom-20 left-20 w-24 h-24 bg-gradient-to-r from-accent/20 to-primary/20 rounded-full blur-2xl animate-float pointer-events-none" style={{ animationDelay: '3s' }} />
      </main>
    </motion.div>
  );
}