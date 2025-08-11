// providers/app_router.dart

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart' hide AuthProvider;
import '../screens/main_screen.dart';
import '../screens/dashboard_screen.dart' hide AuthProvider;
import '../screens/profile_screen.dart';
import '../screens/assignments_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/messages_screen.dart';
import '../screens/grades_screen.dart';
import '../screens/attendance_screen.dart' hide AuthProvider;

class AppRouter {
  // دالة ثابتة لإنشاء GoRouter
  static GoRouter router(AuthProvider authProvider) {
    return GoRouter(
      // هذا هو الجزء الذي يحل المشكلة. الموجه يستمع مباشرةً إلى AuthProvider.
      refreshListenable: authProvider,
      initialLocation: '/splash',
      redirect: (context, state) {
        final isLoggedIn = authProvider.isLoggedIn;
        final isLoading = authProvider.isLoading;

        if (isLoading && state.fullPath != '/splash') {
          return '/splash';
        }

        if (!isLoggedIn) {
          return state.fullPath == '/login' ? null : '/login';
        }

        if (isLoggedIn &&
            (state.fullPath == '/login' || state.fullPath == '/splash')) {
          return '/dashboard';
        }

        return null;
      },

      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        ShellRoute(
          builder: (context, state, child) => MainScreen(child: child),
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardScreen(),
            ),
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
            GoRoute(
              path: '/assignments',
              builder: (context, state) => const AssignmentsScreen(),
            ),
            GoRoute(
              path: '/calendar',
              builder: (context, state) => const CalendarScreen(),
            ),
            GoRoute(
              path: '/messages',
              builder: (context, state) => const MessagesScreen(),
            ),
            GoRoute(
              path: '/grades',
              builder: (context, state) => const GradesScreen(),
            ),
            GoRoute(
              path: '/attendance',
              builder: (context, state) => const AttendanceScreen(),
            ),
          ],
        ),
      ],
    );
  }
}
