import React from 'react';
import { motion } from 'motion/react';
import { GraduationCap, BookOpen, Users, TrendingUp } from 'lucide-react';

export function LoadingScreen() {
  const icons = [
    { Icon: GraduationCap, delay: 0 },
    { Icon: BookOpen, delay: 0.2 },
    { Icon: Users, delay: 0.4 },
    { Icon: TrendingUp, delay: 0.6 }
  ];

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-primary/10 via-background to-secondary/10 relative overflow-hidden">
      {/* Background animated shapes */}
      <div className="absolute inset-0 overflow-hidden">
        <motion.div
          className="absolute top-1/4 left-1/4 w-64 h-64 bg-gradient-to-r from-primary/20 to-secondary/20 rounded-full blur-3xl"
          animate={{
            scale: [1, 1.2, 1],
            opacity: [0.3, 0.6, 0.3],
          }}
          transition={{
            duration: 4,
            repeat: Infinity,
            ease: 'easeInOut',
          }}
        />
        <motion.div
          className="absolute bottom-1/4 right-1/4 w-48 h-48 bg-gradient-to-r from-accent/30 to-primary/30 rounded-full blur-2xl"
          animate={{
            scale: [1.2, 1, 1.2],
            opacity: [0.4, 0.7, 0.4],
          }}
          transition={{
            duration: 3,
            repeat: Infinity,
            ease: 'easeInOut',
            delay: 1,
          }}
        />
      </div>

      <div className="text-center space-y-8 relative z-10">
        {/* Logo animation */}
        <motion.div
          initial={{ scale: 0, rotate: -180 }}
          animate={{ scale: 1, rotate: 0 }}
          transition={{
            type: 'spring',
            stiffness: 100,
            damping: 15,
            duration: 1,
          }}
          className="w-24 h-24 bg-gradient-primary rounded-2xl flex items-center justify-center mx-auto shadow-lg"
        >
          <GraduationCap className="w-12 h-12 text-white" />
        </motion.div>

        {/* Title animation */}
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.5, duration: 0.8 }}
          className="space-y-2"
        >
          <h1 className="text-4xl font-bold text-gradient animate-gradient">
            EduPortal
          </h1>
          <p className="text-muted-foreground text-lg">
            Modern School Management
          </p>
        </motion.div>

        {/* Loading icons */}
        <div className="flex justify-center space-x-4">
          {icons.map(({ Icon, delay }, index) => (
            <motion.div
              key={index}
              initial={{ opacity: 0, scale: 0, y: 20 }}
              animate={{ 
                opacity: [0, 1, 1, 0],
                scale: [0, 1, 1, 0],
                y: [20, 0, 0, -20],
              }}
              transition={{
                duration: 2,
                repeat: Infinity,
                delay: delay,
                ease: 'easeInOut',
              }}
              className="w-12 h-12 bg-white/10 glassmorphism rounded-xl flex items-center justify-center"
            >
              <Icon className="w-6 h-6 text-primary" />
            </motion.div>
          ))}
        </div>

        {/* Loading progress */}
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ delay: 1, duration: 0.5 }}
          className="w-64 mx-auto"
        >
          <div className="h-1 bg-muted rounded-full overflow-hidden">
            <motion.div
              className="h-full bg-gradient-primary"
              initial={{ width: '0%' }}
              animate={{ width: '100%' }}
              transition={{
                duration: 2,
                ease: 'easeInOut',
                delay: 0.5,
              }}
            />
          </div>
          <motion.p
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ delay: 1.2 }}
            className="text-sm text-muted-foreground mt-3"
          >
            Loading your educational experience...
          </motion.p>
        </motion.div>

        {/* Floating dots animation */}
        <div className="flex justify-center space-x-2 mt-8">
          {[0, 1, 2].map((index) => (
            <motion.div
              key={index}
              className="w-3 h-3 bg-primary rounded-full"
              animate={{
                scale: [1, 1.2, 1],
                opacity: [0.5, 1, 0.5],
              }}
              transition={{
                duration: 1,
                repeat: Infinity,
                delay: index * 0.2,
                ease: 'easeInOut',
              }}
            />
          ))}
        </div>
      </div>
    </div>
  );
}