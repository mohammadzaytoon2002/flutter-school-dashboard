// dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:fl_chart/fl_chart.dart';

// --- فئات و ثوابت مساعدة لتشغيل الكود ---
// A simple UserRole enum for demonstration.
enum UserRole { student, teacher, admin }

// A mock User class.
class CurrentUser {
  final String name;
  final UserRole role;

  CurrentUser({required this.name, required this.role});
}

// A mock AuthProvider for state management.
class AuthProvider with ChangeNotifier {
  CurrentUser? _currentUser;

  AuthProvider() {
    // Mock user for initial load
    _currentUser = CurrentUser(name: 'علي', role: UserRole.student);
  }

  CurrentUser? get currentUser => _currentUser;

  UserRole get userRole => _currentUser?.role ?? UserRole.student;

  void login(UserRole role) {
    String name;
    switch (role) {
      case UserRole.student:
        name = 'علي';
        break;
      case UserRole.teacher:
        name = 'الأستاذ أحمد';
        break;
      case UserRole.admin:
        name = 'المدير';
        break;
    }
    _currentUser = CurrentUser(name: name, role: role);
    notifyListeners();
  }

  // إضافة وظيفة تسجيل الخروج (logout)
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}

// A simple AppTheme class for colors and gradients.
class AppTheme {
  static const Color primaryColor = Color(0xFF6B4EE7);
  static const Color secondaryColor = Color(0xFFE94B80);
  static const Color successColor = Color(0xFF4EE76B);
  static const Color warningColor = Color(0xFFE7C54E);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6B4EE7), Color(0xFF8B71F8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFFE94B80), Color(0xFFF3759C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF4EE76B), Color(0xFF75F88B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFE7C54E), Color(0xFFF8E071)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFF0F2F5),
    cardTheme: CardThemeData(
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: EdgeInsets.zero,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFF1A1A1A),
    cardTheme: CardThemeData(
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: EdgeInsets.zero,
    ),
  );
}

// A simple AppProvider for theme management
class AppProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

// A data class for stat items.
class StatData {
  final IconData icon;
  final String label;
  final int value;
  final LinearGradient gradient;

  StatData({
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
  });
}

// A data class for activity items.
class Activity {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color color;

  Activity({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.color,
  });
}

// A data class for quick action buttons.
class QuickAction {
  final IconData icon;
  final String label;
  final LinearGradient gradient;
  final VoidCallback onTap;

  QuickAction({
    required this.icon,
    required this.label,
    required this.gradient,
    required this.onTap,
  });
}

// A custom widget for the glassmorphic effect.
class GlassmorphicContainer extends StatelessWidget {
  final Widget child;
  final double blur;
  final double borderRadius;

  const GlassmorphicContainer({
    super.key,
    required this.child,
    this.blur = 10,
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withOpacity(0.4),
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: child,
      ),
    );
  }
}

