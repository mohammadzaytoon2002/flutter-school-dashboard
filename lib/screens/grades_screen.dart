import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:fl_chart/fl_chart.dart';

import '../providers/auth_provider.dart';
import '../widgets/glassmorphic_container.dart';
import '../core/app_theme.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen>
    with TickerProviderStateMixin {
  late AnimationController _chartController;
  late AnimationController _gradeController;
  String _selectedSemester = 'الفصل الحالي';
  
  @override
  void initState() {
    super.initState();
    _chartController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _gradeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _chartController.forward();
    _gradeController.forward();
  }

  @override
  void dispose() {
    _chartController.dispose();
    _gradeController.dispose();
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
                  _buildHeader(authProvider.userRole),
                  
                  const SizedBox(height: 24),
                  
                  // Overview Cards
                  _buildOverviewCards(authProvider.userRole),
                  
                  const SizedBox(height: 24),
                  
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Grades List
                      Expanded(
                        flex: 2,
                        child: _buildGradesList(authProvider.userRole),
                      ),
                      
                      const SizedBox(width: 24),
                      
                      // Charts
                      Expanded(
                        child: Column(
                          children: [
                            _buildPerformanceChart(),
                            const SizedBox(height: 24),
                            _buildGradeDistribution(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(UserRole userRole) {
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
              LucideIcons.barChart3,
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
                  _getHeaderTitle(userRole),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn().slideX(begin: -0.3),
                
                Text(
                  _getHeaderSubtitle(userRole),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.3),
              ],
            ),
          ),
          
          // Semester Selector
          _buildSemesterSelector(),
        ],
      ),
    );
  }

  Widget _buildSemesterSelector() {
    final semesters = ['الفصل الحالي', 'الفصل الماضي', 'السنة الكاملة'];
    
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
        value: _selectedSemester,
        onChanged: (value) => setState(() => _selectedSemester = value!),
        items: semesters.map((semester) {
          return DropdownMenuItem(
            value: semester,
            child: Text(semester),
          );
        }).toList(),
        underline: const SizedBox.shrink(),
        borderRadius: BorderRadius.circular(8),
      ),
    ).animate(delay: 200.ms).scale().fadeIn();
  }

  Widget _buildOverviewCards(UserRole userRole) {
    final overviewData = _getOverviewData(userRole);
    
    return Row(
      children: overviewData.asMap().entries.map((entry) {
        final index = entry.key;
        final data = entry.value;
        
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(left: index < overviewData.length - 1 ? 16 : 0),
            child: GlassmorphicContainer(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: data.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            data.icon,
                            color: data.color,
                            size: 20,
                          ),
                        ),
                        
                        if (data.change.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: data.change.startsWith('+') 
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              data.change,
                              style: TextStyle(
                                color: data.change.startsWith('+') 
                                    ? Colors.green 
                                    : Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AnimatedBuilder(
                            animation: _gradeController,
                            builder: (context, child) {
                              final animatedValue = data.value is String 
                                  ? data.value 
                                  : (double.parse(data.value.toString()) * _gradeController.value).toStringAsFixed(1);
                              
                              return Text(
                                animatedValue.toString(),
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: data.color,
                                ),
                              );
                            },
                          ),
                          
                          Text(
                            data.label,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).animate(delay: Duration(milliseconds: 300 + index * 100))
           .scale()
           .fadeIn(),
        );
      }).toList(),
    );
  }

  Widget _buildGradesList(UserRole userRole) {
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
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    LucideIcons.bookOpen,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _getGradesListTitle(userRole),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            ...switch (userRole) {
              UserRole.student => _buildStudentGrades(),
              UserRole.teacher => _buildTeacherGrades(),
              UserRole.admin => _buildAdminGrades(),
            },
          ],
        ),
      ),
    ).animate(delay: 500.ms).slideY(begin: 0.3).fadeIn();
  }

  List<Widget> _buildStudentGrades() {
    final grades = [
      GradeItem(
        subject: 'الرياضيات',
        grade: 92,
        maxGrade: 100,
        assignments: 8,
        color: Colors.blue,
        trend: GradeTrend.up,
      ),
      GradeItem(
        subject: 'الفيزياء',
        grade: 88,
        maxGrade: 100,
        assignments: 6,
        color: Colors.green,
        trend: GradeTrend.stable,
      ),
      GradeItem(
        subject: 'الكيمياء',
        grade: 85,
        maxGrade: 100,
        assignments: 7,
        color: Colors.purple,
        trend: GradeTrend.down,
      ),
      GradeItem(
        subject: 'اللغة العربية',
        grade: 95,
        maxGrade: 100,
        assignments: 5,
        color: Colors.orange,
        trend: GradeTrend.up,
      ),
    ];

    return grades.asMap().entries.map((entry) {
      final index = entry.key;
      final grade = entry.value;
      
      return _buildGradeCard(grade).animate(
        delay: Duration(milliseconds: 600 + index * 100)
      ).slideX(begin: -0.3).fadeIn();
    }).toList();
  }

  List<Widget> _buildTeacherGrades() {
    return [
      _buildClassGradeSummary('الصف الثالث أ - رياضيات', 85.5, 30),
      _buildClassGradeSummary('الصف الثاني ب - رياضيات', 78.2, 28),
      _buildClassGradeSummary('الصف الأول أ - رياضيات', 82.1, 32),
    ];
  }

  List<Widget> _buildAdminGrades() {
    return [
      Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            children: [
              Icon(
                LucideIcons.barChart3,
                size: 64,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
              ),
              const SizedBox(height: 16),
              Text(
                'تقارير الدرجات الشاملة',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              Text(
                'عرض إحصائي شامل لجميع الدرجات في النظام',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ];
  }

  Widget _buildGradeCard(GradeItem grade) {
    final percentage = (grade.grade / grade.maxGrade * 100);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: grade.color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: grade.color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          // Subject Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: grade.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      grade.subject,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildTrendIcon(grade.trend),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${grade.assignments} واجبات مكتملة',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Progress bar
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${percentage.toStringAsFixed(1)}%',
                          style: TextStyle(
                            color: grade.color,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${grade.grade}/${grade.maxGrade}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    
                    AnimatedBuilder(
                      animation: _gradeController,
                      builder: (context, child) {
                        return Container(
                          height: 8,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: grade.color.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerRight,
                            widthFactor: (percentage / 100) * _gradeController.value,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    grade.color,
                                    grade.color.withOpacity(0.8),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Grade Display
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [grade.color, grade.color.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  grade.grade.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _getGradeLevel(percentage),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassGradeSummary(String className, double averageGrade, int studentCount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              LucideIcons.users,
              color: Colors.white,
              size: 24,
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  className,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$studentCount طالب',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                averageGrade.toStringAsFixed(1),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              Text(
                'متوسط الصف',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate(delay: 600.ms).slideX(begin: -0.3).fadeIn();
  }

  Widget _buildTrendIcon(GradeTrend trend) {
    switch (trend) {
      case GradeTrend.up:
        return Icon(
          LucideIcons.trendingUp,
          size: 16,
          color: Colors.green,
        );
      case GradeTrend.down:
        return Icon(
          LucideIcons.trendingDown,
          size: 16,
          color: Colors.red,
        );
      case GradeTrend.stable:
        return Icon(
          LucideIcons.minus,
          size: 16,
          color: Colors.orange,
        );
    }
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
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    LucideIcons.trendingUp,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'تطور الأداء',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            SizedBox(
              height: 200,
              child: AnimatedBuilder(
                animation: _chartController,
                builder: (context, child) {
                  return LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: 20,
                        getDrawingHorizontalLine: (value) {
                          return FlLine(
                            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                            strokeWidth: 1,
                          );
                        },
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            interval: 1,
                            getTitlesWidget: (double value, TitleMeta meta) {
                              const months = ['سبت', 'أكت', 'نوف', 'ديس', 'يناير'];
                              if (value.toInt() >= 0 && value.toInt() < months.length) {
                                return Text(
                                  months[value.toInt()],
                                  style: const TextStyle(fontSize: 12),
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 20,
                            reservedSize: 40,
                            getTitlesWidget: (double value, TitleMeta meta) {
                              return Text(
                                value.toInt().toString(),
                                style: const TextStyle(fontSize: 12),
                              );
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      minX: 0,
                      maxX: 4,
                      minY: 0,
                      maxY: 100,
                      lineBarsData: [
                        LineChartBarData(
                          spots: _generatePerformanceSpots(_chartController.value),
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.secondary,
                            ],
                          ),
                          barWidth: 3,
                          isStrokeCapRound: true,
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) {
                              return FlDotCirclePainter(
                                radius: 4,
                                color: Theme.of(context).colorScheme.primary,
                                strokeWidth: 2,
                                strokeColor: Colors.white,
                              );
                            },
                          ),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Theme.of(context).colorScheme.primary.withOpacity(0.3),
                                Theme.of(context).colorScheme.primary.withOpacity(0.0),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: 700.ms).slideX(begin: 0.3).fadeIn();
  }

  Widget _buildGradeDistribution() {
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
                    gradient: AppTheme.secondaryGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    LucideIcons.pieChart,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'توزيع الدرجات',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            SizedBox(
              height: 150,
              child: AnimatedBuilder(
                animation: _chartController,
                builder: (context, child) {
                  return PieChart(
                    PieChartData(
                      pieTouchData: PieTouchData(enabled: false),
                      borderData: FlBorderData(show: false),
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                      sections: _generatePieChartSections(_chartController.value),
                    ),
                  );
                },
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Legend
            _buildPieChartLegend(),
          ],
        ),
      ),
    ).animate(delay: 900.ms).slideX(begin: 0.3).fadeIn();
  }

  Widget _buildPieChartLegend() {
    final legendItems = [
      LegendItem('امتياز (90-100)', Colors.green),
      LegendItem('جيد جداً (80-89)', Colors.blue),
      LegendItem('جيد (70-79)', Colors.orange),
      LegendItem('مقبول (60-69)', Colors.red),
    ];

    return Column(
      children: legendItems.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: item.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                item.label,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  List<FlSpot> _generatePerformanceSpots(double animationValue) {
    final targetSpots = [
      const FlSpot(0, 75),
      const FlSpot(1, 82),
      const FlSpot(2, 78),
      const FlSpot(3, 85),
      const FlSpot(4, 90),
    ];

    return targetSpots.map((spot) {
      return FlSpot(
        spot.x,
        spot.y * animationValue,
      );
    }).toList();
  }

  List<PieChartSectionData> _generatePieChartSections(double animationValue) {
    return [
      PieChartSectionData(
        color: Colors.green,
        value: 35 * animationValue,
        title: '35%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        color: Colors.blue,
        value: 30 * animationValue,
        title: '30%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        color: Colors.orange,
        value: 25 * animationValue,
        title: '25%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        color: Colors.red,
        value: 10 * animationValue,
        title: '10%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ];
  }

  String _getHeaderTitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'درجاتي';
      case UserRole.teacher:
        return 'درجات الطلاب';
      case UserRole.admin:
        return 'إدارة الدرجات';
    }
  }

  String _getHeaderSubtitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'تابع تقدمك الأكاديمي ودرجاتك';
      case UserRole.teacher:
        return 'مراجعة وإدارة درجات الطلاب';
      case UserRole.admin:
        return 'نظرة شاملة على جميع الدرجات';
    }
  }

  String _getGradesListTitle(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return 'المواد الدراسية';
      case UserRole.teacher:
        return 'الفصول الدراسية';
      case UserRole.admin:
        return 'تقارير الدرجات';
    }
  }

  List<OverviewData> _getOverviewData(UserRole userRole) {
    switch (userRole) {
      case UserRole.student:
        return [
          OverviewData(
            label: 'المعدل التراكمي',
            value: '3.85',
            change: '+0.12',
            icon: LucideIcons.trendingUp,
            color: Colors.green,
          ),
          OverviewData(
            label: 'متوسط الفصل',
            value: '89.5',
            change: '+2.3',
            icon: LucideIcons.barChart3,
            color: Colors.blue,
          ),
          OverviewData(
            label: 'المرتبة',
            value: '5',
            change: '+2',
            icon: LucideIcons.trophy,
            color: Colors.orange,
          ),
          OverviewData(
            label: 'المواد مكتملة',
            value: '8/10',
            change: '',
            icon: LucideIcons.checkCircle,
            color: Colors.purple,
          ),
        ];
      case UserRole.teacher:
        return [
          OverviewData(
            label: 'متوسط الفصول',
            value: '81.9',
            change: '+1.5',
            icon: LucideIcons.users,
            color: Colors.blue,
          ),
          OverviewData(
            label: 'أعلى درجة',
            value: '98',
            change: '',
            icon: LucideIcons.star,
            color: Colors.green,
          ),
          OverviewData(
            label: 'طلاب متفوقين',
            value: '24',
            change: '+3',
            icon: LucideIcons.award,
            color: Colors.orange,
          ),
        ];
      case UserRole.admin:
        return [
          OverviewData(
            label: 'متوسط المدرسة',
            value: '83.2',
            change: '+0.8',
            icon: LucideIcons.building,
            color: Colors.blue,
          ),
          OverviewData(
            label: 'معدل النجاح',
            value: '94%',
            change: '+2%',
            icon: LucideIcons.checkCircle2,
            color: Colors.green,
          ),
          OverviewData(
            label: 'تقارير معلقة',
            value: '12',
            change: '-3',
            icon: LucideIcons.fileText,
            color: Colors.orange,
          ),
        ];
    }
  }

  String _getGradeLevel(double percentage) {
    if (percentage >= 90) return 'امتياز';
    if (percentage >= 80) return 'جيد جداً';
    if (percentage >= 70) return 'جيد';
    if (percentage >= 60) return 'مقبول';
    return 'راسب';
  }
}

// Data Models
enum GradeTrend { up, down, stable }

class GradeItem {
  final String subject;
  final double grade;
  final double maxGrade;
  final int assignments;
  final Color color;
  final GradeTrend trend;

  GradeItem({
    required this.subject,
    required this.grade,
    required this.maxGrade,
    required this.assignments,
    required this.color,
    required this.trend,
  });
}

class OverviewData {
  final String label;
  final dynamic value;
  final String change;
  final IconData icon;
  final Color color;

  OverviewData({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    required this.color,
  });
}

class LegendItem {
  final String label;
  final Color color;

  LegendItem(this.label, this.color);
}