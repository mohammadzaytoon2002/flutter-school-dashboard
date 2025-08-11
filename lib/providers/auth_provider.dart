// main.dart

import 'package:edu_portal/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- Auth Provider Code (from your original file, slightly modified for this single file example) ---

enum UserRole { student, teacher, admin }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? avatar;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatar,
  });
}

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = true;
  bool _isLoggingIn = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;
  bool get isLoggingIn => _isLoggingIn;

  UserRole get userRole => _currentUser?.role ?? UserRole.student;

  Future<void> initAuth() async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate loading
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password, UserRole role) async {
    _isLoggingIn = true;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 2));
      // In a real app, you would validate the email and password here.
      // For this example, we just use the mock data.
      final userData = _getMockUserData(role, email);
      _currentUser = userData;
      _isLoggingIn = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoggingIn = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }

  User _getMockUserData(UserRole role, String email) {
    switch (role) {
      case UserRole.student:
        return User(
          id: '1',
          name: 'أحمد محمد',
          email: email,
          role: UserRole.student,
          avatar:
              'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face',
        );
      case UserRole.teacher:
        return User(
          id: '2',
          name: 'د. فاطمة الزهراء',
          email: email,
          role: UserRole.teacher,
          avatar:
              'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100&h=100&fit=crop&crop=face',
        );
      case UserRole.admin:
        return User(
          id: '3',
          name: 'محمد العلي',
          email: email,
          role: UserRole.admin,
          avatar:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
        );
    }
  }

  String getRoleDisplayName() {
    switch (userRole) {
      case UserRole.student:
        return 'طالب';
      case UserRole.teacher:
        return 'مدرس';
      case UserRole.admin:
        return 'مدير';
    }
  }

  LinearGradient getRoleGradient() {
    switch (userRole) {
      case UserRole.student:
        return const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case UserRole.teacher:
        return const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF059669)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case UserRole.admin:
        return const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}

// --- Main Application Widget ---

// void main() {
//   runApp(
//     // This is the crucial part that fixes the ProviderNotFoundException.
//     // We wrap the entire app in a ChangeNotifierProvider.
//     ChangeNotifierProvider(
//       create: (context) => AuthProvider(),
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Auth Example',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         fontFamily: 'Tajawal', // A common Arabic font, you can change this
//       ),
//       home: Consumer<AuthProvider>(
//         builder: (context, auth, child) {
//           if (auth.isLoading) {
//             return const SplashScreen();
//           }
//           if (auth.isLoggedIn) {
//             return const HomePage();
//           }
//           return const LoginScreen();
//         },
//       ),
//     );
//   }
// }

// // --- Splash Screen Widget ---

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     // Initialize the auth provider on startup.
//     Provider.of<AuthProvider>(context, listen: false).initAuth();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(
//         child: CircularProgressIndicator(),
//       ),
//     );
//   }
// }

// // --- Login Page Widget ---

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   UserRole _selectedRole = UserRole.student;

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('تسجيل الدخول'),
//         centerTitle: true,
//       ),
//       body: Directionality(
//         textDirection: TextDirection.rtl,
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               TextField(
//                 controller: _emailController,
//                 decoration: InputDecoration(
//                   labelText: 'البريد الإلكتروني',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextField(
//                 controller: _passwordController,
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   labelText: 'كلمة المرور',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<UserRole>(
//                 value: _selectedRole,
//                 decoration: InputDecoration(
//                   labelText: 'اختر الدور',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//                 items: UserRole.values.map((UserRole role) {
//                   return DropdownMenuItem<UserRole>(
//                     value: role,
//                     child: Text(authProvider._getRoleDisplayName(role)),
//                   );
//                 }).toList(),
//                 onChanged: (UserRole? newValue) {
//                   setState(() {
//                     _selectedRole = newValue!;
//                   });
//                 },
//               ),
//               const SizedBox(height: 24),
//               authProvider.isLoggingIn
//                   ? const CircularProgressIndicator()
//                   : ElevatedButton(
//                       onPressed: () async {
//                         await authProvider.login(
//                           _emailController.text,
//                           _passwordController.text,
//                           _selectedRole,
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         minimumSize: const Size(double.infinity, 50),
//                       ),
//                       child: const Text('تسجيل الدخول'),
//                     ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// --- Home Page Widget ---

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);
//     final user = authProvider.currentUser;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('أهلاً بك، ${user?.name ?? ''}'),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () async {
//               await authProvider.logout();
//             },
//           ),
//         ],
//       ),
//       body: Directionality(
//         textDirection: TextDirection.rtl,
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Card(
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(15.0),
//                 ),
//                 elevation: 5,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       CircleAvatar(
//                         radius: 50,
//                         backgroundImage: NetworkImage(user?.avatar ??
//                             'https://www.gravatar.com/avatar?d=mp'),
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         '${user?.name}',
//                         style: Theme.of(context).textTheme.headlineSmall,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         '${user?.email}',
//                         style: Theme.of(context).textTheme.bodyLarge,
//                       ),
//                       const SizedBox(height: 16),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 8),
//                         decoration: BoxDecoration(
//                           gradient: authProvider.getRoleGradient(),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Text(
//                           authProvider.getRoleDisplayName(),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// Helper method to get the role display name, moved here for the single-file example
extension on AuthProvider {
  String _getRoleDisplayName(UserRole role) {
    switch (role) {
      case UserRole.student:
        return 'طالب';
      case UserRole.teacher:
        return 'مدرس';
      case UserRole.admin:
        return 'مدير';
    }
  }
}