// A widget to display a single stat card.
class StatCard extends AnimatedWidget {
  final IconData icon;
  final String label;
  final int value;
  final LinearGradient gradient;
  final Duration delay;

  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
    required AnimationController animationController,
    this.delay = Duration.zero,
  }) : super(listenable: animationController);

  Animation<double> get _animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    final valueTween = Tween<double>(begin: 0, end: value.toDouble());
    final animatedValue = valueTween.animate(
      CurvedAnimation(
        parent: _animation,
        curve: Interval(
          delay.inMilliseconds / 1500, // Duration of _countController
          1.0,
          curve: Curves.easeOut,
        ),
      ),
    );

    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.7),
                  ),
            ),
            const SizedBox(height: 8),
            AnimatedBuilder(
              animation: animatedValue,
              builder: (context, child) {
                return Text(
                  animatedValue.value.round().toString(),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        foreground: Paint()
                          ..shader = gradient.createShader(
                            const Rect.fromLTWH(0, 0, 100, 30),
                          ),
                      ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// A widget for the animated chart.
class AnimatedChart extends StatelessWidget {
  final AnimationController animationController;

  const AnimatedChart({super.key, required this.animationController});

  @override
  Widget build(BuildContext context) {
    final lineChartBarData = LineChartBarData(
      spots: const [
        FlSpot(0, 3),
        FlSpot(1, 4),
        FlSpot(2, 2.5),
        FlSpot(3, 5),
        FlSpot(4, 3.5),
        FlSpot(5, 4.5),
        FlSpot(6, 4),
      ],
      isCurved: true,
      color: AppTheme.primaryColor,
      barWidth: 4,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.5),
            AppTheme.primaryColor.withOpacity(0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return LineChart(
          LineChartData(
            lineBarsData: [
              lineChartBarData.copyWith(
                spots: lineChartBarData.spots
                    .take((lineChartBarData.spots.length *
                            animationController.value)
                        .toInt())
                    .toList(),
              ),
            ],
            gridData: const FlGridData(show: false),
            titlesData: const FlTitlesData(show: false),
            borderData: FlBorderData(show: false),
            minX: 0,
            maxX: 6,
            minY: 0,
            maxY: 6,
          ),
        );
      },
    );
  }
}

// The main Dashboard screen widget.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late AnimationController _countController;
  late AnimationController _chartController;

  @override
  void initState() {
    super.initState();
    _countController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _chartController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _countController.forward();
    Future.delayed(const Duration(milliseconds: 500), () {
      _chartController.forward();
    });
  }

  @override
  void dispose() {
    _countController.dispose();
    _chartController.dispose();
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header (الرأس)
                  _buildHeader(authProvider),

                  const SizedBox(height: 24),

                  // Quick Stats section (قسم الإحصائيات السريعة)
                  _buildQuickStats(authProvider.userRole),

                  const SizedBox(height: 32),

                  // Charts and other content - now responsive (المحتوى الرئيسي)
                  _buildMainContent(context, authProvider.userRole),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(AuthProvider authProvider) {
    final greeting = _getGreeting();
    final userName = authProvider.currentUser?.name ?? 'المستخدم';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$greeting، $userName! 👋',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..shader = AppTheme.primaryGradient.createShader(
                        const Rect.fromLTWH(0, 0, 300, 50),
                      ),
                  ),
            ).animate().fadeIn().slideX(begin: -0.3),
            const SizedBox(height: 8),
            Text(
              'مستعد لتحقيق أهدافك الأكاديمية اليوم؟',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.7),
                  ),
            ).animate(delay: 200.ms).fadeIn().slideX(begin: -0.3),
          ],
        ),
        CircleAvatar(
          radius: 30,
          backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
          child: const Icon(LucideIcons.user,
              size: 30, color: AppTheme.primaryColor),
        ).animate(delay: 400.ms).fadeIn().scale(begin: const Offset(0.5, 0.5)),
      ],
    );
  }

  Widget _buildQuickStats(UserRole userRole) {
    final stats = _getStatsForRole(userRole);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return StatCard(
          icon: stat.icon,
          label: stat.label,
          value: stat.value,
          gradient: stat.gradient,
          animationController: _countController,
          delay: Duration(milliseconds: index * 200),
        )
            .animate(delay: Duration(milliseconds: index * 100))
            .scale(begin: const Offset(0.8, 0.8))
            .fadeIn();
      },
    );
  }

  Widget _buildMainContent(BuildContext context, UserRole userRole) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          // Two-column layout for wide screens (desktop, tablet)
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    _buildRecentActivities(),
                    const SizedBox(height: 24),
                    _buildUpcomingEvents(),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    _buildPerformanceChart(),
                    const SizedBox(height: 24),
                    _buildQuickActions(userRole),
                  ],
                ),
              ),
            ],
          );
        } else {
          // Single-column layout for narrow screens (mobile)
          return Column(
            children: [
              _buildPerformanceChart(),
              const SizedBox(height: 24),
              _buildQuickActions(userRole),
              const SizedBox(height: 24),
              _buildRecentActivities(),
              const SizedBox(height: 24),
              _buildUpcomingEvents(),
            ],
          );
        }
      },
    );
  }

  Widget _buildRecentActivities() {
    final activities = [
      Activity(
        title: 'تم تسليم واجب الرياضيات',
        subtitle: 'حصلت على درجة ممتازة',
        time: 'منذ ساعتين',
        icon: LucideIcons.checkCircle,
        color: AppTheme.successColor,
      ),
      Activity(
        title: 'رسالة جديدة من الأستاذ',
        subtitle: 'بخصوص مشروع الفيزياء',
        time: 'منذ 4 ساعات',
        icon: LucideIcons.mail,
        color: AppTheme.primaryColor,
      ),
      Activity(
        title: 'موعد امتحان الكيمياء',
        subtitle: 'الأسبوع القادم',
        time: 'منذ يوم',
        icon: LucideIcons.calendar,
        color: AppTheme.warningColor,
      ),
    ];

    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    LucideIcons.activity,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'الأنشطة الأخيرة',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...activities.asMap().entries.map((entry) {
              final index = entry.key;
              final activity = entry.value;

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: activity.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: activity.color.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: activity.color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        activity.icon,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Text(
                            activity.subtitle,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.6),
                                ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      activity.time,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.5),
                          ),
                    ),
                  ],
                ),
              )
                  .animate(delay: Duration(milliseconds: 800 + index * 100))
                  .slideX(begin: -0.3)
                  .fadeIn();
            }).toList(),
          ],
        ),
      ),
    ).animate(delay: 600.ms).slideY(begin: 0.3).fadeIn();
  }

  Widget _buildUpcomingEvents() {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.successGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    LucideIcons.calendar,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'الفعاليات القادمة',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildEventItem(
              'امتحان الفيزياء',
              'الثلاثاء، 10:00 ص',
              LucideIcons.bookOpen,
              AppTheme.warningColor,
            ),
            _buildEventItem(
              'عرض المشروع',
              'الخميس، 2:00 م',
              LucideIcons.presentation,
              AppTheme.primaryColor,
            ),
            _buildEventItem(
              'رحلة علمية',
              'السبت، 8:00 ص',
              LucideIcons.bus,
              AppTheme.successColor,
            ),
          ],
        ),
      ),
    ).animate(delay: 800.ms).slideY(begin: 0.3).fadeIn();
  }

  Widget _buildEventItem(
      String title, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  time,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.6),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceChart() {
    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.warningGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    LucideIcons.trendingUp,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'الأداء الأكاديمي',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: AnimatedChart(
                animationController: _chartController,
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: 1000.ms).slideX(begin: 0.3).fadeIn();
  }

  Widget _buildQuickActions(UserRole userRole) {
    final actions = _getActionsForRole(userRole);

    void showActionMessage(String message) {
      final snackBar = SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.primaryColor,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }

    return GlassmorphicContainer(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إجراءات سريعة',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 20),
            ...actions.asMap().entries.map((entry) {
              final index = entry.key;
              final action = entry.value;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: action.onTap,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: action.gradient,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            action.icon,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            action.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
                  .animate(delay: Duration(milliseconds: 1200 + index * 100))
                  .slideX(begin: 0.3)
                  .fadeIn();
            }).toList(),
          ],
        ),
      ),
    ).animate(delay: 1200.ms).slideX(begin: 0.3).fadeIn();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'صباح الخير';
    } else if (hour < 17) {
      return 'مساء الخير';
    } else {
      return 'مساء الخير';
    }
  }

  List<StatData> _getStatsForRole(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          StatData(
            icon: LucideIcons.bookOpen,
            label: 'المقررات النشطة',
            value: 6,
            gradient: AppTheme.primaryGradient,
          ),
          StatData(
            icon: LucideIcons.clock,
            label: 'المهام المعلقة',
            value: 3,
            gradient: AppTheme.warningGradient,
          ),
          StatData(
            icon: LucideIcons.award,
            label: 'متوسط الدرجات',
            value: 91,
            gradient: AppTheme.successGradient,
          ),
          StatData(
            icon: LucideIcons.trendingUp,
            label: 'نسبة الحضور',
            value: 94,
            gradient: AppTheme.secondaryGradient,
          ),
        ];
      case UserRole.teacher:
        return [
          StatData(
            icon: LucideIcons.users,
            label: 'عدد الطلاب',
            value: 150,
            gradient: AppTheme.primaryGradient,
          ),
          StatData(
            icon: LucideIcons.bookOpen,
            label: 'المقررات',
            value: 4,
            gradient: AppTheme.successGradient,
          ),
          StatData(
            icon: LucideIcons.clipboardCheck,
            label: 'الواجبات المراجعة',
            value: 25,
            gradient: AppTheme.warningGradient,
          ),
          StatData(
            icon: LucideIcons.calendar,
            label: 'الحصص الأسبوعية',
            value: 18,
            gradient: AppTheme.secondaryGradient,
          ),
        ];
      case UserRole.admin:
        return [
          StatData(
            icon: LucideIcons.users,
            label: 'إجمالي الطلاب',
            value: 1250,
            gradient: AppTheme.primaryGradient,
          ),
          StatData(
            icon: LucideIcons.userCheck,
            label: 'المدرسين',
            value: 85,
            gradient: AppTheme.successGradient,
          ),
          StatData(
            icon: LucideIcons.building,
            label: 'الفصول الدراسية',
            value: 45,
            gradient: AppTheme.warningGradient,
          ),
          StatData(
            icon: LucideIcons.trendingUp,
            label: 'معدل الحضور',
            value: 92,
            gradient: AppTheme.secondaryGradient,
          ),
        ];
      default:
        return [];
    }
  }

  List<QuickAction> _getActionsForRole(UserRole userRole) {
    void showActionMessage(String message) {
      final snackBar = SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.primaryColor,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }

    switch (userRole) {
      case UserRole.student:
        return [
          QuickAction(
            icon: LucideIcons.plus,
            label: 'تسليم واجب',
            gradient: AppTheme.primaryGradient,
            onTap: () {
              showActionMessage('تم الضغط على "تسليم واجب"');
            },
          ),
          QuickAction(
            icon: LucideIcons.messageSquare,
            label: 'مراسلة المدرس',
            gradient: AppTheme.successGradient,
            onTap: () {
              showActionMessage('تم الضغط على "مراسلة المدرس"');
            },
          ),
          QuickAction(
            icon: LucideIcons.calendar,
            label: 'جدولة مراجعة',
            gradient: AppTheme.warningGradient,
            onTap: () {
              showActionMessage('تم الضغط على "جدولة مراجعة"');
            },
          ),
        ];
      case UserRole.teacher:
        return [
          QuickAction(
            icon: LucideIcons.plus,
            label: 'إنشاء واجب',
            gradient: AppTheme.primaryGradient,
            onTap: () {
              showActionMessage('تم الضغط على "إنشاء واجب"');
            },
          ),
          QuickAction(
            icon: LucideIcons.checkCircle,
            label: 'تسجيل الحضور',
            gradient: AppTheme.successGradient,
            onTap: () {
              showActionMessage('تم الضغط على "تسجيل الحضور"');
            },
          ),
          QuickAction(
            icon: LucideIcons.fileText,
            label: 'تقرير التقدم',
            gradient: AppTheme.warningGradient,
            onTap: () {
              showActionMessage('تم الضغط على "تقرير التقدم"');
            },
          ),
        ];
      case UserRole.admin:
        return [
          QuickAction(
            icon: LucideIcons.userPlus,
            label: 'إضافة مستخدم',
            gradient: AppTheme.primaryGradient,
            onTap: () {
              showActionMessage('تم الضغط على "إضافة مستخدم"');
            },
          ),
          QuickAction(
            icon: LucideIcons.barChart3,
            label: 'التقارير',
            gradient: AppTheme.successGradient,
            onTap: () {
              showActionMessage('تم الضغط على "التقارير"');
            },
          ),
          QuickAction(
            icon: LucideIcons.settings,
            label: 'إعدادات النظام',
            gradient: AppTheme.warningGradient,
            onTap: () {
              showActionMessage('تم الضغط على "إعدادات النظام"');
            },
          ),
        ];
      default:
        return [];
    }
  }
}
