import React, { useState } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { cn } from './ui/utils';
import { Button } from './ui/button';
import { Avatar, AvatarFallback, AvatarImage } from './ui/avatar';
import { Badge } from './ui/badge';
import {
  Home,
  User,
  BookOpen,
  Calendar,
  MessageSquare,
  GraduationCap,
  ClipboardList,
  BarChart3,
  Settings,
  LogOut,
  ChevronDown,
  Sparkles
} from 'lucide-react';

interface SidebarProps {
  userRole: string;
  activeView: string;
  onViewChange: (view: string) => void;
  currentUser: any;
}

export function Sidebar({ userRole, activeView, onViewChange, currentUser }: SidebarProps) {
  const [isExpanded, setIsExpanded] = useState(true);

  const getMenuItems = () => {
    const baseItems = [
      { id: 'dashboard', label: 'Dashboard', icon: Home, notification: 0 },
      { id: 'profile', label: 'Profile', icon: User, notification: 0 },
      { id: 'calendar', label: 'Calendar', icon: Calendar, notification: 3 },
      { id: 'messages', label: 'Messages', icon: MessageSquare, notification: 5 },
    ];

    const roleSpecificItems = {
      student: [
        { id: 'assignments', label: 'Assignments', icon: BookOpen, notification: 2 },
        { id: 'grades', label: 'My Grades', icon: BarChart3, notification: 1 },
      ],
      teacher: [
        { id: 'assignments', label: 'Assignments', icon: BookOpen, notification: 8 },
        { id: 'grades', label: 'Grade Book', icon: BarChart3, notification: 0 },
        { id: 'attendance', label: 'Attendance', icon: ClipboardList, notification: 0 },
      ],
      admin: [
        { id: 'assignments', label: 'Assignments', icon: BookOpen, notification: 12 },
        { id: 'grades', label: 'All Grades', icon: BarChart3, notification: 0 },
        { id: 'attendance', label: 'Attendance', icon: ClipboardList, notification: 0 },
      ]
    };

    return [...baseItems, ...roleSpecificItems[userRole as keyof typeof roleSpecificItems]];
  };

  const getRoleBadgeColor = () => {
    switch (userRole) {
      case 'student':
        return 'from-blue-500 to-blue-600';
      case 'teacher':
        return 'from-green-500 to-green-600';
      case 'admin':
        return 'from-purple-500 to-purple-600';
      default:
        return 'from-gray-500 to-gray-600';
    }
  };

  const menuItems = getMenuItems();

  const sidebarVariants = {
    expanded: { width: 280 },
    collapsed: { width: 80 }
  };

  const itemVariants = {
    hidden: { opacity: 0, x: -20 },
    visible: (index: number) => ({
      opacity: 1,
      x: 0,
      transition: {
        delay: index * 0.1,
        duration: 0.3,
        ease: 'easeOut'
      }
    })
  };

  return (
    <motion.div
      variants={sidebarVariants}
      animate={isExpanded ? 'expanded' : 'collapsed'}
      className="bg-card border-r border-border flex flex-col relative overflow-hidden"
      transition={{ duration: 0.3, ease: 'easeInOut' }}
    >
      {/* Background gradient */}
      <div className="absolute inset-0 bg-gradient-to-b from-primary/5 via-transparent to-secondary/5 pointer-events-none" />
      
      {/* Logo Section */}
      <motion.div 
        className="p-6 border-b border-border relative z-10"
        whileHover={{ scale: 1.02 }}
      >
        <div className="flex items-center gap-3">
          <motion.div
            className="w-12 h-12 bg-gradient-primary rounded-xl flex items-center justify-center shadow-lg"
            whileHover={{ 
              scale: 1.1,
              rotate: 5,
              boxShadow: '0 0 20px rgba(99, 102, 241, 0.4)'
            }}
            whileTap={{ scale: 0.95 }}
          >
            <GraduationCap className="w-6 h-6 text-white" />
          </motion.div>
          
          <AnimatePresence>
            {isExpanded && (
              <motion.div
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                exit={{ opacity: 0, x: -20 }}
                transition={{ duration: 0.2 }}
              >
                <h1 className="text-xl font-bold text-gradient">EduPortal</h1>
                <p className="text-xs text-muted-foreground">School Management</p>
              </motion.div>
            )}
          </AnimatePresence>
        </div>
      </motion.div>

      {/* User Info */}
      <motion.div 
        className="p-4 border-b border-border relative z-10"
        whileHover={{ backgroundColor: 'rgba(99, 102, 241, 0.05)' }}
      >
        <div className="flex items-center gap-3">
          <motion.div whileHover={{ scale: 1.1 }}>
            <Avatar className="w-12 h-12 ring-2 ring-primary/20">
              <AvatarImage src={currentUser?.avatar} />
              <AvatarFallback className="bg-gradient-primary text-white">
                {currentUser?.name?.charAt(0)}
              </AvatarFallback>
            </Avatar>
          </motion.div>
          
          <AnimatePresence>
            {isExpanded && (
              <motion.div
                className="flex-1 min-w-0"
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                exit={{ opacity: 0, x: -20 }}
                transition={{ duration: 0.2 }}
              >
                <p className="font-medium truncate">{currentUser?.name}</p>
                <motion.div
                  whileHover={{ scale: 1.05 }}
                  className={`inline-block bg-gradient-to-r ${getRoleBadgeColor()} text-white text-xs px-2 py-1 rounded-full mt-1`}
                >
                  {userRole.charAt(0).toUpperCase() + userRole.slice(1)}
                </motion.div>
              </motion.div>
            )}
          </AnimatePresence>
          
          <motion.button
            onClick={() => setIsExpanded(!isExpanded)}
            className="p-1 rounded-lg hover:bg-muted/50"
            whileHover={{ scale: 1.1 }}
            whileTap={{ scale: 0.9 }}
          >
            <motion.div
              animate={{ rotate: isExpanded ? 0 : 180 }}
              transition={{ duration: 0.3 }}
            >
              <ChevronDown className="w-4 h-4" />
            </motion.div>
          </motion.button>
        </div>
      </motion.div>

      {/* Navigation */}
      <nav className="flex-1 p-4 space-y-2 relative z-10">
        {menuItems.map((item, index) => {
          const Icon = item.icon;
          const isActive = activeView === item.id;
          
          return (
            <motion.div
              key={item.id}
              variants={itemVariants}
              initial="hidden"
              animate="visible"
              custom={index}
            >
              <motion.div
                whileHover={{ scale: 1.02, x: 4 }}
                whileTap={{ scale: 0.98 }}
              >
                <Button
                  variant={isActive ? "default" : "ghost"}
                  className={cn(
                    "w-full justify-start gap-3 relative overflow-hidden transition-all duration-300",
                    isActive && "bg-gradient-primary text-white shadow-lg hover:bg-gradient-primary",
                    !isActive && "hover:bg-muted/70 hover:text-foreground"
                  )}
                  onClick={() => onViewChange(item.id)}
                >
                  {/* Active indicator */}
                  {isActive && (
                    <motion.div
                      className="absolute left-0 top-0 bottom-0 w-1 bg-white/30"
                      layoutId="activeIndicator"
                      transition={{ type: 'spring', stiffness: 400, damping: 30 }}
                    />
                  )}
                  
                  <motion.div
                    whileHover={{ rotate: isActive ? 0 : 5 }}
                    transition={{ duration: 0.2 }}
                  >
                    <Icon className="w-5 h-5 flex-shrink-0" />
                  </motion.div>
                  
                  <AnimatePresence>
                    {isExpanded && (
                      <motion.span
                        initial={{ opacity: 0, x: -10 }}
                        animate={{ opacity: 1, x: 0 }}
                        exit={{ opacity: 0, x: -10 }}
                        className="flex-1 text-left"
                      >
                        {item.label}
                      </motion.span>
                    )}
                  </AnimatePresence>
                  
                  {/* Notification badge */}
                  {item.notification > 0 && (
                    <motion.div
                      initial={{ scale: 0 }}
                      animate={{ scale: 1 }}
                      whileHover={{ scale: 1.1 }}
                      className="w-5 h-5 bg-red-500 text-white text-xs rounded-full flex items-center justify-center font-medium"
                    >
                      {item.notification > 9 ? '9+' : item.notification}
                    </motion.div>
                  )}
                  
                  {/* Hover effect */}
                  <motion.div
                    className="absolute inset-0 bg-white/10 opacity-0"
                    whileHover={{ opacity: 1 }}
                    transition={{ duration: 0.2 }}
                  />
                </Button>
              </motion.div>
            </motion.div>
          );
        })}
      </nav>

      {/* Footer */}
      <motion.div 
        className="p-4 border-t border-border space-y-2 relative z-10"
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.5 }}
      >
        <motion.div whileHover={{ scale: 1.02 }}>
          <Button variant="ghost" className="w-full justify-start gap-3 hover:bg-muted/70">
            <Settings className="w-5 h-5" />
            <AnimatePresence>
              {isExpanded && (
                <motion.span
                  initial={{ opacity: 0, x: -10 }}
                  animate={{ opacity: 1, x: 0 }}
                  exit={{ opacity: 0, x: -10 }}
                >
                  Settings
                </motion.span>
              )}
            </AnimatePresence>
          </Button>
        </motion.div>
        
        <motion.div whileHover={{ scale: 1.02 }}>
          <Button variant="ghost" className="w-full justify-start gap-3 text-destructive hover:bg-destructive/10 hover:text-destructive">
            <LogOut className="w-5 h-5" />
            <AnimatePresence>
              {isExpanded && (
                <motion.span
                  initial={{ opacity: 0, x: -10 }}
                  animate={{ opacity: 1, x: 0 }}
                  exit={{ opacity: 0, x: -10 }}
                >
                  Sign Out
                </motion.span>
              )}
            </AnimatePresence>
          </Button>
        </motion.div>
      </motion.div>

      {/* Decorative elements */}
      <motion.div
        className="absolute top-32 right-4 w-2 h-2 bg-primary/30 rounded-full"
        animate={{
          scale: [1, 1.5, 1],
          opacity: [0.3, 0.8, 0.3],
        }}
        transition={{
          duration: 2,
          repeat: Infinity,
          ease: 'easeInOut',
        }}
      />
      
      <motion.div
        className="absolute bottom-32 right-6 w-1 h-1 bg-secondary/40 rounded-full"
        animate={{
          scale: [1, 2, 1],
          opacity: [0.2, 0.6, 0.2],
        }}
        transition={{
          duration: 3,
          repeat: Infinity,
          ease: 'easeInOut',
          delay: 1,
        }}
      />
    </motion.div>
  );
}