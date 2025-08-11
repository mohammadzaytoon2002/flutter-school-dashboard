import React, { useState } from 'react';
import { motion } from 'motion/react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Button } from './ui/button';
import { Input } from './ui/input';
import { Label } from './ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { GraduationCap, BookOpen, Shield, Eye, EyeOff, Sparkles } from 'lucide-react';

interface LoginFormProps {
  onLogin: (user: any) => void;
  onRoleSelect: (role: string) => void;
}

export function LoginForm({ onLogin, onRoleSelect }: LoginFormProps) {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [selectedRole, setSelectedRole] = useState('student');
  const [showPassword, setShowPassword] = useState(false);
  const [isLoading, setIsLoading] = useState(false);

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsLoading(true);
    
    // Simulate loading
    await new Promise(resolve => setTimeout(resolve, 1500));
    
    const mockUser = {
      id: 1,
      name: selectedRole === 'student' ? 'John Smith' : selectedRole === 'teacher' ? 'Dr. Sarah Johnson' : 'Admin User',
      email: email,
      role: selectedRole,
      avatar: `https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face`
    };
    
    onRoleSelect(selectedRole);
    onLogin(mockUser);
  };

  const getRoleIcon = (role: string) => {
    switch (role) {
      case 'student':
        return <GraduationCap className="w-5 h-5" />;
      case 'teacher':
        return <BookOpen className="w-5 h-5" />;
      case 'admin':
        return <Shield className="w-5 h-5" />;
      default:
        return <GraduationCap className="w-5 h-5" />;
    }
  };

  const getRoleGradient = (role: string) => {
    switch (role) {
      case 'student':
        return 'from-blue-500 to-purple-600';
      case 'teacher':
        return 'from-green-500 to-teal-600';
      case 'admin':
        return 'from-purple-500 to-pink-600';
      default:
        return 'from-blue-500 to-purple-600';
    }
  };

  const containerVariants = {
    hidden: { opacity: 0, scale: 0.8 },
    visible: {
      opacity: 1,
      scale: 1,
      transition: {
        duration: 0.5,
        ease: 'easeOut',
        staggerChildren: 0.1,
      },
    },
  };

  const itemVariants = {
    hidden: { opacity: 0, y: 20 },
    visible: {
      opacity: 1,
      y: 0,
      transition: { duration: 0.5, ease: 'easeOut' },
    },
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-primary/10 via-background to-secondary/10 p-4 relative overflow-hidden">
      {/* Animated background elements */}
      <div className="absolute inset-0 overflow-hidden">
        <motion.div
          className="absolute top-1/4 -left-1/4 w-96 h-96 bg-gradient-to-r from-primary/20 to-secondary/20 rounded-full blur-3xl"
          animate={{
            x: [0, 100, 0],
            y: [0, -50, 0],
            scale: [1, 1.1, 1],
          }}
          transition={{
            duration: 8,
            repeat: Infinity,
            ease: 'easeInOut',
          }}
        />
        <motion.div
          className="absolute bottom-1/4 -right-1/4 w-80 h-80 bg-gradient-to-r from-accent/30 to-primary/30 rounded-full blur-2xl"
          animate={{
            x: [0, -80, 0],
            y: [0, 60, 0],
            scale: [1.1, 1, 1.1],
          }}
          transition={{
            duration: 6,
            repeat: Infinity,
            ease: 'easeInOut',
            delay: 2,
          }}
        />
        
        {/* Floating icons */}
        {[...Array(6)].map((_, i) => (
          <motion.div
            key={i}
            className="absolute"
            style={{
              left: `${Math.random() * 100}%`,
              top: `${Math.random() * 100}%`,
            }}
            animate={{
              y: [0, -20, 0],
              rotate: [0, 180, 360],
              opacity: [0.3, 0.6, 0.3],
            }}
            transition={{
              duration: 4 + Math.random() * 2,
              repeat: Infinity,
              delay: Math.random() * 2,
            }}
          >
            <Sparkles className="w-4 h-4 text-primary/40" />
          </motion.div>
        ))}
      </div>

      <motion.div
        variants={containerVariants}
        initial="hidden"
        animate="visible"
        className="w-full max-w-md relative z-10"
      >
        <Card className="glassmorphism border-0 shadow-2xl hover-glow">
          <CardHeader className="text-center space-y-4">
            <motion.div variants={itemVariants}>
              <motion.div
                className={`w-20 h-20 bg-gradient-to-r ${getRoleGradient(selectedRole)} rounded-2xl flex items-center justify-center mx-auto shadow-lg`}
                whileHover={{ scale: 1.1, rotate: 5 }}
                whileTap={{ scale: 0.95 }}
                transition={{ type: 'spring', stiffness: 400, damping: 17 }}
              >
                <motion.div
                  key={selectedRole}
                  initial={{ rotate: -180, opacity: 0 }}
                  animate={{ rotate: 0, opacity: 1 }}
                  transition={{ duration: 0.3 }}
                  className="text-white"
                >
                  {getRoleIcon(selectedRole)}
                </motion.div>
              </motion.div>
            </motion.div>
            
            <motion.div variants={itemVariants}>
              <CardTitle className="text-3xl font-bold text-gradient animate-gradient">
                EduPortal
              </CardTitle>
              <p className="text-muted-foreground">
                Welcome to the future of education
              </p>
            </motion.div>
          </CardHeader>
          
          <CardContent className="space-y-6">
            <motion.form onSubmit={handleLogin} className="space-y-5">
              <motion.div variants={itemVariants} className="space-y-2">
                <Label htmlFor="role">Choose Your Role</Label>
                <Select value={selectedRole} onValueChange={setSelectedRole}>
                  <SelectTrigger className="hover-lift glassmorphism">
                    <SelectValue placeholder="Select your role" />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="student">
                      <motion.div
                        className="flex items-center gap-3 py-2"
                        whileHover={{ x: 5 }}
                      >
                        <GraduationCap className="w-4 h-4 text-blue-500" />
                        <span>Student</span>
                      </motion.div>
                    </SelectItem>
                    <SelectItem value="teacher">
                      <motion.div
                        className="flex items-center gap-3 py-2"
                        whileHover={{ x: 5 }}
                      >
                        <BookOpen className="w-4 h-4 text-green-500" />
                        <span>Teacher</span>
                      </motion.div>
                    </SelectItem>
                    <SelectItem value="admin">
                      <motion.div
                        className="flex items-center gap-3 py-2"
                        whileHover={{ x: 5 }}
                      >
                        <Shield className="w-4 h-4 text-purple-500" />
                        <span>Administrator</span>
                      </motion.div>
                    </SelectItem>
                  </SelectContent>
                </Select>
              </motion.div>
              
              <motion.div variants={itemVariants} className="space-y-2">
                <Label htmlFor="email">Email Address</Label>
                <motion.div whileFocus={{ scale: 1.02 }}>
                  <Input
                    id="email"
                    type="email"
                    placeholder="Enter your email"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    className="hover-lift glassmorphism"
                    required
                  />
                </motion.div>
              </motion.div>
              
              <motion.div variants={itemVariants} className="space-y-2">
                <Label htmlFor="password">Password</Label>
                <motion.div className="relative" whileFocus={{ scale: 1.02 }}>
                  <Input
                    id="password"
                    type={showPassword ? 'text' : 'password'}
                    placeholder="Enter your password"
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    className="hover-lift glassmorphism pr-12"
                    required
                  />
                  <motion.button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    className="absolute right-3 top-1/2 transform -translate-y-1/2 text-muted-foreground hover:text-foreground"
                    whileHover={{ scale: 1.1 }}
                    whileTap={{ scale: 0.9 }}
                  >
                    {showPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
                  </motion.button>
                </motion.div>
              </motion.div>
              
              <motion.div variants={itemVariants}>
                <Button
                  type="submit"
                  className={`w-full bg-gradient-to-r ${getRoleGradient(selectedRole)} border-0 hover-glow text-white relative overflow-hidden`}
                  disabled={isLoading}
                >
                  <motion.div
                    className="flex items-center gap-3 relative z-10"
                    whileHover={{ scale: 1.05 }}
                    whileTap={{ scale: 0.95 }}
                  >
                    {isLoading ? (
                      <div className="loading-dots">
                        <div></div>
                        <div></div>
                        <div></div>
                      </div>
                    ) : (
                      <>
                        {getRoleIcon(selectedRole)}
                        <span>Sign In as {selectedRole.charAt(0).toUpperCase() + selectedRole.slice(1)}</span>
                      </>
                    )}
                  </motion.div>
                  
                  {/* Animated background */}
                  <motion.div
                    className="absolute inset-0 bg-white/20"
                    initial={{ x: '-100%' }}
                    whileHover={{ x: '100%' }}
                    transition={{ duration: 0.5 }}
                  />
                </Button>
              </motion.div>
            </motion.form>
            
            <motion.div 
              variants={itemVariants}
              className="mt-8 p-4 glassmorphism rounded-lg"
            >
              <p className="text-center text-sm text-muted-foreground mb-2">
                Demo Credentials
              </p>
              <div className="text-center text-xs space-y-1">
                <p>📧 Email: demo@school.edu</p>
                <p>🔒 Password: demo123</p>
              </div>
            </motion.div>
          </CardContent>
        </Card>
      </motion.div>
    </div>
  );
}