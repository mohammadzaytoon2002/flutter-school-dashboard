import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';

// --- Placeholder classes to make this file self-contained ---
// In your actual project, these would be separate files.

class UserRole {
  static const String student = 'student';
  static const String teacher = 'teacher';
  static const String admin = 'admin';
}

class AuthProvider extends ChangeNotifier {
  String _userRole = UserRole.student;
  String get userRole => _userRole;

  void setUserRole(String role) {
    _userRole = role;
    notifyListeners();
  }
}

class AttendanceConstants {
  static const List<String> periods = ['اليوم', 'هذا الأسبوع', 'هذا الشهر'];
  static const Duration chartAnimationDuration = Duration(milliseconds: 800);
  static const Duration statsAnimationDuration = Duration(milliseconds: 800);
}

class AttendanceHelpers {
  static String getHeaderTitle(String role) {
    switch (role) {
      case UserRole.student:
        return 'مرحبا بك أيها الطالب';
      case UserRole.teacher:
        return 'مرحبا بك أيها المعلم';
      case UserRole.admin:
        return 'مرحبا بك أيها المدير';
    }
    return 'مرحبا';
  }

  static String getHeaderSubtitle(String role) {
    switch (role) {
      case UserRole.student:
        return 'نظرة عامة على حضورك';
      case UserRole.teacher:
        return 'أدر حضور طلابك';
      case UserRole.admin:
        return 'تقارير الحضور والإحصائيات';
    }
    return '';
  }
}

class AppTheme {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.blue, Colors.lightBlueAccent],
  );
  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.1),
      blurRadius: 10,
      offset: Offset(0, 5),
    ),
  ];
  static const LinearGradient successGradient =
      LinearGradient(colors: [Colors.green, Colors.teal]);
}

class AttendanceHeader extends StatelessWidget {
  final String userRole;
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;
  const AttendanceHeader({
    super.key,
    required this.userRole,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.1),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppTheme.softShadow,
            ),
            child: const Icon(
              LucideIcons.clock,
              color: Colors.white,
              size: 24,
            ),
          ).animate().scale().then().shimmer(),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AttendanceHelpers.getHeaderTitle(userRole),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ).animate().fadeIn().slideX(begin: -0.3),
                Text(
                  AttendanceHelpers.getHeaderSubtitle(userRole),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.6),
                      ),
                ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.3),
              ],
            ),
          ),
          _buildPeriodSelector(context),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: DropdownButton<String>(
        value: selectedPeriod,
        onChanged: (value) => onPeriodChanged(value!),
        items: AttendanceConstants.periods.map((period) {
          return DropdownMenuItem(
            value: period,
            child: Text(period),
          );
        }).toList(),
        underline: const SizedBox.shrink(),
        borderRadius: BorderRadius.circular(8),
      ),
    ).animate(delay: 200.ms).scale().fadeIn();
  }
}

class AttendanceStatsCards extends StatelessWidget {
  final String userRole;
  final AnimationController statsController;
  const AttendanceStatsCards(
      {super.key, required this.userRole, required this.statsController});
  @override
  Widget build(BuildContext context) {
    return const Text('Stats Cards Placeholder');
  }
}

class AttendanceContent extends StatelessWidget {
  final String userRole;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateChanged;
  const AttendanceContent(
      {super.key,
      required this.userRole,
      required this.selectedDate,
      required this.onDateChanged});
  @override
  Widget build(BuildContext context) {
    return const Text('Content Placeholder');
  }
}

class AttendanceCharts extends StatelessWidget {
  final AnimationController chartController;
  final String userRole;
  const AttendanceCharts(
      {super.key, required this.chartController, required this.userRole});
  @override
  Widget build(BuildContext context) {
    return const Text('Charts Placeholder');
  }
}

// --- Main Attendance Screen Widget ---

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with TickerProviderStateMixin {
  late AnimationController _chartController;
  late AnimationController _statsController;
  String _selectedPeriod = AttendanceConstants.periods[1]; // 'هذا الأسبوع'
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _chartController = AnimationController(
      duration: AttendanceConstants.chartAnimationDuration,
      vsync: this,
    );
    _statsController = AnimationController(
      duration: AttendanceConstants.statsAnimationDuration,
      vsync: this,
    );

    _chartController.forward();
    _statsController.forward();
  }

  @override
  void dispose() {
    _chartController.dispose();
    _statsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Header
                  AttendanceHeader(
                    userRole: authProvider.userRole,
                    selectedPeriod: _selectedPeriod,
                    onPeriodChanged: (period) =>
                        setState(() => _selectedPeriod = period),
                  ).animate().fadeIn().slideY(begin: -0.3),

                  const SizedBox(height: 24),

                  // Stats Cards
                  AttendanceStatsCards(
                    userRole: authProvider.userRole,
                    statsController: _statsController,
                  ).animate(delay: 300.ms).slideY(begin: 0.3).fadeIn(),

                  const SizedBox(height: 24),

                  // Main Content Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Attendance List/Content
                      Expanded(
                        flex: 2,
                        child: AttendanceContent(
                          userRole: authProvider.userRole,
                          selectedDate: _selectedDate,
                          onDateChanged: (date) =>
                              setState(() => _selectedDate = date),
                        ).animate(delay: 500.ms).slideX(begin: -0.3).fadeIn(),
                      ),

                      const SizedBox(width: 24),

                      // Charts & Analytics
                      Expanded(
                        child: AttendanceCharts(
                          chartController: _chartController,
                          userRole: authProvider.userRole,
                        ).animate(delay: 700.ms).slideX(begin: 0.3).fadeIn(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          floatingActionButton:
              _buildFloatingActionButton(context, authProvider.userRole),
        );
      },
    );
  }

  Widget? _buildFloatingActionButton(BuildContext context, String userRole) {
    if (userRole != UserRole.teacher && userRole != UserRole.admin) {
      return null;
    }

    return FloatingActionButton.extended(
      onPressed: () {
        // Take attendance functionality
      },
      backgroundColor: Theme.of(context).colorScheme.primary,
      icon: const Icon(Icons.check_circle, color: Colors.white),
      label: const Text(
        'تسجيل الحضور',
        style: TextStyle(color: Colors.white),
      ),
    ).animate().scale().then().shimmer();
  }
}
