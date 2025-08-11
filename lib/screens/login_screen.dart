import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'dart:ui'; // لـ BackdropFilter

// تأكد من أن هذه الملفات موجودة ومساراتها صحيحة
// استيراد AuthProvider و AppTheme
import 'package:edu_portal/core/app_theme.dart';
import 'package:edu_portal/providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  UserRole _selectedRole = UserRole.student;
  bool _obscurePassword = true;
  bool _isLoading = false;

  late AnimationController _cardController;
  late AnimationController _floatingController;

  @override
  void initState() {
    super.initState();
    _cardController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _floatingController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    );

    _cardController.forward();
    _floatingController.repeat();
  }

  @override
  void dispose() {
    _cardController.dispose();
    _floatingController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 💡 هذه هي الدالة المعدلة التي تحل مشكلة الـ Provider
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // 💡 استخدم context.read للوصول إلى AuthProvider.
      // هذا يحل مشكلة ProviderNotFoundError.
      // context.read<AuthProvider>() يقرأ الـ Provider مرة واحدة ولا يستمع للتغييرات.
      final authProvider = context.read<AuthProvider>();
      final bool success = await authProvider.login(
        _emailController.text,
        _passwordController.text,
        _selectedRole,
      );

      if (mounted) {
        setState(() => _isLoading = false);

        if (success) {
          // إذا كان تسجيل الدخول ناجحًا، يمكنك توجيه المستخدم إلى شاشة أخرى
          // مثلاً باستخدام GoRouter: context.go('/dashboard');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم تسجيل الدخول بنجاح!'),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('فشل في تسجيل الدخول. يرجى التحقق من بياناتك.'),
              backgroundColor: AppTheme.errorColor,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('خطأ في تسجيل الدخول: ${e.toString()}'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              height: MediaQuery.of(context).size.height - 48,
              child: Column(
                children: [
                  const Spacer(),
                  _buildLoginCard(),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginCard() {
    return GlassmorphicCard(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              _buildRoleSelector(),
              const SizedBox(height: 24),
              _buildEmailField(),
              const SizedBox(height: 16),
              _buildPasswordField(),
              const SizedBox(height: 32),
              _buildLoginButton(),
              const SizedBox(height: 24),
              _buildDemoCredentials(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: _getSelectedRoleGradient(),
            borderRadius: BorderRadius.circular(20),
            boxShadow: AppTheme.glowShadow,
          ),
          child: Icon(
            _getRoleIcon(_selectedRole),
            color: Colors.white,
            size: 40,
          ),
        ).animate().scale(delay: const Duration(milliseconds: 200)).shimmer(
              delay: const Duration(milliseconds: 1000),
              duration: const Duration(seconds: 2),
            ),
        const SizedBox(height: 16),
        ShaderMask(
          shaderCallback: (bounds) => AppTheme.primaryGradient
              .createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
          child: Text(
            'EduPortal',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        )
            .animate(delay: const Duration(milliseconds: 300))
            .fadeIn(duration: const Duration(milliseconds: 800))
            .slideY(begin: 0.3, end: 0),
        const SizedBox(height: 8),
        Text(
          'مرحباً بك في مستقبل التعليم',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white70,
              ),
          textAlign: TextAlign.center,
        )
            .animate(delay: const Duration(milliseconds: 500))
            .fadeIn(duration: const Duration(milliseconds: 800))
            .slideY(begin: 0.3, end: 0),
      ],
    );
  }

  Widget _buildRoleSelector() {
    return RoleSelector(
      selectedRole: _selectedRole,
      onRoleChanged: (role) {
        setState(() => _selectedRole = role);
      },
    )
        .animate(delay: const Duration(milliseconds: 700))
        .fadeIn(duration: const Duration(milliseconds: 600))
        .slideY(begin: 0.2, end: 0);
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: 'البريد الإلكتروني',
        prefixIcon: const Icon(LucideIcons.mail),
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
      ),
      style: const TextStyle(color: Colors.white),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'يرجى إدخال البريد الإلكتروني';
        }
        return null;
      },
    )
        .animate(delay: const Duration(milliseconds: 900))
        .fadeIn(duration: const Duration(milliseconds: 600))
        .slideX(begin: -0.3, end: 0);
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        labelText: 'كلمة المرور',
        prefixIcon: const Icon(LucideIcons.lock),
        suffixIcon: IconButton(
          icon: Icon(_obscurePassword ? LucideIcons.eye : LucideIcons.eyeOff),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 2),
        ),
      ),
      style: const TextStyle(color: Colors.white),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'يرجى إدخال كلمة المرور';
        }
        return null;
      },
      onFieldSubmitted: (_) => _handleLogin(),
    )
        .animate(delay: const Duration(milliseconds: 1100))
        .fadeIn(duration: const Duration(milliseconds: 600))
        .slideX(begin: 0.3, end: 0);
  }

  Widget _buildLoginButton() {
    return AnimatedButton(
      onPressed: _isLoading ? null : _handleLogin,
      gradient: _getSelectedRoleGradient(),
      child: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(_getRoleIcon(_selectedRole), color: Colors.white),
                const SizedBox(width: 12),
                Text(
                  'تسجيل الدخول كـ ${_getRoleDisplayName(_selectedRole)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
    )
        .animate(delay: const Duration(milliseconds: 1300))
        .fadeIn(duration: const Duration(milliseconds: 600))
        .slideY(begin: 0.3, end: 0);
  }

  Widget _buildDemoCredentials() {
    return GlassmorphicCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'بيانات تجريبية',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '📧 البريد: demo@school.edu\n🔒 كلمة المرور: demo123',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    )
        .animate(delay: const Duration(milliseconds: 1500))
        .fadeIn(duration: const Duration(milliseconds: 600))
        .slideY(begin: 0.2, end: 0);
  }

  LinearGradient _getSelectedRoleGradient() {
    switch (_selectedRole) {
      case UserRole.student:
        return AppTheme.studentGradient;
      case UserRole.teacher:
        return AppTheme.teacherGradient;
      case UserRole.admin:
        return AppTheme.adminGradient;
    }
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.student:
        return LucideIcons.graduationCap;
      case UserRole.teacher:
        return LucideIcons.bookOpen;
      case UserRole.admin:
        return LucideIcons.shield;
    }
  }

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

// Placeholder classes to allow the code to run
class AnimatedGradientBackground extends StatelessWidget {
  final Widget child;
  const AnimatedGradientBackground({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.primaryGradient,
      ),
      child: child,
    );
  }
}

class AnimatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final LinearGradient gradient;
  const AnimatedButton({
    super.key,
    required this.onPressed,
    required this.child,
    required this.gradient,
  });
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: Colors.white.withOpacity(0.1),
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          constraints: const BoxConstraints(minHeight: 50.0),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

class RoleSelector extends StatelessWidget {
  final UserRole selectedRole;
  final ValueChanged<UserRole> onRoleChanged;
  const RoleSelector({
    super.key,
    required this.selectedRole,
    required this.onRoleChanged,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: UserRole.values.map((role) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: TextButton(
              onPressed: () => onRoleChanged(role),
              style: TextButton.styleFrom(
                backgroundColor: selectedRole == role
                    ? Colors.white.withOpacity(0.2)
                    : Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: selectedRole == role
                        ? Colors.white
                        : Colors.white.withOpacity(0.3),
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                _getRoleDisplayName(role),
                style: TextStyle(
                  color: selectedRole == role ? Colors.white : Colors.white70,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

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

class GlassmorphicCard extends StatelessWidget {
  final Widget child;
  const GlassmorphicCard({
    super.key,
    required this.child,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: child,
        ),
      ),
    );
  }
}
